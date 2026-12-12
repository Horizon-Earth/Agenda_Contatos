#!/bin/bash

set -e

cd "$(dirname "$0")"

echo "=================================="
echo "       AGENDA DE CONTATOS"
echo "=================================="

detectar_sistema() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        SISTEMA="macos"
    elif [[ -r /etc/os-release ]]; then
        . /etc/os-release
        case "$ID" in
            ubuntu|debian|linuxmint|pop) SISTEMA="debian" ;;
            fedora) SISTEMA="fedora" ;;
            arch|manjaro|endeavouros) SISTEMA="arch" ;;
        esac
    fi
}

java_ok() {
    command -v java >/dev/null 2>&1 || return 1
    VERSAO=$(java -version 2>&1 | awk -F '"' '/version/ {print $2; exit}')
    MAJOR=$(echo "$VERSAO" | sed 's/^1\.//' | cut -d. -f1)
    [[ "$MAJOR" =~ ^[0-9]+$ ]] && (( MAJOR >= 17 ))
}

detectar_sistema
FALTA_JAVA=false
FALTA_MAVEN=false
FALTA_MYSQL=false
FALTA_SERVIDOR=false
java_ok || FALTA_JAVA=true
command -v mvn >/dev/null 2>&1 || FALTA_MAVEN=true
command -v mysql >/dev/null 2>&1 && command -v mysqladmin >/dev/null 2>&1 || FALTA_MYSQL=true

case "$SISTEMA" in
    debian) dpkg-query -W -f='${Status}' mysql-server 2>/dev/null | grep -q "install ok installed" || FALTA_SERVIDOR=true ;;
    fedora) rpm -q mysql-server >/dev/null 2>&1 || FALTA_SERVIDOR=true ;;
    arch) pacman -Q mariadb >/dev/null 2>&1 || FALTA_SERVIDOR=true ;;
    macos)
        if command -v brew >/dev/null 2>&1; then
            brew list --versions mysql >/dev/null 2>&1 || FALTA_SERVIDOR=true
        elif ! command -v mysqld >/dev/null 2>&1; then
            FALTA_SERVIDOR=true
        fi
        ;;
    *)
        if ! command -v mysqld >/dev/null 2>&1 && ! command -v mariadbd >/dev/null 2>&1; then
            FALTA_SERVIDOR=true
        fi
        ;;
esac

if [[ "$FALTA_JAVA" == true || "$FALTA_MAVEN" == true || "$FALTA_MYSQL" == true || "$FALTA_SERVIDOR" == true ]]; then
    echo "Dependências ausentes:"
    [[ "$FALTA_JAVA" == true ]] && echo "- Java 17 ou superior"
    [[ "$FALTA_MAVEN" == true ]] && echo "- Maven"
    [[ "$FALTA_MYSQL" == true ]] && echo "- Cliente MySQL"
    [[ "$FALTA_SERVIDOR" == true ]] && echo "- MySQL Server"
    read -r -p "Deseja instalar as dependências ausentes? (s/n): " RESPOSTA
    if [[ "$RESPOSTA" != "s" && "$RESPOSTA" != "S" ]]; then
        echo "Instalação cancelada. Nenhuma dependência foi instalada."
        exit 0
    fi

    case "$SISTEMA" in
        debian)
            PACOTES=()
            [[ "$FALTA_JAVA" == true ]] && PACOTES+=(openjdk-17-jdk)
            [[ "$FALTA_MAVEN" == true ]] && PACOTES+=(maven)
            [[ "$FALTA_MYSQL" == true || "$FALTA_SERVIDOR" == true ]] && PACOTES+=(mysql-server default-mysql-client)
            sudo apt-get update
            sudo apt-get install -y "${PACOTES[@]}"
            ;;
        fedora)
            PACOTES=()
            [[ "$FALTA_JAVA" == true ]] && PACOTES+=(java-17-openjdk-devel)
            [[ "$FALTA_MAVEN" == true ]] && PACOTES+=(maven)
            [[ "$FALTA_MYSQL" == true || "$FALTA_SERVIDOR" == true ]] && PACOTES+=(mysql-server mysql)
            sudo dnf install -y "${PACOTES[@]}"
            ;;
        arch)
            PACOTES=()
            [[ "$FALTA_JAVA" == true ]] && PACOTES+=(jdk17-openjdk)
            [[ "$FALTA_MAVEN" == true ]] && PACOTES+=(maven)
            [[ "$FALTA_MYSQL" == true || "$FALTA_SERVIDOR" == true ]] && PACOTES+=(mariadb)
            sudo pacman -Sy --needed "${PACOTES[@]}"
            if [[ "$FALTA_SERVIDOR" == true && ! -d /var/lib/mysql/mysql ]]; then
                sudo mariadb-install-db --user=mysql --basedir=/usr --datadir=/var/lib/mysql
            fi
            ;;
        macos)
            command -v brew >/dev/null 2>&1 || { echo "Instale o Homebrew primeiro: https://brew.sh"; exit 1; }
            [[ "$FALTA_JAVA" == true ]] && brew install openjdk@17
            [[ "$FALTA_MAVEN" == true ]] && brew install maven
            [[ "$FALTA_MYSQL" == true || "$FALTA_SERVIDOR" == true ]] && brew install mysql
            if brew list --versions openjdk@17 >/dev/null 2>&1; then
                export JAVA_HOME="$(brew --prefix openjdk@17)/libexec/openjdk.jdk/Contents/Home"
                export PATH="$JAVA_HOME/bin:$PATH"
            fi
            ;;
        *)
            echo "Sistema não suportado para instalação automática. Instale as dependências manualmente."
            exit 1
            ;;
    esac
fi

if ! java_ok || ! command -v mvn >/dev/null 2>&1 || ! command -v mysql >/dev/null 2>&1 || ! command -v mysqladmin >/dev/null 2>&1; then
    echo "ERRO: ainda há dependências ausentes. Verifique a instalação."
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
    echo
    echo "O serviço MySQL não está em execução."
    read -r -p "Deseja tentar iniciá-lo agora? (s/n): " INICIAR_MYSQL
    if [[ "$INICIAR_MYSQL" == "s" || "$INICIAR_MYSQL" == "S" ]]; then
        case "$SISTEMA" in
            macos) brew services start mysql ;;
            debian) sudo systemctl start mysql ;;
            fedora) sudo systemctl start mysqld ;;
            arch) sudo systemctl start mariadb ;;
            *) echo "Inicie o serviço MySQL manualmente."; exit 1 ;;
        esac
    else
        echo "Inicie o serviço MySQL e execute ./iniciar.sh novamente."
        exit 1
    fi
    if ! mysqladmin ping -h localhost --silent >/dev/null 2>&1; then
        echo "ERRO: O servidor MySQL continua sem responder."
        exit 1
    fi
fi

echo "Solicitando acesso administrativo ao MySQL..."

read -r -s -p "Digite a senha do MySQL para root (pressione Enter somente se usar autenticação pelo sistema): " SENHA_ROOT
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

MODO_ADMIN="senha"
if ! mysql --defaults-extra-file="$ARQUIVO_CREDENCIAIS" -e "SELECT 1;" >/dev/null 2>&1; then
    if sudo mysql -e "SELECT 1;" >/dev/null 2>&1; then
        MODO_ADMIN="sistema"
    else
        echo "ERRO: Não foi possível autenticar como root pela senha informada nem pela autenticação do sistema."
        exit 1
    fi
fi

mysql_admin() {
    if [[ "$MODO_ADMIN" == "sistema" ]]; then
        sudo mysql "$@"
    else
        mysql --defaults-extra-file="$ARQUIVO_CREDENCIAIS" "$@"
    fi
}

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

mysql_admin < "$ARQUIVO_SQL"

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
