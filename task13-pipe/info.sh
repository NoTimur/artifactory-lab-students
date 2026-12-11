#!/usr/bin/env bash
# info.sh — выводит контрольную сумму артефакта
# ВПИШИТЕ пароль и название поля для grep:
PASSWORD="Timur2004"

curl -s -u admin:$PASSWORD \
  http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz \
  | grep "38a5ea3b657efbe3ebb8d465e4e323a90b463affebaf21ac9ea7fb31d1bb09fc" | cut -d'"' -f4 | sort -u
