#!/bin/sh

export FTP_PASSWORD="***"

export PGPASSWORD="***"
export MYSQL_PWD="***"

mkdir dumps

pg_dumpall -U postgres -h localhost -p 5432 --clean --file=dumps/pg_dump.sql
mysqldump --protocol tcp --user worldmech_worldm worldmech_worldm --result-file=dumps/mysql_dump.sql
sqlite3 sqlite-data/database.db ".backup 'dumps/sqlite_dump.db'"

duplicity --include "/root/uwm-data" --include "/root/wordpress-data" --include "/root/getinfo-data" --include "/root/dumps" --exclude '**' / \
    ftp://cf1305701@backup60.freehost.com.ua/backup --full-if-older-than 15D --no-encryption

duplicity remove-older-than 30D --force ftp://cf1305701@backup60.freehost.com.ua/backup

rm -r dumps

exit 0
