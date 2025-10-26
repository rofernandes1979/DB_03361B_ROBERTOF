-- CREATE DATABASE DB_03361B_ROBERTOF;

GO 

USE DB_03361B_ROBERTOF; 

GO 

 

-- Criação das tabelas 

CREATE TABLE A20_Curso ( 

    id INT IDENTITY(1,1) PRIMARY KEY, 

    nome NVARCHAR(100) NOT NULL, 

    total_creditos INT NOT NULL, 

    carga_horaria INT NOT NULL 

); 

 

CREATE TABLE A20_Professor ( 

    matricula INT IDENTITY(1,1) PRIMARY KEY, 

    nome NVARCHAR(50) NOT NULL, 

    sobrenome NVARCHAR(50) NOT NULL, 

    email NVARCHAR(100) UNIQUE NOT NULL 

); 

 

CREATE TABLE A20_Disciplina ( 

    id INT IDENTITY(1,1) PRIMARY KEY, 

    id_professor INT NOT NULL, 

    id_curso INT NOT NULL, 

    nome NVARCHAR(100) NOT NULL, 

    carga_horaria INT NOT NULL, 

    creditos INT NOT NULL, 

    FOREIGN KEY (id_professor) REFERENCES A20_Professor(matricula), 

    FOREIGN KEY (id_curso) REFERENCES A20_Curso(id) 

); 

 

CREATE TABLE A20_Aluno ( 

    matricula INT IDENTITY(1,1) PRIMARY KEY, 

    id_curso INT NOT NULL, 

    nome NVARCHAR(50) NOT NULL, 

    sobrenome NVARCHAR(50) NOT NULL, 

    email NVARCHAR(100) UNIQUE NOT NULL, 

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

 

-- NOTA: Com base na relação N:N (muitos para muitos) entre ALUNO e DISCIPLINA, é necessário criar uma tabela intermediária, normalmente chamada de tabela de matrícula (por exemplo, A20_Aluno_Disciplina), tanto para MySQL quanto para SQL Server. Essa tabela vai armazenar as associações entre alunos e disciplinas, e permitirá, por exemplo, matricular o aluno João nas disciplinas "Aplicação de Banco de Dados" e "Análise de Dados". 

 

-- Criação da tabela intermediária 

CREATE TABLE A20_Aluno_Disciplina ( 

    id INT IDENTITY(1,1) PRIMARY KEY, 

    id_aluno INT NOT NULL, 

    id_disciplina INT NOT NULL, 

    FOREIGN KEY (id_aluno) REFERENCES A20_Aluno(matricula), 

    FOREIGN KEY (id_disciplina) REFERENCES A20_Disciplina(id), 

    CONSTRAINT UQ_AlunoDisciplina UNIQUE (id_aluno, id_disciplina) 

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
SELECT * FROM A20_Aluno;
SELECT * FROM A20_Aluno_Disciplina;
SELECT * FROM A20_Curso;
SELECT * FROM A20_Disciplina;
SELECT * FROM A20_Professor;

-- 2. Listar todas as disciplinas do curso de "Computação" usando apenas o ID (sem JOIN) ID do curso de Computação = 1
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