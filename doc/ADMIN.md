### Settings

AI engines, registrations, daily quota, monthly budget and accounts are managed in the app, under **Administration** (menu under your name, top right).

Lost administrator access? Promote an account from the server:

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/make-admin.mjs person@example.org
```

The setup code (`__SETUP_CODE__`) only works while the instance has no administrator.

### Forgotten password

GiftFinder sends no email. In **Administration**, "Lien de mot de passe" creates a link valid for 48 hours, to pass on yourself. From the server:

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/reset-link.mjs person@example.org
```

### Data and backups

The SQLite database lives in `__DATA_DIR__`. YunoHost backups include it (a consistent copy, taken without stopping the service). The secret that encrypts AI keys is stored in the app settings and travels with backups.

### Logs

```bash
journalctl -u __APP__ -n 100
```
