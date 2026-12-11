#!/bin/bash

set -e

cd "$(dirname "$0")"

echo "=================================="
echo "       AGENDA DE CONTATOS"
echo "=================================="

if ! command -v java >/dev/null 2>&1; then
    echo "ERRO: Java não está instalado."
    exit 1
fi

VERSAO_JAVA=$(java -version 2>&1 | awk -F '"' '/version/ { print $2; exit }')
VERSAO_MAJOR=${VERSAO_JAVA%%.*}

if [ -z "$VERSAO_MAJOR" ] || [ "$VERSAO_MAJOR" -lt 17 ]; then
    echo "ERRO: É necessário Java 17 ou superior."
    exit 1
fi

if ! command -v mvn >/dev/null 2>&1; then
    echo "ERRO: Maven não está instalado."
    exit 1
fi

if ! command -v mysql >/dev/null 2>&1; then
    echo "ERRO: Cliente MySQL não está instalado."
    exit 1
fi

read -r -s -p "Digite a senha para agenda_user: " DB_SENHA
echo

if [ -z "$DB_SENHA" ]; then
    echo "ERRO: A senha não pode ficar vazia."
    exit 1
fi

if [[ ! "$DB_SENHA" =~ ^[a-zA-Z0-9@#._-]+$ ]]; then
    echo "ERRO: Use apenas letras, números e os caracteres @ # . _ - na senha."
    exit 1
fi

echo "Configurando banco de dados..."

mysql -u root -p <<EOF
CREATE DATABASE IF NOT EXISTS agenda_contatos
    CHARACTER SET utf8mb4;

DROP USER IF EXISTS 'agenda_user'@'localhost';

CREATE USER 'agenda_user'@'localhost'
IDENTIFIED BY '$DB_SENHA';

GRANT SELECT, INSERT, UPDATE, DELETE
ON agenda_contatos.* TO 'agenda_user'@'localhost';

SOURCE database/scripts/schema.sql;
EOF

export DB_SENHA

echo "Banco de dados preparado."
echo "Iniciando aplicação..."

mvn javafx:run
