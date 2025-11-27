CREATE DATABASE db_pizzaria_generation;
USE db_pizzaria_generation;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100) NOT NULL
   );
   

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    ingredientes VARCHAR(255) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,           
    categoria_id BIGINT NOT NULL,           
    CONSTRAINT fk_pizzas_categorias
        FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    INDEX idx_pizzas_nome (nome),
    INDEX idx_pizzas_valor (valor),
    INDEX idx_pizzas_categoria (categoria_id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Tradicional', 'Pizzas salgadas clássicas'),
('Especial',    'Pizzas com ingredientes premium'),
('Doce',        'Pizzas doces para sobremesa'),
('Vegana',      'Pizzas sem ingredientes de origem animal'),
('Light',       'Pizzas com baixas calorias');

INSERT INTO tb_pizzas (nome, ingredientes, valor, tamanho, categoria_id) VALUES
('Mussarela', 'Queijo mussarela, molho de tomate',   40.00, 'Média', 1),
('Calabresa', 'Calabresa, cebola, molho de tomate',  45.00, 'Grande', 1),
('Marguerita','Queijo, tomate, manjericão',          50.00, 'Grande', 2),
('Frango com Catupiry','Frango desfiado, catupiry',  55.00, 'Grande', 2),
('Chocolate','Chocolate ao leite, granulado',        60.00, 'Média', 3),
('Banana com Canela','Banana, canela, açúcar',       58.00, 'Média', 3),
('Vegana Mix','Queijo vegano, legumes selecionados', 52.00, 'Grande', 4),
('Light Mussarela','Queijo light, molho de tomate',  48.00, 'Média', 5);

SELECT * FROM tb_pizzas WHERE valor > 45.00;

SELECT * FROM tb_pizzas WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE nome LIKE '%M%';

SELECT 
    p.id,
    p.nome AS pizza,
    p.valor,
    p.tamanho,
    p.ingredientes,
    c.nome AS categoria,
    c.descricao AS categoria_descricao
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.categoria_id = c.id;

SELECT 
    p.id,
    p.nome AS pizza,
    p.valor,
    p.tamanho,
    c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c ON p.categoria_id = c.id
WHERE c.nome = 'Doce';

SELECT * FROM tb_pizzas;








   
