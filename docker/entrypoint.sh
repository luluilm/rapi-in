#!/bin/sh
# Starts a local MariaDB with demo data, then Tomcat on $PORT (Render sets PORT).
set -e

PORT="${PORT:-8080}"
sed -i "s/port=\"8080\"/port=\"$PORT\"/" "$CATALINA_HOME/conf/server.xml"

mkdir -p /run/mysqld && chown mysql:mysql /run/mysqld
if [ ! -d /var/lib/mysql/mysql ]; then
  mariadb-install-db --user=mysql --datadir=/var/lib/mysql >/dev/null
fi

MYSQLD="$(command -v mariadbd || command -v mysqld || echo /usr/sbin/mariadbd)"
"$MYSQLD" --user=mysql --bind-address=127.0.0.1 --port=3306 \
  --innodb-buffer-pool-size=16M --performance-schema=OFF \
  --character-set-server=utf8mb4 --collation-server=utf8mb4_general_ci &

i=0
until mariadb-admin ping --silent 2>/dev/null; do
  i=$((i+1)); [ "$i" -gt 60 ] && echo "MariaDB failed to start" && exit 1
  sleep 1
done

mariadb -uroot <<SQL
CREATE DATABASE IF NOT EXISTS db_rapiin CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE USER IF NOT EXISTS '${DB_USER}'@'127.0.0.1' IDENTIFIED BY '${DB_PASS}';
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON db_rapiin.* TO '${DB_USER}'@'127.0.0.1';
GRANT ALL PRIVILEGES ON db_rapiin.* TO '${DB_USER}'@'localhost';
FLUSH PRIVILEGES;
SQL

if ! mariadb -uroot db_rapiin -e "SELECT 1 FROM users LIMIT 1" >/dev/null 2>&1; then
  echo "Importing demo data..."
  mariadb -uroot db_rapiin < /opt/rapiin/db_rapiin.sql
  # Move a few demo orders to today so the admin dashboard shows live numbers.
  mariadb -uroot db_rapiin -e "UPDATE orders SET created_at = NOW() - INTERVAL (7 - id) HOUR WHERE id IN (4,5,6);"
fi

exec catalina.sh run
