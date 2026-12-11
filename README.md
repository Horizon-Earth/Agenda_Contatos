<p align="left">
  <img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/contatos.svg" width="48" height="48" alt="Ícone da Agenda de Contatos">
</p>

# Agenda de Contatos

**Organize seus contatos em uma aplicação desktop.** Projeto desenvolvido em Java, JavaFX e MySQL · versão **4.1.2**.

[Como executar](#como-executar) · [Funcionalidades](#funcionalidades) · [Banco de dados](database/README.md) · [Documentação](docs/README.md) · [Horizon Earth](https://github.com/Horizon-Earth)

## Objetivo

Disponibilizar uma aplicação para cadastrar e administrar contatos, aplicando conceitos de Programação Orientada a Objetos e persistindo os registros em um banco de dados MySQL.

## Funcionalidades

- Cadastrar contatos com nome, telefone e e-mail.
- Listar os contatos cadastrados.
- Pesquisar contatos pelo nome.
- Selecionar e editar os dados de um contato.
- Remover contatos com confirmação.
- Armazenar os registros no MySQL.

## Demonstração visual

![Mockup da Agenda de Contatos com formulário, busca e tabela](docs/ui-ux/mockups/agenda.svg)

<sub>A imagem é um mockup de interface para apresentar a proposta visual do projeto.</sub>

## Tecnologias utilizadas

- **Java 17**
- **JavaFX** para a interface gráfica
- **Maven** para gerenciamento de dependências e execução
- **MySQL** para persistência dos contatos
- **JUnit** para testes automatizados

## Como executar

### Requisitos

- JDK 17.
- Maven.
- MySQL Server em execução.

### 1. Clonar o repositório

~~~bash
git clone https://github.com/Horizon-Earth/Agenda_Contatos.git
cd Agenda_Contatos
~~~

### 2. Criar o banco de dados

~~~bash
mysql -u root -p < database/scripts/schema.sql
~~~

O comando solicita a senha do usuário `root` do MySQL. O script cria a estrutura necessária para a Agenda.

### 3. Configurar a senha e executar

Em Bash, configure a variável de ambiente `DB_SENHA` sem gravar a senha no repositório:

~~~bash
read -rsp 'Senha do MySQL: ' DB_SENHA; echo
export DB_SENHA
mvn clean javafx:run
~~~

O código utiliza o usuário `root` em `localhost:3306`. Nunca publique credenciais no GitHub.

### 4. Executar os testes

~~~bash
mvn test
~~~

## Organização do repositório

~~~text
Agenda_Contatos/
├── README.md
├── LICENSE
├── .gitignore
├── pom.xml
├── src/
│   ├── main/java/   # Código-fonte Java
│   └── test/java/   # Testes automatizados
├── resources/       # FXML, estilos, imagens e ícones
├── database/        # DER, diagrama lógico e scripts SQL
├── docs/            # UML, arquitetura, UI/UX e apresentações
└── support/         # Documentos e tutoriais de apoio
~~~

## Documentação

- [Visão geral da documentação](docs/README.md)
- [Código-fonte e testes](src/README.md)
- [Banco de dados, DER, DL e scripts](database/README.md)
- [Diagrama de arquitetura](docs/diagrams/README.md)
- [Diagrama de classes](docs/uml/README.md)
- [Wireframes, mockups e protótipo](docs/ui-ux/README.md)
- [Equipe e histórico de contribuições](docs/equipe.md)
- [Roteiro de apresentação](docs/presentations/README.md)
- [Materiais de apoio](support/README.md)

## Equipe

A Agenda faz parte dos projetos da **Horizon Earth**. Consulte os [integrantes e suas funções no perfil da organização](https://github.com/Horizon-Earth#equipe). O histórico de commits deste repositório registra as alterações realizadas no projeto.

## Licença

Este projeto está sob a [licença MIT](LICENSE).
