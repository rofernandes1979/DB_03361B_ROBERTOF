USE DB_03361B_ROBERTOF;

CREATE TABLE Aula12_Produtos (
	id INT PRIMARY KEY AUTO_INCREMENT,
    produto VARCHAR(100) UNIQUE,
    fornecedor VARCHAR(100) NOT NULL,
    preco DECIMAL(6,2),
    unidade VARCHAR (10) 
);

SHOW TABLES;
DESC Aula12_Produtos;

INSERT INTO Aula12_Produtos (produto, fornecedor, preco, unidade)
VALUES
	("Leite", "Paulista", 3.99, "Litro"),
    ("Queijo Mussarela", "Presidente", 4.85, "Gramas"),
    ("Pão Frances", "Bakery", 1.50, "unidade"),
    ("Presunto", "Sadia", 5.00, "gramas");

SELECT * FROM Aula12_Produtos;

UPDATE Aula12_Produtos
SET 
	fornecedor = "Nestlé"
WHERE id = 1;

SELECT * FROM Aula12_Produtos;

BEGIN;

DELETE FROM Aula12_Produtos
WHERE id = 3;

SELECT * FROM Aula12_Produtos;

ROLLBACK;

SELECT * FROM Aula12_Produtos;