TUNZY mini VPN — MVP (GitHub)

This repo contains a WireGuard server script and an Android MVP client skeleton for TUNZY mini VPN.

Contents
- /server — server provisioning scripts (Ubuntu)
- /android — Android Studio project skeleton (Kotlin)

Quick start
1. Create a new GitHub repository and push the contents of this folder.
2. Provision servers using the scripts in `/server` (one server per region).
3. Open `/android` in Android Studio, implement WireGuard backend (see README-ANDROID.md), build and sideload or publish the APK.

Notes & warnings
- This is an MVP skeleton: it does not ship with WireGuard native binaries. Integrate `wireguard-go` or the WireGuard Android library for the data plane.
