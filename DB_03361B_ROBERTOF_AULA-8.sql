-- DECLARAR QUAL BANCO ESTOU USANDO
USE DB_03361B_ROBERTOF;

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