-- DECLARAR QUAL BANCO ESTOU USANDO
USE DB_03361B_ROBERTOF;

-- AULA 8 - ENUNCIADO "1" PADARIA
-- "CRIAR" "TABELA" PRODUTOS_PADARIA
CREATE TABLE Produtos_Padaria (
		id_produto INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(100),
        preco DECIMAL (8,2)
);

-- "CRIAR" "TABELA" FORNECEDORES_PADARIA
CREATE TABLE Fornecedores_Padaria (
		id_fornecedor INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(100),
        telefone VARCHAR(20)
);

-- "CRIAR" "TABELA" VENDAS_PADARIA
CREATE TABLE Vendas_Padaria (
		id_venda INT PRIMARY KEY AUTO_INCREMENT,
        id_produto INT, 
			FOREIGN KEY (id_produto) REFERENCES Produtos_Padaria(id_produto),
        quantidade INT,
        data_venda DATE
);

-- "INSERIR" "REGISTORS NAS" [tabelas]
INSERT INTO Produtos_Padaria (nome, preco) VALUES
	("Bolo de fubá", "45.89"),
    ("Bolo de chocolate", "54.98"),
    ("Torta de maçã", "60.00");

INSERT INTO Fornecedores_Padaria (nome, telefone) VALUES
	("Roberto", "11900019999"),
    ("Beto", "11900010000"),
    ("RobFer", "11900010101");

INSERT INTO Vendas_Padaria (id_produto, quantidade, data_venda) VALUES
	(1, '1', '2025-06-03'),
    (1, '2', '2025-10-05'),
    (2, '2', '2025-10-08'),
    (2, '1', '2025-10-08'),
    (3, '5', '2025-10-08');

-- "SELECIONE" *TODOS OS ATRIBUTOS* "DAS" [tabelas]
SELECT * FROM Produtos_Padaria;
SELECT * FROM Fornecedores_Padaria;
SELECT * FROM Vendas_Padaria;

-- Falta realizar os comandos para
-- Listar total de unidades vendidas por produto
-- Listar o total de vendas do Bolo de Fubá
-- Listar o total de vendas do Bolo de Chocolate
-- Produtos vendidos em 2025-06-03



-- AULA 8 - ENUNCIADO "2" SISTEMA DE COMENTÁRIOS E AVALIAÇÕES
-- "CRIAR" "TABELA" ALUNOS
CREATE TABLE Alunos (
		id_aluno INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(50),
        sobrenome VARCHAR(50),
        curso VARCHAR(100)
);

-- "CRIAR" "TABELA" PROFESSORES
CREATE TABLE Professores (
		id_professor INT PRIMARY KEY AUTO_INCREMENT,
        nome_professor VARCHAR(100),
        curso VARCHAR(100)
);

-- "CRIAR" "TABELA" COMENTÁRIOS
CREATE TABLE Comentario (
		id_comentario INT PRIMARY KEY AUTO_INCREMENT,
        id_aluno INT,
			FOREIGN KEY (id_aluno) REFERENCES Alunos(id_aluno),
        id_professor INT,
			FOREIGN KEY (id_professor) REFERENCES Professores(id_professor),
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



-- AULA 8 - ENUNCIADO "3" LOCADORA DE VEICULOS
-- "CRIAR" "TABELA" CLIENTES
CREATE TABLE Clientes (
		id_clientes INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(50) NOT NULL,
        sobrenome VARCHAR(50) NOT NULL,
        telefone VARCHAR(20) NOT NULL,
        email VARCHAR(100) NOT NULL
);

-- "CRIAR" "TABELA" AUTOMOVEIS
CREATE TABLE Automoveis (
		id_automoveis INT PRIMARY KEY AUTO_INCREMENT,
        marca VARCHAR(50) NOT NULL,
        modelo VARCHAR(50) NOT NULL,
        tipo VARCHAR(50) NOT NULL
);

-- "CRIAR" "TABELA" LOCAÇÕES
CREATE TABLE DataLocacao (
		id_datalocacao INT PRIMARY KEY AUTO_INCREMENT,
        id_clientes INT,
			FOREIGN KEY (id_clientes) REFERENCES Clientes(id_clientes),
        id_automoveis INT,
			FOREIGN KEY (id_automoveis) REFERENCES Automoveis(id_automoveis),
        datainiciallocacao DATE,
        datafinallocacao DATE
);

-- "INSERIR" "REGISTORS NAS" [tabelas]
INSERT INTO Clientes (nome, sobrenome, telefone, email) VALUES
	("Roberto", "Fernandes", "11900019999", "roberto@"),
    ("Beto", "Fernandes", "11900010000", "beto@"),
    ("RobFer", "Oliveira", "11900010101", "robfer@");
    
INSERT INTO Automoveis (marca, modelo, tipo) VALUES
	("GM", "Vectra", "Sedan"),
    ("Ford", "Escosport", "SUV"),
    ("VW", "Gol", "hatch");

INSERT INTO DataLocacao (id_clientes, id_automoveis, datainiciallocacao, datafinallocacao) VALUES
	(1, 3, '2025-10-01', '2025-10-02'),
    (2, 2, '2025-10-01', '2025-10-05'),
    (3, 1, '2025-10-01', '2025-10-08');

-- "SELECIONE" *TODOS OS ATRIBUTOS* "DAS" [tabelas]
SELECT * FROM Clientes;
SELECT * FROM Automoveis;
SELECT * FROM DataLocacao;

-- FALTA CONCLUIR:
-- Na parte de "Consultar informações" sobre o cliente e o automóvel locado, 
-- incluindo a data de início e fim da locação, a marca e o modelo do automóvel.
-- E Consultar informações sobre os automóveis locados em uma data específica, incluindo a marca e o modelo.