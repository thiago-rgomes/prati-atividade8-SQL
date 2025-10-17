-- Exercicio 04: Faça a mesma listagem das comandas da questão anterior (6), mas traga apenas as comandas que possuem mais do que um tipo de café na comanda;

SELECT 
    c.id_comanda,
    c.data,
    c.mesa,
    c.cliente,
    SUM(ic.quantidade * p.preco) AS total_comanda,
    COUNT(ic.id_produto) AS tipos_cafe
FROM comanda c
JOIN itens_comanda ic ON c.id_comanda = ic.id_comanda
JOIN cardapio p ON ic.id_produto = p.id_produto
GROUP BY c.id_comanda, c.data, c.mesa, c.cliente
HAVING COUNT(ic.id_produto) > 1
ORDER BY c.data;