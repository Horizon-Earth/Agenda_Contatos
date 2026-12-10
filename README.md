<div align="center">

# 📇 Agenda de Contatos

**Aplicação desktop para gerenciamento de contatos**

![Versão](https://img.shields.io/badge/vers%C3%A3o-4.1.2-blue)
![Java](https://img.shields.io/badge/Java-17-ED8B00?logo=openjdk&logoColor=white)
![JavaFX](https://img.shields.io/badge/JavaFX-17-2C5AA0)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![Licença](https://img.shields.io/badge/licen%C3%A7a-MIT-green)

Desenvolvido em Java com JavaFX, JDBC e banco de dados MySQL.

</div>

---

## 📝 Sobre o projeto

O **Agenda de Contatos** é uma aplicação desktop que permite cadastrar e administrar contatos em um banco de dados MySQL. A interface é desenvolvida com JavaFX, enquanto o acesso e a manipulação dos dados são realizados por JDBC.

## 🎯 Funcionalidades

- Cadastro de contatos.
- Listagem dos contatos cadastrados.
- Busca de contatos por nome.
- Edição de informações.
- Remoção de contatos.
- Persistência dos dados no MySQL.

## Integração e equipe

A Agenda pode ser executada de forma independente. Sua abertura pelo menu do [LoginSystem](https://github.com/Horizon-Earth/LoginSystem) ainda não aparece na versão publicada. Consulte a [equipe e a divisão de funções](docs/equipe.md).

## 🛠 Tecnologias

- **Java 17** — linguagem de programação.
- **JavaFX 17** — interface gráfica.
- **MySQL** — banco de dados relacional.
- **JDBC / MySQL Connector/J** — comunicação com o banco.
- **Maven** — gerenciamento de dependências e execução.
- **JUnit 5** — testes automatizados.

## ⚙️ Requisitos

Antes de executar o projeto, instale:

- JDK 17.
- Maven.
- MySQL Server.

## 🗄️ Banco de dados

A aplicação utiliza o banco `agenda_contatos` e a tabela `contatos`.

Com o MySQL em execução, crie a estrutura do banco utilizando o script:

```bash
mysql -u root -p < database/scripts/schema.sql
```

A conexão está configurada para `localhost:3306`, com o usuário `root`. A senha é obtida pela variável de ambiente `DB_SENHA`.

No Linux, configure a variável no terminal:

```bash
export DB_SENHA="sua_senha"
```

Não compartilhe nem versione senhas ou credenciais pessoais.

## 🚀 Como executar

Clone o repositório e acesse a pasta:

```bash
git clone https://github.com/Horizon-Earth/Agenda_Contatos.git
cd Agenda_Contatos
```

Após configurar o banco de dados e a variável `DB_SENHA`, execute:

```bash
mvn clean javafx:run
```

## 🧪 Testes

Para executar os testes automatizados:

```bash
mvn test
```

## 📂 Organização do projeto

```text
Agenda_Contatos/
├── database/
│   └── scripts/
│       └── schema.sql
├── docs/
├── resources/
├── src/
│   ├── main/
│   └── test/
├── .gitignore
├── LICENSE
├── pom.xml
└── README.md
```

## 🔒 Segurança

- As operações SQL utilizam `PreparedStatement`.
- A senha do banco é lida por variável de ambiente.
- Credenciais pessoais não devem ser adicionadas ao repositório.

## 📄 Licença

Distribuído sob a licença MIT. Consulte o arquivo [LICENSE](LICENSE).

---

<div align="center">

**Horizon Earth**

</div>
