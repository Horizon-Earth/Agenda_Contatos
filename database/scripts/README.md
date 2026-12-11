<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Arquivos e scripts de dados

[Agenda de Contatos](../../README.md) · [Dados e persistência](../README.md)

Scripts SQL utilizados na preparação e na estrutura do banco de dados.

## Arquivos e finalidade

| Arquivo | Finalidade |
| :--- | :--- |
| [schema.sql](schema.sql) | Cria a tabela `contatos` no banco `agenda_contatos`, caso ela ainda não exista. |

## Execução

O script `schema.sql` é executado automaticamente pelo [inicializador](../../iniciar.sh), depois que ele configura o banco de dados e o usuário `agenda_user`.

Para executá-lo manualmente, conecte-se ao MySQL com um usuário que tenha permissão para criar tabelas no banco `agenda_contatos` e execute:

~~~bash
mysql -u agenda_user -p agenda_contatos < database/scripts/schema.sql
~~~

O banco `agenda_contatos` precisa existir antes da execução. A criação do banco e a configuração do usuário são responsabilidades do `iniciar.sh`, não do `schema.sql`.
