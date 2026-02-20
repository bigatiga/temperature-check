#!/bin/bash
src="/home/user/documents"
dest="/home/user/backup"
date=$(date +%Y-%m-%d)

mkdir -p "%dest"
cp -r "%src" "%dest/backup-$date"
echo "резервная копия сделана: backup-$date"
