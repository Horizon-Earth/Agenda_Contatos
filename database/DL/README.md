# Modelo lógico da Agenda de Contatos

Banco: `agenda_contatos`. Tabela: `contatos`.

| Coluna | Tipo | Regra |
| --- | --- | --- |
| `id` | INT | Chave primária autoincremental |
| `nome` | VARCHAR(100) | Obrigatório |
| `telefone` | VARCHAR(20) | Obrigatório |
| `email` | VARCHAR(100) | Opcional |

[Modelo em texto](Agenda_Contatos_DL.txt) · [SQL de referência](../scripts/schema.sql).
