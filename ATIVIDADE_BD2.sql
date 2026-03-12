CREATE DATABASE BancoFornecedores;
USE BancoFornecedores;

CREATE TABLE Fornecedor (
    F CHAR(2) PRIMARY KEY,
    Fnome VARCHAR(50) NOT NULL,
    Status INT NOT NULL,
    Cidade VARCHAR(50) NOT NULL
);

CREATE TABLE Peca (
    P CHAR(2) PRIMARY KEY,
    PNome VARCHAR(50) NOT NULL,
    Cor VARCHAR(20) NOT NULL,
    Peso INT NOT NULL,
    Cidade VARCHAR(50) NOT NULL
);


CREATE TABLE Remessa (
    F CHAR(2),
    P CHAR(2),
    Qtd INT NOT NULL,
    PRIMARY KEY (F, P),
    FOREIGN KEY (F) REFERENCES Fornecedor(F),
    FOREIGN KEY (P) REFERENCES Peca(P)
);


INSERT INTO Fornecedor VALUES
('F1', 'Pedro', 20, 'Recife'),
('F2', 'Maria', 10, 'Fortaleza'),
('F3', 'Sônia', 30, 'João Pessoa'),
('F4', 'José', 20, 'Recife'),
('F5', 'Afrânio', 30, 'Natal');


INSERT INTO Peca VALUES
('P1', 'Porca', 'Vermelho', 8, 'Recife'),
('P2', 'Pino', 'Verde', 17, 'Fortaleza'),
('P3', 'Parafuso_1', 'Azul', 10, 'Natal'),
('P4', 'Parafuso_2', 'Vermelho', 14, 'Recife'),
('P5', 'Cano', 'Azul', 18, 'Fortaleza'),
('P6', 'Mola', 'Preta', 16, 'Natal'),
('P7', 'Tubo', 'Vermelho', 15, 'Recife');


INSERT INTO Remessa VALUES
('F1', 'P1', 300),
('F1', 'P2', 200),
('F1', 'P3', 220),
('F1', 'P4', 200),
('F1', 'P5', 100),
('F1', 'P6', 100),
('F2', 'P1', 300),
('F2', 'P2', 400),
('F2', 'P2', 70),
('F4', 'P2', 200),
('F4', 'P4', 60),
('F4', 'P5', 50);

SELECT 
    p.P AS Codigo_Peca, 
    p.PNome AS Descricao, 
    (p.Peso * r.Qtd) AS Peso_Remessa
FROM 
    Peca p
JOIN 
    Remessa r ON p.P = r.P
WHERE 
    (p.Peso * r.Qtd) BETWEEN 500 AND 2600;


SELECT DISTINCT 
    f.F AS Codigo_Fornecedor, 
    f.FNome AS Nome_Fornecedor, 
    f.Cidade
FROM 
    Fornecedor f
JOIN 
    Remessa r ON f.F = r.F
WHERE 
    r.Qtd < 100 
    AND f.Cidade IN ('Recife', 'Fortaleza');
    
    
SELECT 
    f.*
FROM 
    Fornecedor f
JOIN 
    Remessa r ON f.F = r.F
WHERE 
    r.Qtd >= 100
    AND f.Cidade IN ('Natal', 'João Pessoa')
ORDER BY 
    f.Cidade DESC, 
    f.FNome ASC;
    
    
SELECT 
    f.FNome AS Nome_Fornecedor, 
    f.Cidade, 
    f.F AS Num_Fornecedor, 
    COUNT(r.Qtd) AS Frequencia_Remessas
FROM 
    Fornecedor f
JOIN 
    Remessa r ON f.F = r.F
WHERE 
    r.Qtd < (SELECT 0.75 * AVG(Qtd) FROM Remessa) 
GROUP BY 
    f.F, f.FNome, f.Cidade;


SELECT PNome, Cidade
FROM Peca
WHERE P NOT IN (SELECT DISTINCT P FROM Remessa);


SELECT PNome
FROM Peca
WHERE PNome LIKE '%no';


SELECT DISTINCT f.FNome, f.Cidade
FROM Fornecedor f
JOIN Remessa r ON f.F = r.F
WHERE r.Qtd BETWEEN 60 AND 200;


SELECT DISTINCT f.F, f.FNome
FROM Fornecedor f
JOIN Remessa r ON f.F = r.F
WHERE r.Qtd >= 200
ORDER BY f.FNome ASC;


SELECT FNome
FROM Fornecedor
WHERE F NOT IN (SELECT DISTINCT F FROM Remessa)
ORDER BY FNome ASC;


SELECT FNome
FROM Fornecedor
WHERE FNome LIKE '%i_';


SELECT DISTINCT f.FNome, f.Cidade
FROM Fornecedor f
JOIN Remessa r ON f.F = r.F
JOIN Peca p ON r.P = p.P
WHERE p.PNome IN ('Porca', 'Pino') AND r.Qtd BETWEEN 60 AND 200;


SELECT F.F, F.FNome, F.Cidade, COUNT(RP.Qtd) AS Frequencia_Remessas
FROM Fornecedor F
JOIN Remessa RP ON F.F = RP.F
WHERE RP.Qtd < (SELECT 0.75 * AVG(Qtd) FROM Remessa)
GROUP BY F.F, F.FNome, F.Cidade;


SELECT F.F, F.FNome
FROM Fornecedor F
WHERE F.F NOT IN (SELECT DISTINCT RP.F FROM Remessa RP);



SELECT F.FNome
FROM Fornecedor F
WHERE F.FNome LIKE 'J%o' OR F.FNome LIKE 'J%s';



SELECT P.P, P.PNome, COUNT(RP.Qtd) AS Frequencia_Remessas
FROM Peca P
JOIN Remessa RP ON P.P = RP.P
WHERE RP.Qtd BETWEEN 40 AND 110
GROUP BY P.P, P.PNome;


SELECT P.P, P.PNome, P.Cor, COUNT(RP.Qtd) AS Frequencia_Remessas
FROM Peca P
JOIN Remessa RP ON P.P = RP.P
WHERE RP.Qtd BETWEEN 40 AND 90
GROUP BY P.P, P.PNome, P.Cor;




