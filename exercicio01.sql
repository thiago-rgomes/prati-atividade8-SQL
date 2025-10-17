-- Exercicio 01: Faça uma listagem do cardápio ordenada por nome;

SELECT 
    id_produto, nome, descricao, preco
FROM cardapio
ORDER BY nome;