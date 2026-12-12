<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Banco de dados

[Agenda de Contatos](../README.md)

Esta pasta reúne a modelagem e os arquivos necessários para a estrutura do banco de dados `agenda_contatos`.

## Modelagem do banco

A documentação está dividida em dois diagramas complementares:

### DER — Diagrama Entidade-Relacionamento

Representa a entidade `Contatos` e seus atributos, apresentando a estrutura conceitual dos dados.

![Diagrama Entidade-Relacionamento da Agenda de Contatos](DER/contatos-DER.png)

[Consultar documentação do DER](DER/README.md)

### DL — Diagrama Lógico

Representa a tabela relacional `contatos`, com suas colunas, tipos de dados e chave primária.

![Diagrama lógico da tabela contatos](DL/contatos-DL.png)

[Consultar documentação do DL](DL/README.md)

## Scripts SQL

A pasta `scripts/` contém os arquivos SQL utilizados na criação da estrutura do banco.

| Arquivo | Finalidade |
| :--- | :--- |
| [schema.sql](scripts/schema.sql) | Cria a tabela `contatos), caso ela ainda não exista. |

O script é executado automaticamente pelo [inicializador da aplicação](../iniciar.sh), após a preparação do banco e do usuário de acesso.

[Consultar instruções dos scripts](scripts/README.md)
