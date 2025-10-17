-- Exercicio 05:  Qual o total de faturamento por data? ordene por data esta consulta.

SELECT 
    c.data,
    SUM(ic.quantidade * p.preco) AS faturamento_total
FROM comanda c
JOIN itens_comanda ic ON c.id_comanda = ic.id_comanda
JOIN cardapio p ON ic.id_produto = p.id_produto
GROUP BY c.data
ORDER BY c.data;