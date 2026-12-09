# Création de la PKI (easy-rsa 3, sur Secure)

```bash
apt install openvpn easy-rsa
./easyrsa init-pki
./easyrsa build-ca                  # passphrase qui protège la clé de la CA
./easyrsa gen-req serveur nopass
./easyrsa sign-req server serveur
./easyrsa gen-req client1 nopass
./easyrsa sign-req client client1
```

Serveur (`/etc/openvpn/server/server.conf`) : `port 1194`, `proto udp`, `dev tun`, `ca`/`cert`/`key`, réseau `10.8.0.0/24`, `push "route 192.168.56.0 255.255.255.0"`.
