-- Exercicio 03: Liste todas as comandas (código, data, mesa e nome do cliente) mais uma coluna com o valor total da comanda. Ordene por data esta listagem;

SELECT 
    c.id_comanda,
    c.data,
    c.mesa,
    c.cliente,
    SUM(ic.quantidade * p.preco) AS total_comanda
FROM comanda c
JOIN itens_comanda ic ON c.id_comanda = ic.id_comanda
JOIN cardapio p ON ic.id_produto = p.id_produto
GROUP BY c.id_comanda, c.data, c.mesa, c.cliente
ORDER BY c.data;