# GiftFinder pour YunoHost

[GiftFinder](https://github.com/znvcx/giftfinder) : note toute l'année les goûts de tes proches, et trouve des cadeaux qui leur ressemblent et qu'ils n'ont pas déjà.

Ce dépôt contient le paquet YunoHost de GiftFinder. Il n'est pas (encore) dans le catalogue officiel : on l'installe par son adresse.

## Installation

Depuis l'administration web : **Applications → Installer**, tout en bas, « Installer une application personnalisée », puis colle l'adresse de ce dépôt :

```
https://github.com/znvcx/giftfinder_ynh
```

Ou en ligne de commande :

```bash
sudo yunohost app install https://github.com/znvcx/giftfinder_ynh
```

À la fin, YunoHost affiche un **code d'installation** : saisis-le en créant ton compte pour devenir administrateur. Tu peux ensuite ajouter un moteur IA (ta propre clé) dans la page Administration de l'application ; sans moteur, les idées viennent du catalogue intégré.

GiftFinder a ses propres comptes : il ne reprend pas la connexion du portail YunoHost. Laisse l'application ouverte aux **visiteurs** si tu veux inviter des proches qui n'ont pas de compte sur ton serveur.

YunoHost 12.1.17 ou plus récent est nécessaire.

## Mises à jour

```bash
sudo yunohost app upgrade giftfinder -u https://github.com/znvcx/giftfinder_ynh
```

## Fonctionnement du paquet

- Node.js 22 est installé à part pour l'application, sans toucher au Node.js du système.
- GiftFinder écoute uniquement en local ; nginx le relaie sur le domaine et le chemin choisis.
- La base SQLite est dans `/home/yunohost.app/giftfinder` et fait partie des sauvegardes YunoHost.
- Le secret de chiffrement des clés IA et le code d'installation sont générés à l'installation et conservés dans les réglages de l'application.

## Licence

MIT, comme GiftFinder.
