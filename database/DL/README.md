<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Modelo lógico (DL)

[Agenda de Contatos](../../README.md) · [Dados e persistência](../README.md)

Banco: `agenda_contatos`. Tabela: `contatos`.

## Diagrama

![Diagrama lógico da tabela contatos](Agenda_Contatos_DL.svg)

## Estrutura da tabela

| Coluna | Tipo | Regra |
| --- | --- | --- |
| `id` | INT | Chave primária e autoincremental |
| `nome` | VARCHAR(100) | Obrigatório |
| `telefone` | VARCHAR(20) | Obrigatório |
| `email` | VARCHAR(100) | Opcional |

[SQL de referência](../scripts/schema.sql).

A tabela `contatos` não possui chaves estrangeiras nem relacionamentos com outras tabelas.
