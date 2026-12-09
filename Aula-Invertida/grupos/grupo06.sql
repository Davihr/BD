CREATE DATABASE loja_tech;


USE loja_tech;



CREATE TABLE produtos (
    id INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL
);

CREATE TABLE vendas (
    id INT PRIMARY KEY,
    produto_id INT,
    quantidade INT NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);



INSERT INTO produtos (id, nome, categoria, preco) VALUES
(1, 'Notebook Gamer', 'Computadores', 5500.00),
(2, 'Mouse Sem Fio', 'Periféricos', 120.00),
(3, 'Teclado Mecânico', 'Periféricos', 350.00),
(4, 'Monitor 27"', 'Monitores', 1400.00),
(5, 'Webcam HD', 'Acessórios', 250.00);

INSERT INTO vendas (id, produto_id, quantidade, valor_total) VALUES
(101, 1, 1, 5500.00), -- Notebook Gamer
(102, 2, 2, 240.00),  -- Mouse Sem Fio
(103, 3, 1, 350.00),  -- Teclado Mecânico (venda 1)
(104, 3, 3, 1050.00), -- Teclado Mecânico (venda 2)
(105, 4, 2, 2800.00); -- Monitor 27"


--  EXEMPLOS PRÁTICOS DOS OPERADORES


 -- IN
 
SELECT nome, categoria, preco
FROM produtos
WHERE categoria IN ('Periféricos', 'Monitores');


--  NOT IN

SELECT id, nome, preco
FROM produtos
WHERE id NOT IN (
    SELECT produto_id
    FROM vendas
    WHERE produto_id IS NOT NULL
);




 -- ANY
SELECT id, produto_id, valor_total
FROM vendas
WHERE valor_total > ANY (
    SELECT valor_total
    FROM vendas
    WHERE produto_id = 3
);


-- all
SELECT id, produto_id, valor_total
FROM vendas
WHERE valor_total > ALL (
    SELECT valor_total
    FROM vendas
    WHERE produto_id = 3
);


-- EXISTS
SELECT p.id, p.nome
FROM produtos p
WHERE EXISTS (
    SELECT 1
    FROM vendas v
    WHERE v.produto_id = p.id
      AND v.valor_total > 2000.00
); 
