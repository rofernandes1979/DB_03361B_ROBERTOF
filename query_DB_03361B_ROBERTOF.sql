-- Criar meu banco de dados com o nome DB_03361B_ROBERTOF;
CREATE DATABASE DB_03361B_ROBERTOF;

-- DECLARAR QUAL BANCO ESTOU USANDO
USE DB_03361B_ROBERTOF;

-- "CRIAR" "TABELA" PRODUTOS e atibutos
CREATE TABLE Produtos (
		id_produto INT PRIMARY KEY AUTO_INCREMENT,
        nome_produto VARCHAR(250) NOT NULL,
        codigo_produto VARCHAR(4)
);

-- "CRIAR" "TABELA" VENDAS e atributos
CREATE TABLE Vendas (
	id_vendas INT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR(250) NOT NULL,
	quantidade INT
);

-- "CRIAR" "TABELA" FORNECEDORES e atributos
CREATE TABLE Fornecedores (
	id_fornecedores INT PRIMARY KEY AUTO_INCREMENT,
    nome_fornecedor VARCHAR(250) NOT NULL,
    codigo_produto VARCHAR(6)
);

INSERT INTO Produtos (nome_produto, codigo_produto) VALUES
	("Algodão", "0001");
INSERT INTO Produtos (nome_produto, codigo_produto) VALUES
    ("Amaciante", "0002");
INSERT INTO Produtos (nome_produto, codigo_produto) VALUES
    ("Azeite", "0003");
    
SELECT * FROM Produtos;
SELECT * FROM Vendas;
SELECT * FROM Fornecedores;