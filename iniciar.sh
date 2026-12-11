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

VERSAO_JAVA=$(java -version 2>&1 | head -n 1 | cut -d '"' -f 2)
VERSAO_MAJOR=$(echo "$VERSAO_JAVA" | cut -d '.' -f 1)

if ! [[ "$VERSAO_MAJOR" =~ ^[0-9]+$ ]] || [ "$VERSAO_MAJOR" -lt 17 ]; then
    echo "ERRO: É necessário Java 17 ou superior."
    exit 1
fi

if ! command -v mvn >/dev/null 2>&1; then
    echo "ERRO: Maven não está instalado."
    exit 1
fi

if ! command -v mysql >/dev/null 2>&1 || ! command -v mysqladmin >/dev/null 2>&1; then
    echo "ERRO: O cliente MySQL não está instalado."
    exit 1
fi

if ! mysqladmin ping -h localhost --silent >/dev/null 2>&1; then
    echo "ERRO: O servidor MySQL não está respondendo."
    exit 1
fi

echo "Solicitando acesso administrativo ao MySQL..."

read -r -s -p "Digite a senha do MySQL para root: " SENHA_ROOT
echo

read -r -s -p "Digite a senha para agenda_user: " DB_SENHA
echo

if [ -z "$DB_SENHA" ]; then
    echo "ERRO: A senha de agenda_user não pode ficar vazia."
    exit 1
fi

ARQUIVO_CREDENCIAIS=$(mktemp)
ARQUIVO_SQL=$(mktemp)

trap 'rm -f "$ARQUIVO_CREDENCIAIS" "$ARQUIVO_SQL"' EXIT

chmod 600 "$ARQUIVO_CREDENCIAIS" "$ARQUIVO_SQL"

SENHA_ROOT_OPCOES=${SENHA_ROOT//\\/\\\\}
SENHA_ROOT_OPCOES=${SENHA_ROOT_OPCOES//\"/\\\"}

DB_SENHA_OPCOES=${DB_SENHA//\\/\\\\}
DB_SENHA_OPCOES=${DB_SENHA_OPCOES//\"/\\\"}

DB_SENHA_SQL=${DB_SENHA//\\/\\\\}
DB_SENHA_SQL=${DB_SENHA_SQL//\'/\'\'}

cat > "$ARQUIVO_CREDENCIAIS" <<EOF
[client]
user=root
password="$SENHA_ROOT_OPCOES"
host=localhost
EOF

if ! mysql --defaults-extra-file="$ARQUIVO_CREDENCIAIS" -e "SELECT 1;" >/dev/null 2>&1; then
    echo "ERRO: Não foi possível autenticar como root."
    exit 1
fi

cat > "$ARQUIVO_SQL" <<EOF
CREATE DATABASE IF NOT EXISTS agenda_contatos;

CREATE USER IF NOT EXISTS 'agenda_user'@'localhost'
IDENTIFIED BY '$DB_SENHA_SQL';

GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX
ON agenda_contatos.* TO 'agenda_user'@'localhost';

ALTER USER 'agenda_user'@'localhost'
IDENTIFIED BY '$DB_SENHA_SQL';
EOF

echo "Configurando banco de dados..."

mysql --defaults-extra-file="$ARQUIVO_CREDENCIAIS" < "$ARQUIVO_SQL"

cat > "$ARQUIVO_CREDENCIAIS" <<EOF
[client]
user=agenda_user
password="$DB_SENHA_OPCOES"
host=localhost
EOF

echo "Preparando tabela..."

mysql --defaults-extra-file="$ARQUIVO_CREDENCIAIS" agenda_contatos < database/scripts/schema.sql

export DB_SENHA

echo "Banco de dados preparado."
echo "Iniciando aplicação..."

mvn javafx:run
