CREATE DATABASE db_cidade_das_carnes;
USE db_cidade_das_carnes;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100) NOT NULL
    );
    
CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Carnes Bovinas', 'Cortes de carne bovina'),
('Carnes Suínas', 'Cortes de carne suína'),
('Aves', 'Produtos derivados de aves'),
('Frutas', 'Frutas frescas e selecionadas'),
('Verduras', 'Verduras e hortaliças frescas');

INSERT INTO tb_produtos (nome, descricao, valor, estoque, categoria_id) VALUES
('Picanha', 'Corte nobre de carne bovina', 120.00, 20, 1),
('Alcatra', 'Carne bovina para churrasco', 80.00, 30, 1),
('Costela Suína', 'Costela temperada', 55.00, 25, 2),
('Lombo Suíno', 'Corte magro de carne suína', 65.00, 15, 2),
('Frango Inteiro', 'Frango congelado', 35.00, 50, 3),
('Peito de Frango', 'Peito sem osso', 25.00, 40, 3),
('Maçã', 'Fruta fresca e selecionada', 8.00, 100, 4),
('Couve', 'Verdura fresca', 5.50, 80, 5);

SELECT * FROM tb_produtos WHERE valor > 50.00;

SELECT * FROM tb_produtos WHERE valor BETWEEN 50.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT p.id, p.nome 
AS produto, p.valor, p.estoque, c.nome 
AS categoria, c.descricao
FROM tb_produtos p
INNER JOIN tb_categorias c 
ON p.categoria_id = c.id;

SELECT p.id, p.nome 
AS produto, p.valor, p.estoque, c.nome 
AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c 
ON p.categoria_id = c.id
WHERE c.nome = 'Aves';




