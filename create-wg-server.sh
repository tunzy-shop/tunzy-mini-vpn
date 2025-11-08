#!/bin/bash
set -e
SERVER_INTERFACE="wg0"
SERVER_PORT=51820
WG_NETWORK="10.66.66.0/24"
SERVER_IP="10.66.66.1/24"

apt update
apt install -y wireguard qrencode curl

umask 077
wg genkey | tee /etc/wireguard/server_privatekey | wg pubkey > /etc/wireguard/server_publickey
PRIVATE_KEY=$(cat /etc/wireguard/server_privatekey)

cat > /etc/wireguard/${SERVER_INTERFACE}.conf <<EOF
[Interface]
Address = ${SERVER_IP}
ListenPort = ${SERVER_PORT}
PrivateKey = ${PRIVATE_KEY}
SaveConfig = false
PostUp = sysctl -w net.ipv4.ip_forward=1; iptables -t nat -A POSTROUTING -s ${WG_NETWORK} -o eth0 -j MASQUERADE
PostDown = iptables -t nat -D POSTROUTING -s ${WG_NETWORK} -o eth0 -j MASQUERADE
EOF

chmod 600 /etc/wireguard/${SERVER_INTERFACE}.conf
systemctl enable wg-quick@${SERVER_INTERFACE}
systemctl start wg-quick@${SERVER_INTERFACE}
