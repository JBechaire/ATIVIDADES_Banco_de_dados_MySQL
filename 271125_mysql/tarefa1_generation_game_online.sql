CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100) NOT NULL
);

CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    nivel INT NOT NULL,
    classe_id BIGINT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome, descricao) VALUES
('Guerreiro', 'Especialista em combate corpo a corpo'),
('Arqueiro', 'Mestre em ataques à distância'),
('Mago', 'Usuário de magias poderosas'),
('Assassino', 'Especialista em ataques furtivos'),
('Tanque', 'Alta defesa e resistência');


INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, classe_id) VALUES
('Arthur', 2500, 1500, 20, 1),
('Luna', 1800, 1200, 18, 2),
('Cassandra', 2200, 1000, 22, 3),
('Drake', 3000, 800, 25, 4),
('Brutus', 1500, 2000, 15, 5),
('Celeste', 2100, 1300, 19, 3),
('Carlos', 1700, 1100, 16, 2),
('Garen', 2800, 1700, 23, 1);

SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE '%C%';

-- INNER JOIN (todas as informações)
SELECT p.id, p.nome AS personagem, p.poder_ataque, p.poder_defesa, p.nivel, c.nome AS classe, c.descricao
FROM tb_personagens p
INNER JOIN tb_classes c ON p.classe_id = c.id;

--  INNER JOIN filtrando por classe específica 
SELECT p.id, p.nome AS personagem, p.poder_ataque, p.poder_defesa, p.nivel, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c ON p.classe_id = c.id
