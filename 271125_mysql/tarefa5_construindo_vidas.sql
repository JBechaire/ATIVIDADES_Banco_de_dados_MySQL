
CREATE DATABASE db_construindo_vidas;
USE db_construindo_vidas;


CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);

CREATE TABLE tb_produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    descricao VARCHAR(150),
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);


INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
('Hidráulica', 'Produtos para encanamento e água'),
('Elétrica', 'Materiais elétricos e iluminação'),
('Ferramentas', 'Ferramentas manuais e elétricas'),
('Pintura', 'Tintas e acessórios para pintura'),
('Madeiras', 'Madeiras e derivados para construção');


INSERT INTO tb_produtos (nome_produto, descricao, preco, estoque, id_categoria) VALUES
('Cano PVC 3m', 'Cano para instalação hidráulica', 45.00, 100, 1),
('Registro de pressão', 'Registro para controle de água', 120.00, 50, 1),
('Fio elétrico 10m', 'Fio para instalações elétricas', 80.00, 200, 2),
('Interruptor simples', 'Interruptor para iluminação', 25.00, 300, 2),
('Martelo', 'Ferramenta para uso geral', 75.00, 150, 3),
('Furadeira elétrica', 'Furadeira para perfuração', 250.00, 30, 3),
('Tinta acrílica 18L', 'Tinta para paredes internas', 180.00, 40, 4),
('Madeira MDF 2m', 'Placa de MDF para móveis', 140.00, 60, 5);

SELECT * FROM tb_produtos WHERE preco > 100.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 70.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome_produto LIKE '%C%';

SELECT p.id_produto, p.nome_produto, p.preco, c.nome_categoria
FROM tb_produtos p
INNER JOIN tb_categorias c 
ON p.id_categoria = c.id_categoria;

SELECT p.id_produto, p.nome_produto, p.preco, c.nome_categoria
FROM tb_produtos p
INNER JOIN tb_categorias c 
ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = 'Hidráulica';





