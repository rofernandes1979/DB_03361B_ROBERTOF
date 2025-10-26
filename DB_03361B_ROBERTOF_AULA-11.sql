USE DB_03361B_ROBERTOF;

-- Exemplo da Aula 11 - Prof Uriel
-- CREATE DATABASE DB_03361B_PROFURIEL_DEVMEDIA;
-- USE DB_03361B_PROFURIEL_DEVMEDIA;

CREATE TABLE Aula11_Aluno (
	id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    sombrenome VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE, -- Não pode ter mais de um aluno com o mesmo e-mail
    data_nasc DATE,
    ativo BOOLEAN DEFAULT TRUE
);

ALTER TABLE Aula11_Aluno
CHANGE sombrenome sobrenome VARCHAR(100) NOT NULL;

CREATE TABLE Aula11_Curso (
	id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(200) NOT NULL,
    descricao TEXT, -- TEXT = Tipo Textual como o VARCHAR, porém sem limitação
    carga_horaria INT, -- É MEDIDA EM HORAS DE AULA,
    preco DECIMAL(10, 2) -- 1000.20 == 1000,20 (Em código, usa-se "." para separar decimais)
);

SHOW TABLES;

-- Em alguns Bancos, o DESCRIBE vira DESC
DESC Aula11_Aluno;
DESC Aula11_Curso;

INSERT INTO Aula11_Aluno (nome, sobrenome, email, data_nasc) -- Colocar column "ativo" é opcional
VALUES
	("Zé", "das Couves", "ze@email.com", "2025-10-13"),
    ("Maria", "dos Pães", "maria@email.com", "2025-10-15"),
    ("João", "do Pé de Feijão", "joao@email.com", "2025-10-16"),
    ("Horácio", "Amigo", "horacio@email.com", "2025-10-17");

INSERT INTO Aula11_Aluno (nome, sobrenome, email, data_nasc, ativo)
VALUES ("Zé", "das Neves", "ze_n@email.com", "2025-10-14", FALSE); -- dá erro pois o email está repetido

INSERT INTO Aula11_Curso (titulo, descricao, carga_horaria, preco)
VALUES
	('Introdução ao SQL', 'Curso Básico de SQL', 40, 299.90),
    ('Desenvolvimento Web em Python', 'Usando o Flask para criar Backend', 80, 599.90),
    ('Banco de Dados Avançado', 'Curso avançado de SQL e Banco de Dados', 60, 450.00);
    
    
SELECT * FROM Aula11_Aluno;
SELECT * FROM Aula11_Curso;

UPDATE Aula11_Aluno
SET sobrenome = 'das Neves'
WHERE id = 4;

UPDATE Aula11_Aluno
SET 
	nome = 'José',
    email = 'ze_neves@email.com'
WHERE id = 6;

START TRANSACTION; -- No MySQL, pode começar usando apenas "BEGIN;"

UPDATE Aula11_Curso
SET descricao = "Curso de desenvolvimento Web usando Python e Django"
WHERE id = 2;

SELECT * FROM Aula11_Curso;

-- ROLLBACK;
COMMIT;

DELETE FROM Aula11_Aluno
WHERE id = 6;

SELECT * FROM Aula11_Aluno;

-- BEGIN;

-- TRUNCATE TABLE Aula11_Aluno;

-- ROLLBACK;