CREATE DATABASE gestao_lgpd;
USE gestao_lgpd;

CREATE TABLE clientes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR (100) NOT NULL,
  email VARCHAR (100) UNIQUE  
);

CREATE TABLE consentimentos ( 
  id_cons INT AUTO_INCREMENT PRIMARY 
KEY,
  id_clientes INT NOT NULL,
  finalidade VARCHAR (150),
  status VARCHAR (20),
  FOREIGN KEY (id_clientes) REFERENCES clientes (id)
);

-- Dados fictícius para testes 

INSERT INTO clientes (nome, email)
VALUES ('MARIA', 'maria@example.com'),
   ('joao', 'joao@example.com');

INSERT INTO consentimentos
(id_clientes, finalidade, status)
VALUES 
(1, 'Recebimento de ofertas', 'Aceito'),
(2, 'Recebimento de ofertas', 'Negado');

-- Consulta de consentimentos negados

SELECT clientes.nome,
  consentimentos.finalidade,
  consentimentos.status 
FROM clientes 
INNER JOIN consentimentos 
ON clientes.id = consentimentos.id_clientes 
WHERE consentimentos.status = 'Negado';
