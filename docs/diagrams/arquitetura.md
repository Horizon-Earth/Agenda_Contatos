# Arquitetura da Agenda

1. `App` carrega a tela JavaFX definida em `primary.fxml`.
2. `PrimaryController` lê os campos da tela, encaminha as ações para `Agenda` e atualiza a tabela.
3. `Agenda` organiza as operações de cadastro, edição, busca e remoção de objetos `Contato`.
4. `ContatoDAO` executa as consultas e atualizações usando JDBC. `Conexao` abre a conexão com o MySQL.

O Maven inclui os recursos da tela no classpath. Veja [o código da Agenda](../../src/main/java/com/mycompany/agendacontatos/README.md) e a [modelagem do banco](../../database/README.md).
