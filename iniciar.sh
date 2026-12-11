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
VERSAO_MAJOR=${VERSAO_JAVA%%.*}

if [ -z "$VERSAO_MAJOR" ] || [ "$VERSAO_MAJOR" -lt 17 ]; then
    echo "ERRO: É necessário Java 17 ou superior."
    exit 1
fi

echo "Java $VERSAO_JAVA detectado."

if ! command -v mvn >/dev/null 2>&1; then
    echo "ERRO: Maven não está instalado."
    exit 1
fi

if ! mvn -version >/dev/null 2>&1; then
    echo "ERRO: Não foi possível executar o Maven."
    exit 1
fi

echo "Maven disponível."

if ! command -v mysql >/dev/null 2>&1; then
    echo "ERRO: Cliente MySQL não está instalado."
    exit 1
fi

if ! mysql --version >/dev/null 2>&1; then
    echo "ERRO: Não foi possível executar o cliente MySQL."
    exit 1
fi

echo "Cliente MySQL disponível."

echo "Verificando servidor MySQL..."

if ! mysqladmin ping -h localhost --silent >/dev/null 2>&1; then
    echo "ERRO: O servidor MySQL não está respondendo."
    exit 1
fi

echo "Servidor MySQL disponível."

read -r -s -p "Digite a senha do MySQL para agenda_user: " DB_SENHA
echo

if [ -z "$DB_SENHA" ]; then
    echo "ERRO: A senha não pode ficar vazia."
    exit 1
fi

export DB_SENHA

echo "Testando conexão com o banco..."

if ! MYSQL_PWD="$DB_SENHA" mysql -u agenda_user -D agenda_contatos -e "SELECT 1;" >/dev/null 2>&1; then
    echo "ERRO: Não foi possível conectar ao banco de dados."
    exit 1
fi

echo "Conexão estabelecida."
echo "Preparando tabela..."

MYSQL_PWD="$DB_SENHA" mysql -u agenda_user agenda_contatos < database/scripts/schema.sql

echo "Banco de dados preparado."
echo "Iniciando aplicação..."

mvn javafx:run
