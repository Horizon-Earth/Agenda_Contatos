#!/bin/bash

set -e

echo "=================================="
echo "       AGENDA DE CONTATOS"
echo "=================================="

if ! command -v java >/dev/null 2>&1; then
    echo "ERRO: Java não está instalado."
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

echo "Verificando servidor MySQL..."

if ! mysqladmin ping -h localhost --silent >/dev/null 2>&1; then
    echo "ERRO: O servidor MySQL não está respondendo."
    exit 1
fi

echo "Servidor MySQL disponível."

read -r -s -p "Digite a senha do MySQL para agenda_user: " DB_SENHA
echo

export DB_SENHA

echo "Preparando banco de dados..."

mysql -u agenda_user -p"$DB_SENHA" < database/scripts/schema.sql

echo "Banco de dados preparado."
echo "Iniciando aplicação..."

mvn javafx:run