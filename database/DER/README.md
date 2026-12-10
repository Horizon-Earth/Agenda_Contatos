# DER da Agenda de Contatos

O banco possui uma única entidade no [schema publicado](../scripts/schema.sql). Não há chave estrangeira nem relacionamento com os usuários do LoginSystem.

```mermaid
erDiagram
    CONTATOS {
        int id PK
        varchar nome
        varchar telefone
        varchar email
    }
```

[Arquivo editável no MySQL Workbench](Agenda_Contatos.mwb) · [Modelo lógico](../DL/README.md).
