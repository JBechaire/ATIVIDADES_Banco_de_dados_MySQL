
CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(100)
);


CREATE TABLE tb_cursos (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nome_curso VARCHAR(100) NOT NULL,
    descricao VARCHAR(150),
    preco DECIMAL(10,2) NOT NULL,
    carga_horaria INT NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
('Programação', 'Cursos voltados para desenvolvimento de software'),
('Design', 'Cursos de design gráfico e UX/UI'),
('Marketing', 'Cursos de marketing digital e estratégias'),
('Negócios', 'Cursos de gestão e empreendedorismo'),
('Idiomas', 'Cursos para aprendizado de línguas');

INSERT INTO tb_cursos (nome_curso, descricao, preco, carga_horaria, id_categoria) VALUES
('Java Completo', 'Curso avançado de Java', 950.00, 80, 1),
('Python para Iniciantes', 'Introdução à programação com Python', 450.00, 40, 1),
('UX Design', 'Curso de experiência do usuário', 700.00, 60, 2),
('Photoshop Avançado', 'Edição de imagens profissional', 550.00, 50, 2),
('Marketing Digital', 'Estratégias para redes sociais', 650.00, 45, 3),
('Gestão Empresarial', 'Administração e liderança', 1200.00, 100, 4),
('Inglês Intermediário', 'Curso para aprimorar inglês', 800.00, 70, 5),
('Espanhol Básico', 'Curso introdutório de espanhol', 400.00, 35, 5);


SELECT * FROM tb_cursos WHERE preco > 500.00;

SELECT * FROM tb_cursos WHERE preco BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos WHERE nome_curso LIKE '%J%';


SELECT c.id_curso, c.nome_curso, c.preco, cat.nome_categoria
FROM tb_cursos c
INNER JOIN tb_categorias cat 
ON c.id_categoria = cat.id_categoria;


SELECT c.id_curso, c.nome_curso, c.preco, cat.nome_categoria
FROM tb_cursos c
INNER JOIN tb_categorias cat 
ON c.id_categoria = cat.id_categoria
WHERE cat.nome_categoria = 'Programação';




