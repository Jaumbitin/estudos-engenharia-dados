# Aula 01 — SQL: Agregação

Funções: `COUNT`, `SUM`, `AVG`, `MIN` e `MAX`.

```sql
SELECT status, COUNT(*) AS quantidade
FROM pedidos
GROUP BY status;
```

`WHERE` filtra antes do agrupamento. `HAVING` filtra depois.

## O que foi feito em `consulta_vendas.sql`

Foi criada uma consulta para resumir os pedidos por status. A função `COUNT(*)` conta quantos pedidos existem em cada status, e o `GROUP BY status` reúne os registros com o mesmo status para que a contagem seja apresentada separadamente.

Também foi demonstrada a diferença entre `WHERE`, usado para filtrar os pedidos antes da agregação, e `HAVING`, usado para filtrar os resultados depois do agrupamento.
