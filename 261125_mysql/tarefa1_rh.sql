CREATE DATABASE rh_empresa;
USE rh_empresa;

CREATE TABLE colaboradores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50),
    salario DECIMAL(10,2),
    data_admissao DATE NOT NULL
);

DESCRIBE colaboradores;

INSERT INTO colaboradores (nome, cargo, salario, data_admissao) VALUES
('Ana Souza', 'Analista de RH', 2500.00, '2023-01-15'),
('Carlos Lima', 'Desenvolvedor', 3200.00, '2022-09-10'),
('Fernanda Alves', 'Assistente Administrativo', 1800.00, '2024-03-20'),
('João Pereira', 'Gerente de Projetos', 5000.00, '2021-07-01'),
('Mariana Costa', 'Estagiária', 1200.00, '2025-02-05');

SELECT * FROM colaboradores WHERE salario > 2000;

SELECT * FROM colaboradores WHERE salario < 2000;

UPDATE colaboradores SET salario = 2100 WHERE id = 3;

SELECT * FROM colaboradores WHERE nome LIKE '%F%';

SELECT * FROM colaboradores;	





