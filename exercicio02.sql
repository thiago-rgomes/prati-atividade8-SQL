-- Exercicio 02: Apresente todas as comandas (código, data, mesa e nome do cliente) e os itens da comanda (código comanda, nome do café, descricão, quantidade, preço unitário e preço total do café) destas ordenados data e código da comanda e, também o nome do café;

SELECT 
    c.id_comanda,
    c.data,
    c.mesa,
    c.cliente,
    p.nome AS cafe,
    p.descricao,
    ic.quantidade,
    p.preco AS preco_unitario,
    (ic.quantidade * p.preco) AS preco_total
FROM comanda c
JOIN itens_comanda ic ON c.id_comanda = ic.id_comanda
JOIN cardapio p ON ic.id_produto = p.id_produto
ORDER BY c.data, c.id_comanda, p.nome;