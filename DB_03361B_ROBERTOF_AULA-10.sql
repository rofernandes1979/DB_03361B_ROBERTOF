-- DECLARAR QUAL BANCO ESTOU USANDO
USE DB_03361B_ROBERTOF;


-- AULA 10 (lógica da tabela adicional consultado pelo Gemini)
-- ENUNCIADO "PRATICA 3" AGENDA DE CELULAR (dadas as tabelas de contatos, telefones e
-- grupos de contatos - quais comandos para criar, inserir e visualizar os registros dessas tabelas

CREATE TABLE A10_Contatos (
		id INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(100) NOT NULL,
        email VARCHAR (100),
        data_nascimento DATE
);
INSERT INTO A10_Contatos (nome, email, data_nascimento) VALUES
	("Rob Oliv", "ro@mail.com", "1999-01-31"),
    ("Beto Fernan", "bf@aaa.br", "2000-12-31");
SELECT * FROM A10_Contatos;


CREATE TABLE A10_Grupos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_grupo VARCHAR(50) NOT NULL
);
INSERT INTO A10_Grupos (nome_grupo) VALUES
	("Familia"),
    ("Trabalho"),
    ("Amigos");
SELECT * FROM A10_Grupos;


CREATE TABLE A10_Telefones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_contato INT NOT NULL, 
    numero VARCHAR(20) NOT NULL, -- ddd VARCHAR(3) NOT NULL, (caso queira separar)
    tipo VARCHAR(20), -- Ex: Celular, Residencial, Trabalho
    FOREIGN KEY (id_contato) REFERENCES A10_Contatos(id) ON DELETE CASCADE
);
-- ON DELETE CASCADE garante que, se um contato for excluído, todos os seus números de telefone
-- associados também serão
INSERT INTO A10_Telefones (id_contato, numero, tipo) VALUES
(1, '1198765-4321', 'Celular'),
(1, '113210-9876', 'Trabalho'),
(2, '2191234-5678', 'Celular');
SELECT * FROM A10_Telefones;

-- Criar Tabela de relacionamento entre contatos e grupos
CREATE TABLE A10_Contato_Grupo (
    id_contato INT NOT NULL,
    id_grupo INT NOT NULL,
    PRIMARY KEY (id_contato, id_grupo),
    FOREIGN KEY (id_contato) REFERENCES A10_Contatos(id) ON DELETE CASCADE,
    FOREIGN KEY (id_grupo) REFERENCES A10_Grupos(id) ON DELETE CASCADE
);
INSERT INTO A10_Contato_Grupo (id_contato, id_grupo) VALUES
(1, 1), -- Rob Oliv é do grupo "Familia"
(1, 3), -- Rob Olive é do grupo "Amigos"
(2, 2); -- Beto Fernan é do grupo "Trabalho"
SELECT * FROM A10_Contato_Grupo;

-- Todos os contatos com seus telefones (exemplo consultado no Gemini)
SELECT 
    c.nome,
    t.numero,
    t.tipo
FROM 
    A10_Contatos c
JOIN 
    A10_Telefones t ON c.id = t.id_contato;

-- Todos os contatos em um grupo específico - por exemplo, "Amigos" (exemplo consultado no Gemini)
SELECT 
    c.nome,
    g.nome_grupo
FROM 
    A10_Contatos c
JOIN 
    A10_Contato_Grupo cg ON c.id = cg.id_contato
JOIN 
    A10_Grupos g ON cg.id_grupo = g.id
WHERE 
    g.nome_grupo = 'Amigos';

-- --------------------------------------------------


-- AULA 8 
-- ENUNCIADO "1" PADARIA

-- "CRIAR" "TABELAS"
CREATE TABLE A08_Produtos (
		id_produto INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(100),
        preco DECIMAL (8,2)
);

CREATE TABLE A08_Fornecedores (
		id_fornecedor INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(100),
        telefone VARCHAR(20)
);

CREATE TABLE A08_Vendas (
		id_venda INT PRIMARY KEY AUTO_INCREMENT,
        id_produto INT, 
			FOREIGN KEY (id_produto) REFERENCES A08_Produtos(id_produto),
        quantidade INT,
        data_venda DATE
);

-- "INSERIR REGISTROS NAS [tabelas]"
INSERT INTO A08_Produtos (nome, preco) VALUES
	("Bolo de fubá", "45.89"),
    ("Bolo de chocolate", "54.98"),
    ("Torta de maçã", "60.00");

INSERT INTO A08_Fornecedores (nome, telefone) VALUES
	("Roberto", "11900019999"),
    ("Beto", "11900010000"),
    ("RobFer", "11900010101");

INSERT INTO A08_Vendas (id_produto, quantidade, data_venda) VALUES
	(1, '1', '2025-06-03'),
    (1, '2', '2025-10-05'),
    (2, '2', '2025-10-08'),
    (2, '1', '2025-10-08'),
    (3, '5', '2025-10-08');

-- "SELECIONE" *TODOS OS ATRIBUTOS* "DAS" [tabelas]
SELECT * FROM A08_Produtos;
SELECT * FROM A08_Fornecedores;
SELECT * FROM A08_Vendas;

-- Falta realizar os comandos para
-- Listar total de unidades vendidas por produto
-- Listar o total de vendas do Bolo de Fubá
-- Listar o total de vendas do Bolo de Chocolate
-- Produtos vendidos em 2025-06-03


-- AULA 8 
-- ENUNCIADO "2" SISTEMA DE COMENTÁRIOS E AVALIAÇÕES

-- "CRIAR" "TABELA"
CREATE TABLE A08_Alunos (
		id_aluno INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(50),
        sobrenome VARCHAR(50),
        curso VARCHAR(100)
);

CREATE TABLE A08_Professores (
		id_professor INT PRIMARY KEY AUTO_INCREMENT,
        nome_professor VARCHAR(100),
        curso VARCHAR(100)
);

CREATE TABLE A08_Comentario (
		id_comentario INT PRIMARY KEY AUTO_INCREMENT,
        id_aluno INT,
			FOREIGN KEY (id_aluno) REFERENCES A08_Alunos(id_aluno),
        id_professor INT,
			FOREIGN KEY (id_professor) REFERENCES A08_Professores(id_professor),
        comentario TEXT,
        notadoprofessor DECIMAL(3,1)
);

-- FALTA CONCLUIR:
-- Inserir os dados nas tabelas
-- Listar todos os alunos e seus cursos
-- Lista todos os professores e cursos que lecionam
-- Listar comentários e notas dos alunos com nome do professor
-- Listar comentários com nota abaixo de 6.0
-- Listar comentários com nota acima de 6.0



-- AULA 8 
-- ENUNCIADO "3" LOCADORA DE VEICULOS

-- "CRIAR" "TABELAS"
CREATE TABLE A08_Clientes (
		id_clientes INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(50) NOT NULL,
        sobrenome VARCHAR(50) NOT NULL,
        telefone VARCHAR(20) NOT NULL,
        email VARCHAR(100) NOT NULL
);

CREATE TABLE A08_Automoveis (
		id_automoveis INT PRIMARY KEY AUTO_INCREMENT,
        marca VARCHAR(50) NOT NULL,
        modelo VARCHAR(50) NOT NULL,
        tipo VARCHAR(50) NOT NULL
);

CREATE TABLE A08_DataLocacao (
		id_datalocacao INT PRIMARY KEY AUTO_INCREMENT,
        id_clientes INT,
			FOREIGN KEY (id_clientes) REFERENCES A08_Clientes(id_clientes),
        id_automoveis INT,
			FOREIGN KEY (id_automoveis) REFERENCES A08_Automoveis(id_automoveis),
        datainiciallocacao DATE,
        datafinallocacao DATE
);

-- "INSERIR" "REGISTROS NAS" [tabelas]
INSERT INTO A08_Clientes (nome, sobrenome, telefone, email) VALUES
	("Roberto", "Fernandes", "11900019999", "roberto@"),
    ("Beto", "Fernandes", "11900010000", "beto@"),
    ("RobFer", "Oliveira", "11900010101", "robfer@");
    
INSERT INTO A08_Automoveis (marca, modelo, tipo) VALUES
	("GM", "Vectra", "Sedan"),
    ("Ford", "Escosport", "SUV"),
    ("VW", "Gol", "hatch");

INSERT INTO A08_DataLocacao (id_clientes, id_automoveis, datainiciallocacao, datafinallocacao) VALUES
	(1, 3, '2025-10-01', '2025-10-02'),
    (2, 2, '2025-10-01', '2025-10-05'),
    (3, 1, '2025-10-01', '2025-10-08');

-- "SELECIONE" *TODOS OS ATRIBUTOS* "DAS" [tabelas]
SELECT * FROM A08_Clientes;
SELECT * FROM A08_Automoveis;
SELECT * FROM A08_DataLocacao;

-- FALTA CONCLUIR:
-- Na parte de "Consultar informações" sobre o cliente e o automóvel locado, 
-- incluindo a data de início e fim da locação, a marca e o modelo do automóvel.
-- E Consultar informações sobre os automóveis locados em uma data específica, incluindo a marca e o modelo.