<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Diagrama entidade-relacionamento (DER)

[Agenda de Contatos](../../README.md) · [Dados e persistência](../README.md)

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

[Arquivo editável no MySQL Workbench](Agenda_Contatos.mwb) · [Modelo lógico (PNG)](../DL/Agenda_Contatos_DL.png).
