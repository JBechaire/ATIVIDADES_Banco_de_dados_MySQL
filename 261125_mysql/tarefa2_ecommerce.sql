
CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    categoria VARCHAR(50) 
    );
    
    
INSERT INTO produtos (nome, descricao, preco, estoque, categoria) VALUES
('Notebook Dell', 'Notebook Core i5 8GB RAM', 3500.00, 10, 'Informática'),
('Smartphone Samsung', 'Galaxy S21 128GB', 2800.00, 15, 'Celulares'),
('Mouse Gamer', 'Mouse com iluminação ', 150.00, 50, 'Acessórios'),
('Teclado Mecânico', 'Teclado branco', 450.00, 30, 'Acessórios'),
('Monitor LG', 'Monitor 24 polegadas', 900.00, 20, 'Informática'),
('Cadeira Gamer', 'Cadeira ergonômica ', 1200.00, 8, 'Móveis'),
('Fone Bluetooth', 'Fone sem fio ', 300.00, 40, 'Acessórios');

SELECT * FROM produtos WHERE preco > 500;

SELECT * FROM produtos WHERE preco < 500;

SELECT * FROM produtos WHERE nome = 'Mouse Gamer';

UPDATE produtos 
SET descricao = 'Mouse com iluminação Led'
WHERE id = '3';

SELECT * FROM produtos







