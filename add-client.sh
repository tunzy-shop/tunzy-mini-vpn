#!/bin/bash
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <client-name> <client-ip>"
  exit 1
fi

CLIENT_NAME="$1"
CLIENT_IP="$2"

SERVER_PUB=$(cat /etc/wireguard/server_publickey)
SERVER_PUB_IP=$(curl -s ifconfig.me)
SERVER_PORT=51820

umask 077
wg genkey | tee /etc/wireguard/${CLIENT_NAME}_privatekey | wg pubkey > /etc/wireguard/${CLIENT_NAME}_publickey

CLIENT_PRIV=$(cat /etc/wireguard/${CLIENT_NAME}_privatekey)
CLIENT_PUB=$(cat /etc/wireguard/${CLIENT_NAME}_publickey)

cat >> /etc/wireguard/wg0.conf <<EOF

[Peer]
PublicKey = ${CLIENT_PUB}
AllowedIPs = ${CLIENT_IP}/32
EOF

wg addconf wg0 <(wg-quick strip wg0 2>/dev/null || true)

cat > /root/${CLIENT_NAME}.conf <<EOF
[Interface]
PrivateKey = ${CLIENT_PRIV}
Address = ${CLIENT_IP}/32
DNS = 1.1.1.1

[Peer]
PublicKey = ${SERVER_PUB}
Endpoint = ${SERVER_PUB_IP}:${SERVER_PORT}
AllowedIPs = 0.0.0.0/0, ::/0
PersistentKeepalive = 25
EOF
