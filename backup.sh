#!/bin/sh

export FTP_PASSWORD="***"

mkdir dumps

docker exec uwithme-postgres pg_dumpall -U postgres --clean > dumps/pg_dump.sql
docker exec worldmech-mysql sh -c 'MYSQL_PWD="$MYSQL_PASSWORD" exec mysqldump --user="$MYSQL_USER" "$MYSQL_DATABASE"' > dumps/mysql_dump.sql

duplicity --include "/root/uwm-data" --include "/root/wordpress-data" --include "/root/dumps" --exclude '**' / \
    ftp://cf1305701@backup60.freehost.com.ua/backup --full-if-older-than 15D --no-encryption

duplicity remove-older-than 30D --force ftp://cf1305701@backup60.freehost.com.ua/backup

rm -r dumps

exit 0
