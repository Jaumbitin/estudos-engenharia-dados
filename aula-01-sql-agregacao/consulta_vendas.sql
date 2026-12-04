-- Aula 01 - SQL - Agregação
-- Consulta de vendas por loja com agregação e filtragem
-- Cria uma tabela de exemplo chamada "vendas" e insere alguns registros de vendas. Em seguida, realiza uma consulta para agrupar as vendas por loja, calcular o total de vendas por loja, filtrar apenas as lojas com vendas totais superiores a 10.000 e ordenar os resultados pelo total de vendas em ordem decrescente.

CREATE TABLE vendas (id INTEGER, loja TEXT, data TEXT, valor INTEGER);
INSERT INTO vendas VALUES
  (1, 'A', '2026-11-01', 6000),
  (2, 'B', '2026-11-01', 3000),
  (3, 'A', '2026-11-02', 7000),
  (4, 'C', '2026-11-02', 12000);

-- Usei o having para filtrar os resultados após a agregação,
-- garantindo que apenas as lojas com vendas totais superiores a 10.000 sejam exibidas
-- A cláusula ORDER BY é usada para ordenar os resultados pelo total de vendas em ordem decrescente, 
-- facilitando a visualização das lojas com maior desempenho.
-- Quais lojas venderam mais de 10.000 no total, da maior para a menor? 
SELECT loja, SUM(valor) AS total
FROM vendas
GROUP BY loja
HAVING SUM(valor) > 10000
ORDER BY total DESC;