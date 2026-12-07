CREATE DATABASE loja_simples;

USE loja_simples;

CREATE TABLE clientes_pf (
    nome VARCHAR(100),
    cidade VARCHAR(80)
);

CREATE TABLE clientes_pj (
    nome VARCHAR(100),
    cidade VARCHAR(80)
);

INSERT INTO clientes_pf VALUES
    ('Ana', 'Mococa'),
    ('Bruno', 'Campinas');

INSERT INTO clientes_pj VALUES
    ('Ana', 'Mococa'),
    ('Mercado Central', 'Mococa');


SELECT nome, cidade FROM clientes_pf
UNION
SELECT nome, cidade FROM clientes_pj;

SELECT nome, cidade FROM clientes_pf
UNION ALL
SELECT nome, cidade FROM clientes_pj;
