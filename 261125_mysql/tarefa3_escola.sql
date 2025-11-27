
CREATE DATABASE escola;
USE escola;


CREATE TABLE estudantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT NOT NULL,
    turma VARCHAR(20) NOT NULL,
    nota DECIMAL(4,2) NOT NULL,
    data_matricula DATE NOT NULL
);


INSERT INTO estudantes (nome, idade, turma, nota, data_matricula) VALUES
('Ana Silva', 15, '9A', 8.5, '2024-02-10'),
('Bruno Souza', 16, '9B', 6.8, '2024-02-12'),
('Carla Mendes', 14, '8A', 7.2, '2024-02-15'),
('Diego Santos', 15, '9A', 9.0, '2024-02-18'),
('Eduarda Lima', 14, '8B', 5.5, '2024-02-20'),
('Felipe Costa', 16, '9B', 7.8, '2024-02-22'),
('Gabriela Rocha', 15, '9A', 6.0, '2024-02-25'),
('Henrique Alves', 14, '8A', 8.0, '2024-02-28');

SELECT * FROM estudantes WHERE nota > 7.0;

SELECT * FROM estudantes WHERE nota < 7.0;

UPDATE estudantes
SET nota = 7.5
WHERE id = '7';

SELECT * FROM estudantes;



