CREATE DATABASE db_farmacia_remedin;
USE db_farmacia_remedin;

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
('Medicamentos', 'Produtos para tratamento de saúde'),
('Cosméticos', 'Produtos para cuidados pessoais e beleza'),
('Higiene', 'Produtos para higiene pessoal'),
('Vitaminas', 'Suplementos e vitaminas'),
('Infantil', 'Produtos para cuidados infantis');

INSERT INTO tb_produtos (nome, descricao, valor, estoque, categoria_id) VALUES
('Paracetamol', 'Medicamento para dor e febre', 12.50, 100, 1),
('Ibuprofeno', 'Medicamento anti-inflamatório', 18.00, 80, 1),
('Shampoo', 'Shampoo para cabelos normais', 25.00, 50, 3),
('Condicionador', 'Condicionador hidratante', 28.00, 40, 3),
('Creme Facial', 'Creme hidratante para o rosto', 55.00, 30, 2),
('Vitamina C', 'Suplemento de vitamina C', 60.00, 20, 4),
('Pomada Infantil', 'Pomada para assaduras', 35.00, 25, 5),
('Perfume', 'Perfume suave para uso diário', 95.00, 15, 2);

SELECT * FROM tb_produtos WHERE valor > 50.00;

SELECT * FROM tb_produtos WHERE valor BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT p.id, p.nome AS produto, p.valor, p.estoque, c.nome AS categoria, c.descricao
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id;

SELECT p.id, p.nome AS produto, p.valor, p.estoque, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id
WHERE c.nome ='Cosméticos';

SELECT * FROM tb_produtos;



