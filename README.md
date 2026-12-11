# Insight Places — banco de dados MySQL de hospedagens

Banco de dados de uma plataforma fictícia de aluguel de hospedagens, com clientes, proprietários, hospedagens, reservas e avaliações. O repositório tem a estrutura do banco, os dados de exemplo e as consultas, stored procedures, funções, triggers e views que escrevi em cima dele.

> Projeto desenvolvido em maio de 2026, durante os cursos de SQL com MySQL da Alura. Os dados são fictícios.

## O que tem aqui

| Pasta | Conteúdo |
| --- | --- |
| `1 - estrutura_banco.sql` | criação das tabelas |
| `2 - arquivos para importar/` | dados de exemplo, na ordem de importação |
| `3 - Consultas/` | `SELECT`, `UPDATE` e `DELETE`, subqueries e joins |
| `4 - Stored Procedures/` | procedures de reservas e de métricas |
| `5 - Funções/` | funções nativas e funções criadas, com tabela auxiliar |
| `6 - Views/` | views com as métricas de ocupação |
| `Exercicios Resolvidos.sql` | resolução dos exercícios de `exercicios.md` |
| `Diagrama de Estrutura.mwb` | diagrama do banco, para abrir no MySQL Workbench |
| `Anotações.md` | minhas anotações sobre os conceitos |

## Destaques

- **Procedure de nova reserva** (`novaReserva`), que evoluiu em 14 versões, todas guardadas em `novaReserva versões/`. A versão final calcula a data final pela quantidade de diárias, gera o ID da reserva automaticamente, trata erros e aplica promoções com diárias gratuitas.
- **Inclusão de vários clientes numa mesma reserva**, percorrendo uma lista com cursor.
- **Taxa de ocupação por região**, com procedures de métricas e views para consultar o resultado.
- **Funções** para calcular desconto pela quantidade de diárias e listar hospedagens disponíveis.
- **Trigger** que mantém uma tabela de resumo de reservas atualizada.

## Como usar

Requisito: MySQL 8.

1. Rode `1 - estrutura_banco.sql` para criar o banco `insight_places`.
2. Importe os arquivos de `2 - arquivos para importar/` na ordem dos números.
3. Rode os scripts das outras pastas na ordem.

## O que pratiquei

- Modelagem relacional e relacionamentos entre tabelas.
- Joins, subqueries, agregações e filtros.
- Lógica dentro do banco: variáveis, condicionais, loops, cursores e tratamento de erros.
- Funções, triggers e views para deixar as consultas do dia a dia mais simples.
