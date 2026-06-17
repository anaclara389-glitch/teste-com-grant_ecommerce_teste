-- Active: 1781724422282@@mysql-1c959a5e-estudante-af5b.h.aivencloud.com@18971@ecommerce_teste
CREATE DATABASE IF NOT EXISTS ecommerce_teste;

USE ecommerce_teste;

-- ========================================================
-- 2. CRIAÇÃO DAS 5 TABELAS
-- ========================================================

-- Tabela 1: Clientes
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    data_cadastro DATE NOT NULL
);

-- Tabela 2: Categorias de Produtos
CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL
);

-- Tabela 3: Produtos (Ligada a Categorias)
CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT,
    nome_produto VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT DEFAULT 0,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

-- Tabela 4: Pedidos (Ligada a Clientes)
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    status_pedido VARCHAR(20) DEFAULT 'Pendente',
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- Tabela 5: Itens do Pedido (Tabela intermediária que liga Pedidos a Produtos)
CREATE TABLE itens_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_produto INT,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

-- ========================================================
-- 3. INSERÇÃO DOS DADOS (INSERTS)
-- ========================================================

-- Inserts na Tabela 1 (Clientes)
INSERT INTO clientes (nome, email, data_cadastro) VALUES 
('Carlos Eduardo', 'carlos@email.com', '2026-01-15'),
('Mariana Souza', 'mariana@email.com', '2026-02-20'),
('Ana Beatriz', 'ana.b@email.com', '2026-03-05');

-- Inserts na Tabela 2 (Categorias)
INSERT INTO categorias (nome_categoria) VALUES 
('Eletrônicos'),
('Livros'),
('Vestuário');

-- Inserts na Tabela 3 (Produtos)
INSERT INTO produtos (id_categoria, nome_produto, preco, estoque) VALUES 
(1, 'Smartphone X', 2500.00, 15),
(1, 'Fone de Ouvido Bluetooth', 199.90, 40),
(2, 'Livro de Banco de Dados SQL', 89.90, 20),
(3, 'Camiseta Algodão Preta', 59.90, 50);

-- Inserts na Tabela 4 (Pedidos)
INSERT INTO pedidos (id_cliente, status_pedido) VALUES 
(1, 'Concluído'),
(2, 'Processando'),
(1, 'Pendente');

-- Inserts na Tabela 5 (Itens do Pedido)
INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES 
(1, 1, 1, 2500.00), -- Pedido 1: 1 Smartphone
(1, 2, 2, 199.90),  -- Pedido 1: 2 Fones de ouvido
(2, 3, 1, 89.90),   -- Pedido 2: 1 Livro
(3, 4, 3, 59.90);   -- Pedido 3: 3 Camisetas