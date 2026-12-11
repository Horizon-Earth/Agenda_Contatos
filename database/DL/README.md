<img src="https://raw.githubusercontent.com/Horizon-Earth/.github/main/profile/assets/icones/dados.svg" width="34" height="34" alt="">

# Modelo lógico (DL)

[Agenda de Contatos](../../README.md) · [Dados e persistência](../README.md)

Banco: `agenda_contatos`. Tabela: `contatos`.

| Coluna | Tipo | Regra |
| --- | --- | --- |
| `id` | INT | Chave primária autoincremental |
| `nome` | VARCHAR(100) | Obrigatório |
| `telefone` | VARCHAR(20) | Obrigatório |
| `email` | VARCHAR(100) | Opcional |

[Modelo em texto](Agenda_Contatos_DL.txt) · [SQL de referência](../scripts/schema.sql).
