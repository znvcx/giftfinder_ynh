#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# Installe les dépendances Node.js de GiftFinder (sans les outils de développement).
_giftfinder_npm_install() {
    pushd "$install_dir" >/dev/null
    ynh_hide_warnings ynh_exec_as_app npm ci --omit=dev --no-audit --no-fund --cache="$install_dir/.npm-cache"
    ynh_safe_rm "$install_dir/.npm-cache"
    popd >/dev/null
}

# Écrit le fichier .env lu par le service à partir des réglages de l'application.
_giftfinder_write_env() {
    ynh_config_add --template="env" --destination="$install_dir/.env"
    chmod 400 "$install_dir/.env"
    chown "$app:$app" "$install_dir/.env"
}

# Copie cohérente de la base SQLite, service démarré (utilisée par la sauvegarde).
_giftfinder_db_snapshot() {
    if [ -f "$data_dir/giftfinder.db" ]; then
        ynh_safe_rm "$data_dir/giftfinder.snapshot.db"
        sqlite3 "$data_dir/giftfinder.db" ".backup '$data_dir/giftfinder.snapshot.db'"
        chown "$app:$app" "$data_dir/giftfinder.snapshot.db"
    fi
}

# Après une restauration : la copie cohérente remplace la base et ses journaux.
_giftfinder_db_from_snapshot() {
    if [ -f "$data_dir/giftfinder.snapshot.db" ]; then
        mv -f "$data_dir/giftfinder.snapshot.db" "$data_dir/giftfinder.db"
        ynh_safe_rm "$data_dir/giftfinder.db-wal"
        ynh_safe_rm "$data_dir/giftfinder.db-shm"
    fi
}
