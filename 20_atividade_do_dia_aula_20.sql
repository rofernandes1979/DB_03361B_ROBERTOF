USE DB_03361B_ROBERTOF;

-- Criação das tabelas
CREATE TABLE A20_Curso (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    total_creditos INT NOT NULL,
    carga_horaria INT NOT NULL
);

CREATE TABLE A20_Professor (
    matricula INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE A20_Disciplina (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_professor INT NOT NULL,
    id_curso INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    carga_horaria INT NOT NULL,
    creditos INT NOT NULL,
    FOREIGN KEY (id_professor) REFERENCES A20_Professor(matricula),
    FOREIGN KEY (id_curso) REFERENCES A20_Curso(id)
);

CREATE TABLE A20_Aluno (
    matricula INT PRIMARY KEY AUTO_INCREMENT,
    id_curso INT NOT NULL,
    nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    FOREIGN KEY (id_curso) REFERENCES A20_Curso(id)
);

-- População das tabelas
INSERT INTO A20_Curso (nome, total_creditos, carga_horaria) VALUES 
('Computação', 160, 3000),
('Engenharia', 200, 3200),
('Matemática', 140, 2800),
('Administração', 180, 3100),
('Biologia', 130, 2400);

INSERT INTO A20_Professor (nome, sobrenome, email) VALUES
('Carlos', 'Silva', 'carlos.silva@escola.edu'),
('Maria', 'Oliveira', 'maria.oliveira@escola.edu'),
('Ricardo', 'Pereira', 'ricardo.pereira@escola.edu'),
('Ana', 'Santos', 'ana.santos@escola.edu'),
('Fernanda', 'Costa', 'fernanda.costa@escola.edu');

-- Supondo que os ids de curso e professor começam em 1
INSERT INTO A20_Disciplina (id_professor, id_curso, nome, carga_horaria, creditos) VALUES
(1, 1, 'Aplicação de Banco de Dados', 60, 4),
(2, 1, 'Análise de Dados', 64, 4),
(3, 2, 'Física', 40, 2),
(4, 3, 'Álgebra', 36, 2),
(5, 4, 'Administração Financeira', 52, 3);

INSERT INTO A20_Aluno (id_curso, nome, sobrenome, email) VALUES
(1, 'João', 'Moreira', 'joao.moreira@aluno.edu'),
(2, 'Luana', 'Ferraz', 'luana.ferraz@aluno.edu'),
(3, 'Pedro', 'Alves', 'pedro.alves@aluno.edu'),
(1, 'Beatriz', 'Souza', 'beatriz.souza@aluno.edu'),
(4, 'Diego', 'Lima', 'diego.lima@aluno.edu');

-- Há uma relação N:N entre ALUNO e DISCIPLINA
-- Criação da tabela intermediária
CREATE TABLE A20_Aluno_Disciplina (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_aluno INT NOT NULL,
    id_disciplina INT NOT NULL,
    FOREIGN KEY (id_aluno) REFERENCES A20_Aluno(matricula),
    FOREIGN KEY (id_disciplina) REFERENCES A20_Disciplina(id),
    UNIQUE (id_aluno, id_disciplina)
);

-- Matrícula de alunos em disciplinas (incluindo João em duas disciplinas obrigatórias)
INSERT INTO A20_Aluno_Disciplina (id_aluno, id_disciplina) VALUES
(1, 1), -- João em Aplicação de Banco de Dados
(1, 2), -- João em Análise de Dados
(2, 3),
(3, 4),
(4, 1),
(5, 5),
(2, 2),
(3, 1);

-- 1. Query básica para cada tabela – Selecionar todas as colunas
-- A20_Curso
SELECT * FROM A20_Curso;

-- A20_Professor
SELECT * FROM A20_Professor;

-- A20_Disciplina
SELECT * FROM A20_Disciplina;

-- A20_Aluno
SELECT * FROM A20_Aluno;

-- A20_Aluno_Disciplina
SELECT * FROM A20_Aluno_Disciplina;


-- 2. Listar todas as disciplinas do curso de "Computação" usando apenas o ID (sem JOIN)
-- Supondo que o ID do curso de Computação seja 1; caso não, ajuste conforme o valor correto.
SELECT * FROM A20_Disciplina WHERE id_curso = 1;



-- 3. Listar as disciplinas em que cada aluno está matriculado (mostrando matrícula e nome do aluno, nome do curso, nome da disciplina, créditos e carga horária)
SELECT 
    al.matricula AS matricula_aluno,
    al.nome AS nome_aluno,
    c.nome AS nome_curso,
    d.nome AS nome_disciplina,
    d.creditos,
    d.carga_horaria
FROM
    A20_Aluno al
    INNER JOIN A20_Curso c ON al.id_curso = c.id
    INNER JOIN A20_Aluno_Disciplina ad ON al.matricula = ad.id_aluno
    INNER JOIN A20_Disciplina d ON ad.id_disciplina = d.id
ORDER BY 
    al.matricula, d.nome;

