<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/contatos.svg" width="48" height="48" alt="">

# Agenda de Contatos

**Organize seus contatos sem depender de uma planilha.** Aplicativo desktop em JavaFX e MySQL · versão **4.1.2**.

[Como executar](#como-executar) · [Banco de dados](database/README.md) · [Documentação](docs/README.md) · [Horizon Earth](https://github.com/Horizon-Earth)

## O que dá pra fazer

Cadastre nome, telefone e e-mail, encontre contatos pelo nome, edite os dados e remova registros. O e-mail é opcional; as alterações ficam no MySQL.

![Mockup da agenda: formulário de contato, busca e tabela](docs/ui-ux/mockups/agenda.svg)

## Como executar

1. Instale **JDK 17**, **Maven** e **MySQL Server**.
2. Clone o repositório e, na raiz do projeto, crie o banco:

```bash
git clone https://github.com/Horizon-Earth/Agenda_Contatos.git
cd Agenda_Contatos
mysql -u root -p < database/scripts/schema.sql
```

3. Em Bash, configure `DB_SENHA` sem deixar a senha visível e rode a aplicação. O código usa `root` em `localhost:3306`:

```bash
read -rsp 'Senha do MySQL: ' DB_SENHA; echo
export DB_SENHA
mvn clean javafx:run
```

Nunca publique a senha no GitHub. Para rodar os testes, use `mvn test`.

## Onde encontrar cada coisa

- [Código e testes](src/README.md): interface, regras e acesso ao banco.
- [DER, DL e scripts](database/README.md): o que é guardado e como criar a tabela.
- [Interface e estilos](resources/README.md): componentes, imagens e arquivos JavaFX.
- [Apresentação e demonstração](docs/presentations/README.md) e [equipe](docs/equipe.md).

A Agenda roda de forma independente. O menu do [LoginSystem](https://github.com/Horizon-Earth/LoginSystem) ainda não abre este módulo na versão publicada.

[Licença MIT](LICENSE).
