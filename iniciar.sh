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

echo "Solicitando acesso administrativo ao MySQL..."

read -r -s -p "Digite a senha do MySQL para root: " SENHA_ROOT
echo

read -r -s -p "Digite a senha para agenda_user: " DB_SENHA
echo

if [ -z "$SENHA_ROOT" ] || [ -z "$DB_SENHA" ]; then
    echo "ERRO: As senhas não podem ficar vazias."
    exit 1
fi

escapar_opcao_mysql() {
    local valor=$1
    valor=${valor//\\/\\\\}
    valor=${valor//\"/\\\"}
    valor=${valor//$'\n'/\\n}
    valor=${valor//$'\r'/\\r}
    printf '%s' "$valor"
}

escapar_sql() {
    local valor=$1
    valor=${valor//\\/\\\\}
    valor=${valor//\'/\'\'}
    printf '%s' "$valor"
}

umask 077

ARQUIVO_CREDENCIAIS=$(mktemp)
ARQUIVO_SQL=$(mktemp)

trap 'rm -f "$ARQUIVO_CREDENCIAIS" "$ARQUIVO_SQL"' EXIT

SENHA_ROOT_OPCOES=$(escapar_opcao_mysql "$SENHA_ROOT")
DB_SENHA_OPCOES=$(escapar_opcao_mysql "$DB_SENHA")
DB_SENHA_SQL=$(escapar_sql "$DB_SENHA")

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
CREATE DATABASE IF NOT EXISTS agenda_contatos
    CHARACTER SET utf8mb4;

CREATE USER IF NOT EXISTS 'agenda_user'@'localhost'
IDENTIFIED BY '$DB_SENHA_SQL';

ALTER USER 'agenda_user'@'localhost'
IDENTIFIED BY '$DB_SENHA_SQL';

REVOKE CREATE, ALTER, INDEX
ON agenda_contatos.* FROM 'agenda_user'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE
ON agenda_contatos.* TO 'agenda_user'@'localhost';
EOF

echo "Configurando banco de dados..."

mysql --defaults-extra-file="$ARQUIVO_CREDENCIAIS" < "$ARQUIVO_SQL"

echo "Preparando tabela..."

mysql --defaults-extra-file="$ARQUIVO_CREDENCIAIS" < database/scripts/schema.sql

DB_SENHA_OPCOES=$(escapar_opcao_mysql "$DB_SENHA")

cat > "$ARQUIVO_CREDENCIAIS" <<EOF
[client]
user=agenda_user
password="$DB_SENHA_OPCOES"
host=localhost
EOF

if ! mysql --defaults-extra-file="$ARQUIVO_CREDENCIAIS" agenda_contatos -e "SELECT 1 FROM contatos LIMIT 0;" >/dev/null 2>&1; then
    echo "ERRO: Não foi possível validar o acesso de agenda_user."
    exit 1
fi

export DB_SENHA

unset SENHA_ROOT SENHA_ROOT_OPCOES DB_SENHA_OPCOES DB_SENHA_SQL

echo "Banco de dados preparado."
echo "Iniciando aplicação..."

mvn javafx:run
