-- 1️⃣ CRIAÇÃO DAS TABELAS
-- ========================================================

------------------------------------------------------------
-- Tabela: cardapio
-- Armazena os cafés disponíveis com nome, descrição e preço
------------------------------------------------------------
CREATE TABLE cardapio (
    id_produto SERIAL PRIMARY KEY,
    nome VARCHAR(100) UNIQUE NOT NULL,
    descricao TEXT NOT NULL,
    preco NUMERIC(10,2) NOT NULL
);

------------------------------------------------------------
-- Tabela: comanda
-- Representa cada comanda aberta para um cliente
------------------------------------------------------------
CREATE TABLE comanda (
    id_comanda SERIAL PRIMARY KEY,
    data DATE NOT NULL,
    mesa INTEGER NOT NULL,
    cliente VARCHAR(100) NOT NULL
);

------------------------------------------------------------
-- Tabela: itens_comanda
-- Relaciona as comandas com os cafés vendidos
-- Regra: Não é possível repetir o mesmo produto na mesma comanda
------------------------------------------------------------
CREATE TABLE itens_comanda (
    id_item SERIAL PRIMARY KEY,
    id_comanda INTEGER NOT NULL REFERENCES comanda(id_comanda),
    id_produto INTEGER NOT NULL REFERENCES cardapio(id_produto),
    quantidade INTEGER NOT NULL CHECK (quantidade > 0),
    CONSTRAINT unq_comanda_produto UNIQUE (id_comanda, id_produto)
);

-- ========================================================
-- 2️⃣ INSERÇÃO DE DADOS
-- ========================================================

-- Cardápio de cafés
INSERT INTO cardapio (nome, descricao, preco) VALUES
('Espresso', 'Café espresso puro e intenso', 6.00),
('Cappuccino', 'Espresso com leite vaporizado e espuma', 8.00),
('Latte', 'Espresso suave com leite vaporizado', 7.50),
('Mocha', 'Café espresso com chocolate e chantilly', 9.00),
('Macchiato', 'Espresso com pequena quantidade de leite', 6.50);

-- Comandas
INSERT INTO comanda (data, mesa, cliente) VALUES
('2025-10-10', 1, 'Ana Souza'),
('2025-10-10', 2, 'Carlos Lima'),
('2025-10-11', 3, 'Mariana Alves'),
('2025-10-12', 4, 'João Pedro');

-- Itens das comandas
INSERT INTO itens_comanda (id_comanda, id_produto, quantidade) VALUES
-- Comanda 1 (Ana Souza)
(1, 1, 2),  -- 2 Espresso
(1, 2, 1),  -- 1 Cappuccino

-- Comanda 2 (Carlos Lima)
(2, 3, 1),  -- 1 Latte

-- Comanda 3 (Mariana Alves)
(3, 4, 2),  -- 2 Mocha
(3, 5, 1),  -- 1 Macchiato

-- Comanda 4 (João Pedro)
(4, 1, 1);  -- 1 Espresso