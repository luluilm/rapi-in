#!/bin/sh
# Starts a local MariaDB with demo data, then Tomcat on $PORT.
# Works as root (Render, plain Docker) and as a non-root user (Hugging Face Spaces).
set -e

PORT="${PORT:-7860}"
DATADIR="${DB_DATADIR:-/tmp/rapiin-db}"
SOCK=/tmp/rapiin-mysql.sock

sed -i "s/port=\"[0-9]*\" protocol=\"HTTP\/1.1\"/port=\"$PORT\" protocol=\"HTTP\/1.1\"/" "$CATALINA_HOME/conf/server.xml"

USEROPT=""
mkdir -p "$DATADIR"
if [ "$(id -u)" = "0" ]; then
  USEROPT="--user=mysql"
  chown -R mysql:mysql "$DATADIR"
fi

if [ ! -d "$DATADIR/mysql" ]; then
  mariadb-install-db --no-defaults $USEROPT --datadir="$DATADIR" \
    --auth-root-authentication-method=normal >/dev/null
fi

mariadbd --no-defaults $USEROPT --datadir="$DATADIR" --socket="$SOCK" \
  --pid-file=/tmp/rapiin-mysql.pid --bind-address=127.0.0.1 --port=3306 \
  --innodb-buffer-pool-size=16M --performance-schema=OFF \
  --character-set-server=utf8mb4 --collation-server=utf8mb4_general_ci &

SQL="mariadb --socket=$SOCK -uroot"
i=0
until mariadb-admin --socket="$SOCK" -uroot ping --silent 2>/dev/null; do
  i=$((i+1)); [ "$i" -gt 60 ] && echo "MariaDB failed to start" && exit 1
  sleep 1
done

$SQL <<EOSQL
CREATE DATABASE IF NOT EXISTS db_rapiin CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE USER IF NOT EXISTS '${DB_USER}'@'127.0.0.1' IDENTIFIED BY '${DB_PASS}';
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON db_rapiin.* TO '${DB_USER}'@'127.0.0.1';
GRANT ALL PRIVILEGES ON db_rapiin.* TO '${DB_USER}'@'localhost';
FLUSH PRIVILEGES;
EOSQL

if ! $SQL db_rapiin -e "SELECT 1 FROM users LIMIT 1" >/dev/null 2>&1; then
  echo "Importing demo data..."
  $SQL db_rapiin < /opt/rapiin/db_rapiin.sql
  # Move a few demo orders to today so the admin dashboard shows live numbers.
  $SQL db_rapiin -e "UPDATE orders SET created_at = NOW() - INTERVAL (7 - id) HOUR WHERE id IN (4,5,6);"
fi

echo "rapi.in is starting on port $PORT"
exec catalina.sh run
