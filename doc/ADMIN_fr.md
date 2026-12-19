### Réglages

Moteurs IA, inscriptions, quota quotidien, budget mensuel et comptes se règlent dans l'application, page **Administration** (menu à ton nom, en haut à droite).

Accès administrateur perdu ? Nomme un compte depuis le serveur :

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/make-admin.mjs personne@exemple.org
```

Le code d'installation (`__SETUP_CODE__`) ne sert que tant que l'instance n'a aucun administrateur.

### Mot de passe oublié

GiftFinder n'envoie pas d'e-mails. Dans **Administration**, « Lien de mot de passe » crée un lien valable 48 heures, à transmettre toi-même. Depuis le serveur :

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/reset-link.mjs personne@exemple.org
```

### Données et sauvegardes

La base SQLite se trouve dans `__DATA_DIR__`. Les sauvegardes YunoHost l'incluent (copie cohérente, prise sans arrêter le service). Le secret qui chiffre les clés IA est conservé dans les réglages de l'application et suit les sauvegardes.

### Journaux

```bash
journalctl -u __APP__ -n 100
```
