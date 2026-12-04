# Aula 01 — SQL: agregação com GROUP BY e HAVING

## Problema
Quais lojas venderam mais de 10.000 no total, da maior para a menor?

## Dados
Tabela `vendas` com 4 colunas (`id`, `loja`, `data` e `valor`) e 4 linhas de exemplo.
O script que cria a tabela está em [`consulta_vendas.sql`](consulta_vendas.sql).

## Consulta
```sql
SELECT loja, SUM(valor) AS total
FROM vendas
GROUP BY loja
HAVING SUM(valor) > 10000
ORDER BY total DESC;
```

## Resultado
| loja | total |
|------|-------|
| A    | 13000 |
| C    | 12000 |

## O que aprendi
- WHERE: filtra linhas antes do GROUP BY.
- HAVING: filtra grupos depois do GROUP BY, isso quer dizer que para você fazer uma seleção do SUM é só depois do GROUP BY usando o HAVING.