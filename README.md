# Agenda de Contatos

Aplicação desktop para gerenciamento de contatos, desenvolvida em Java com JavaFX e integração com MySQL.

## Funcionalidades

- Cadastro de contatos.
- Listagem de contatos.
- Busca de contatos por nome.
- Edição de contatos.
- Remoção de contatos.
- Persistência dos dados em MySQL.

## Tecnologias

- Java 17
- JavaFX 17
- MySQL
- JDBC
- Maven
- JUnit 5

## Requisitos

Antes de executar o projeto, tenha instalado:

- JDK 17.
- Maven.
- MySQL Server em execução.

## Banco de dados

O banco utilizado pela aplicação é `agenda_contatos`. A estrutura da tabela é criada pelo script:

```text
database/scripts/schema.sql
```

Execute esse script no MySQL antes de iniciar a aplicação.

A conexão utiliza o usuário `root` e lê a senha pela variável de ambiente `DB_SENHA`. Configure essa variável no terminal antes de executar o projeto.

## Como executar

Clone o repositório:

```bash
git clone https://github.com/Horizon-Earth/Agenda_Contatos.git
cd Agenda_Contatos
```

Configure a variável de ambiente com a senha do MySQL:

```bash
export DB_SENHA="sua_senha"
```

Compile e execute a aplicação:

```bash
mvn clean javafx:run
```

## Testes

Para executar os testes automatizados:

```bash
mvn test
```

## Organização do projeto

```text
Agenda_Contatos/
├── database/
│   └── scripts/
├── docs/
├── resources/
├── src/
│   ├── main/
│   └── test/
├── pom.xml
└── README.md
```

## Licença

Este projeto está sob a licença MIT. Consulte o arquivo [LICENSE](LICENSE) para mais informações.
