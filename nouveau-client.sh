#!/bin/bash
# Cree, signe et envoie un nouveau client OpenVPN.
# Usage : ./nouveau-client.sh NOM
set -e
N=${1:?usage: ./nouveau-client.sh NOM}
CLIENT_IP=${CLIENT_IP:?definir CLIENT_IP (adresse de la VM cliente)}
cd /root/openvpn-ca
./easyrsa --batch gen-req "$N" nopass
./easyrsa --batch sign-req client "$N"
mkdir -p /root/$N
cp pki/ca.crt pki/issued/$N.crt pki/private/$N.key /root/$N/
sed "s/client1/$N/g" /root/client1/client1.conf > /root/$N/$N.conf
ls -l /root/$N
scp /root/$N/* etudiant@$CLIENT_IP:/home/etudiant/
