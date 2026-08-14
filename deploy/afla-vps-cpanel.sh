#!/bin/bash
# ============================================================
#  Déploiement AFLA CONFIANCE sur le VPS cPanel (Contabo)
#  Domaine unique : https://afla.coneke.ma
#    - docroot  = public_html/afla/backend/public
#    - le build React est copié DANS ce docroot (SPA + API même origine)
#  Idempotent : relançable sans casser l'existant.
#  À exécuter en root sur le serveur.
# ============================================================
set -u

DOMAIN=afla.coneke.ma
ROOTDOMAIN=coneke.ma
REPO=https://github.com/YAZNAG/AFLA-conF-.git
ADMIN_EMAIL=admin@afla.ma
# Mot de passe admin : généré au premier déploiement, conservé dans
# /home/<user>/.afla_admin (jamais dans le dépôt — il est public).

echo "### 0. Compte cPanel propriétaire de ${ROOTDOMAIN} ###"
U=$(/usr/local/cpanel/scripts/whoowns ${ROOTDOMAIN} 2>/dev/null)
[ -z "$U" ] && U=$(grep "^${ROOTDOMAIN}:" /etc/userdatadomains | cut -d' ' -f2 | cut -d'=' -f1)
if [ -z "$U" ]; then echo "!!! Impossible de trouver le compte de ${ROOTDOMAIN}"; exit 1; fi
H=/home/$U
APP=$H/public_html/afla
echo "  compte: $U"

PHPCLI=/opt/cpanel/ea-php83/root/usr/bin/php
[ -x "$PHPCLI" ] || PHPCLI=/opt/cpanel/ea-php82/root/usr/bin/php
[ -x "$PHPCLI" ] || PHPCLI=php
PHPVHOST=$(basename $(dirname $(dirname $(dirname $PHPCLI))) 2>/dev/null || echo ea-php82)
echo "  php: $PHPCLI ($PHPVHOST)"

echo "### 1. Clone / mise à jour du dépôt ###"
if [ -d $APP/.git ]; then
  sudo -u $U bash -lc "cd $APP && git fetch origin && git reset --hard origin/main 2>&1 | tail -1"
else
  sudo -u $U bash -lc "git clone --depth 1 $REPO $APP 2>&1 | tail -1"
fi
[ -f $APP/backend/artisan ] || { echo '!!! Clone incomplet'; exit 1; }

echo "### 2. Sous-domaine ${DOMAIN} (idempotent) ###"
uapi --user=$U SubDomain addsubdomain domain=afla rootdomain=$ROOTDOMAIN dir=afla/backend/public >/dev/null 2>&1 && echo "  sous-domaine créé" || echo "  sous-domaine existe"
whmapi1 php_set_vhost_versions version=$PHPVHOST vhost=$DOMAIN >/dev/null 2>&1 || true

echo "### 3. Base MySQL ###"
DBNAME=${U}_afla
DBUSER=${U}_afla
if [ -f $H/.afla_db ]; then
  DBPASS=$(cat $H/.afla_db)
else
  DBPASS=$(openssl rand -base64 18 | tr -dc 'A-Za-z0-9' | cut -c1-20)
  uapi --user=$U Mysql create_database name=$DBNAME >/dev/null 2>&1 || true
  uapi --user=$U Mysql create_user name=$DBUSER password="$DBPASS" >/dev/null 2>&1 || true
  uapi --user=$U Mysql set_privileges_on_database user=$DBUSER database=$DBNAME privileges=ALL >/dev/null 2>&1 || true
  echo "$DBPASS" > $H/.afla_db; chmod 600 $H/.afla_db; chown $U:$U $H/.afla_db
fi
echo "  DB=$DBNAME"

if [ -f $H/.afla_admin ]; then
  ADMIN_PASSWORD=$(cat $H/.afla_admin)
else
  ADMIN_PASSWORD=$(openssl rand -base64 18 | tr -dc 'A-Za-z0-9' | cut -c1-14)
  echo "$ADMIN_PASSWORD" > $H/.afla_admin; chmod 600 $H/.afla_admin; chown $U:$U $H/.afla_admin
fi

echo "### 4. Backend Laravel ###"
cd $APP/backend
mkdir -p storage/framework/{cache/data,sessions,views} storage/logs storage/app/public bootstrap/cache
FRESH_ENV=0
if [ ! -f .env ]; then
  FRESH_ENV=1
  cat > .env <<EOF
APP_NAME="AFLA CONFIANCE"
APP_ENV=production
APP_DEBUG=false
APP_URL=https://$DOMAIN
APP_TIMEZONE=Africa/Casablanca
APP_LOCALE=fr
APP_FALLBACK_LOCALE=fr

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=$DBNAME
DB_USERNAME=$DBUSER
DB_PASSWORD=$DBPASS

ADMIN_EMAIL=$ADMIN_EMAIL
ADMIN_PASSWORD=$ADMIN_PASSWORD

SESSION_DRIVER=file
CACHE_STORE=file
QUEUE_CONNECTION=sync
LOG_CHANNEL=stack
LOG_LEVEL=error

SANCTUM_STATEFUL_DOMAINS=$DOMAIN
FRONTEND_URL=https://$DOMAIN
EOF
fi
chown -R $U:$U $APP
sudo -u $U bash -lc "cd $APP/backend && export COMPOSER_ALLOW_SUPERUSER=1 && composer install --no-dev --optimize-autoloader --no-interaction 2>&1 | tail -1"
if [ "$FRESH_ENV" = "1" ]; then
  sudo -u $U bash -lc "cd $APP/backend && $PHPCLI artisan key:generate --force 2>&1 | tail -1"
  sudo -u $U bash -lc "cd $APP/backend && $PHPCLI artisan migrate:fresh --seed --force 2>&1 | tail -2"
else
  sudo -u $U bash -lc "cd $APP/backend && $PHPCLI artisan migrate --force 2>&1 | tail -2"
fi
sudo -u $U bash -lc "cd $APP/backend && $PHPCLI artisan config:clear >/dev/null 2>&1; $PHPCLI artisan route:clear >/dev/null 2>&1; $PHPCLI artisan config:cache 2>&1 | tail -1"

echo "### 5. Frontend React (build puis copie dans le docroot) ###"
sudo -u $U bash -lc "cd $APP/frontend && npm ci --no-audit --no-fund 2>&1 | tail -1"
sudo -u $U bash -lc "cd $APP/frontend && VITE_API_URL=https://$DOMAIN/api/v1 npm run build 2>&1 | tail -1"
# Copie du build dans backend/public (même origine que l'API).
sudo -u $U bash -lc "cp -a $APP/frontend/dist/. $APP/backend/public/"

echo "### 6. Permissions ###"
chown -R $U:$U $APP
find $APP/backend/public -type d -exec chmod 755 {} \;
find $APP/backend/public -type f -exec chmod 644 {} \;

echo "### 7. AutoSSL ###"
/usr/local/cpanel/bin/autossl_check --user=$U >/dev/null 2>&1 && echo "  AutoSSL lancé" || echo "  (file d'attente)"

echo "### 8. Script de mise à jour ###"
cat > $H/afla-update.sh <<UPD
#!/bin/bash
# Mise à jour AFLA : git pull + composer + migrate + rebuild front.
U=$U; APP=$APP; PHPCLI=$PHPCLI
cd \$APP || exit 1
sudo -u \$U bash -lc "cd \$APP && git pull --ff-only 2>&1 | tail -1"
export COMPOSER_ALLOW_SUPERUSER=1
sudo -u \$U bash -lc "cd \$APP/backend && composer install --no-dev --optimize-autoloader --no-interaction 2>&1 | tail -1"
sudo -u \$U bash -lc "cd \$APP/backend && \$PHPCLI artisan migrate --force 2>&1 | tail -1 && \$PHPCLI artisan config:clear >/dev/null; \$PHPCLI artisan config:cache >/dev/null"
sudo -u \$U bash -lc "cd \$APP/frontend && npm ci --no-audit --no-fund 2>&1 | tail -1 && VITE_API_URL=https://$DOMAIN/api/v1 npm run build 2>&1 | tail -1"
sudo -u \$U bash -lc "cp -a \$APP/frontend/dist/. \$APP/backend/public/"
echo "Mise à jour terminée."
UPD
chmod +x $H/afla-update.sh

echo ""
echo "### 9. Vérification ###"
echo -n "  SPA  / : "; curl -sk -o /dev/null -w "%{http_code}\n" https://$DOMAIN/ --resolve $DOMAIN:443:127.0.0.1
echo -n "  API  /api/v1/user : "; curl -sk -o /dev/null -w "%{http_code}\n" https://$DOMAIN/api/v1/user --resolve $DOMAIN:443:127.0.0.1

echo ""
echo "============ RÉSULTAT ============"
echo "App    : https://$DOMAIN"
echo "Login  : $ADMIN_EMAIL / $ADMIN_PASSWORD"
echo "DB     : $DBNAME (pass dans $H/.afla_db)"
echo "Update : bash $H/afla-update.sh"
echo "=================================="
