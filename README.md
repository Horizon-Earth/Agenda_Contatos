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

![Captura da aplicação Agenda de Contatos](docs/ui-ux/mockups/agenda-demo.jpg)

<sub>Captura de tela da aplicação em execução, apresentando o formulário, a busca e a tabela de contatos.</sub>

## Tecnologias utilizadas

- **Java 17**
- **JavaFX** para a interface gráfica
- **Maven** para gerenciamento de dependências e execução
- **MySQL** para persistência dos contatos
- **JUnit** para testes automatizados

## Como executar

### Requisitos

- Bash.
- Conexão com a internet caso seja necessário instalar dependências.
- Instalação automática de dependências disponível para Ubuntu/Debian, Fedora e Arch Linux.
- No macOS, é necessário ter o Homebrew instalado para permitir a instalação automática.
- Em outros sistemas, Java 17+, Maven e MySQL Server com o cliente mysql devem ser instalados manualmente.
- No Arch Linux, o script utiliza MariaDB, compatível com o protocolo MySQL utilizado pela aplicação.

### 1. Clonar o repositório

~~~bash
git clone https://github.com/Horizon-Earth/Agenda_Contatos.git
cd Agenda_Contatos
~~~

### 2. Inicializar a aplicação

Execute:

~~~bash
bash iniciar.sh
~~~

O script solicita a senha administrativa do MySQL e a senha que será utilizada pelo usuário **agenda_user**. Em instalações que usam autenticação por socket, pressione Enter no campo da senha de root; o script tentará autenticar pela autorização administrativa do sistema. A senha de **agenda_user** é definida pelo usuário e não é a senha do Linux.

Com a autenticação administrativa, o script:

1. Cria o banco de dados **agenda_contatos**, caso ainda não exista.
2. Cria o usuário **agenda_user**, caso ainda não exista.
3. Concede ao usuário as permissões necessárias para a aplicação e atualiza sua senha com a informada.
4. Executa o script **database/scripts/schema.sql** para garantir a existência da tabela **contatos**.
5. Disponibiliza a senha de **agenda_user** à aplicação pela variável de ambiente **DB_SENHA** e inicia o JavaFX pelo Maven.

Se alguma dependência estiver ausente, o script apresenta a lista e pergunta se o usuário deseja instalá-la. Somente os componentes ausentes são instalados. Se a resposta for negativa, nenhuma instalação é realizada e o script informa o que precisa ser instalado manualmente. A instalação automática utiliza o gerenciador de pacotes do sistema e pode solicitar autorização administrativa.

Se o serviço MySQL estiver parado, o script também pergunta se deseja iniciá-lo. Na configuração do banco, é possível autenticar como root pela senha do MySQL ou, em instalações que utilizam autenticação por socket, pela autenticação administrativa do próprio sistema.

### 3. Executar os testes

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
