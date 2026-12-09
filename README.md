# TP OpenVPN : VPN avec PKI

TP du module **Sécurité des échanges** (ESEO Angers, 5ᵉ année Cloud, Systèmes & Sécurité, octobre-novembre 2026).

[![Démo interactive](https://img.shields.io/badge/D%C3%A9mo_interactive-ouvrir-0ea5e9?style=for-the-badge&logo=googlechrome&logoColor=white)](https://as-haend.github.io/tp-openvpn-pki/)

Clique sur les composants et lance les scénarios animés.

## Architecture

![Architecture](docs/architecture.png)

## Objectif

Permettre à un client distant (VM Debian 12) d'atteindre un serveur interne en passant par Secure, dans un tunnel chiffré, avec une authentification par certificats.

## Ce que j'ai mis en place

- **PKI avec easy-rsa** sur Secure : autorité de certification (CA) protégée par une passphrase, certificat serveur, certificats clients (`client1`, `client2`).
- **Serveur OpenVPN** en UDP 1194, mode routé (`dev tun`), réseau VPN `10.8.0.0/24`, route vers le réseau interne poussée aux clients.
- **Client Debian 12** configuré avec ses quatre fichiers (CA, certificat, clé, configuration).
- **Script [`nouveau-client.sh`](nouveau-client.sh)** : crée, signe et envoie un nouveau client en une commande.
  Choix de lab : la clé privée du client est créée sur le serveur puis copiée par `scp`. En production, le client crée sa clé lui-même et n'envoie que sa demande de certificat : la clé privée ne quitte jamais son poste.
- **Démonstration en 4 étapes** : création d'un client, attaque sans VPN, protection avec VPN, et ce que le VPN ne protège pas.

## Résultats

- Sans VPN : la page HTTP est lisible dans Wireshark, et le ping vers Serveur échoue (100 % de pertes).
- Avec VPN : `client2` reçoit `10.8.0.3` sur `tun0` et la route `192.168.56.0/24` ; le ping répond (TTL 63) et le site interne s'affiche. Wireshark ne voit plus que de l'UDP 1194 chiffré.
- Chaque client a sa propre adresse : le serveur les distingue par leur certificat.

## Problèmes rencontrés et résolus

- **Passphrase de la CA perdue** : PKI entièrement reconstruite, et nouveaux certificats émis.
- Démo adaptée au poste du professeur : client créé côté client, clé publique du professeur autorisée sur Secure.
- Le cours décrivait easy-rsa 2 ; Debian fournit easy-rsa 3 : commandes adaptées, même méthode.

## Ce que j'ai appris

- Le rôle d'une PKI : une autorité signe des certificats, et chacun peut être révoqué sans toucher aux autres.
- La différence entre mode routé (`tun`) et mode pont (`tap`).
- Les limites d'un VPN : il protège le trajet jusqu'à la passerelle, pas le service derrière.
