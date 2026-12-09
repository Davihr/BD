-- 1. CRIAR O BANCO DE DADOS

CREATE DATABASE Apresentacao07;
USE Apresentacao07;

-- 2. CRIAR AS TABELAS

CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

CREATE TABLE vendas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produto_id INT,
    quantidade INT NOT NULL,
    valor_total DECIMAL(10,2),
    data_venda DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

CREATE TABLE log_estoque (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mensagem VARCHAR(255),
    data_log DATETIME DEFAULT CURRENT_TIMESTAMP
);


-- 3. INSERIR PRODUTOS

INSERT INTO produtos (nome, preco, estoque) VALUES
('Teclado Mecanico', 250.00, 15),
('Mouse Gamer', 120.00, 3);


-- 4. FUNCTION
-- Calcula o valor da venda com desconto de 10%
-- para compras de 5 unidades ou mais.

DELIMITER $$

CREATE FUNCTION fn_calcular_total(
    p_preco DECIMAL(10,2),
    p_qtd INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_total DECIMAL(10,2);

    SET v_total = p_preco * p_qtd;

    IF p_qtd >= 5 THEN
        SET v_total = v_total * 0.90;
    END IF;

    RETURN v_total;
END$$

DELIMITER ;


-- 5. TRIGGER
-- Atualiza o estoque e registra alerta
-- quando restarem menos de 5 unidades.

DELIMITER $$

CREATE TRIGGER trg_apos_venda
AFTER INSERT ON vendas
FOR EACH ROW
BEGIN
    DECLARE v_estoque INT;

    UPDATE produtos
    SET estoque = estoque - NEW.quantidade
    WHERE id = NEW.produto_id;

    SELECT estoque INTO v_estoque
    FROM produtos
    WHERE id = NEW.produto_id;

    IF v_estoque < 5 THEN
        INSERT INTO log_estoque (mensagem)
        VALUES ('Alerta: estoque baixo!');
    END IF;

END$$

DELIMITER ;


-- 6. STORED PROCEDURE
-- Registra uma venda e verifica o estoque.

DELIMITER $$

CREATE PROCEDURE sp_registrar_venda(
    IN p_produto_id INT,
    IN p_quantidade INT
)
BEGIN
    DECLARE v_preco DECIMAL(10,2);
    DECLARE v_estoque INT;
    DECLARE v_total DECIMAL(10,2);

    SELECT preco, estoque
    INTO v_preco, v_estoque
    FROM produtos
    WHERE id = p_produto_id;

    IF v_estoque >= p_quantidade AND p_quantidade > 0 THEN

        SET v_total = fn_calcular_total(v_preco, p_quantidade);

        INSERT INTO vendas (produto_id, quantidade, valor_total)
        VALUES (p_produto_id, p_quantidade, v_total);

    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Estoque insuficiente ou quantidade invalida';
    END IF;
END$$

DELIMITER ;


-- 7. VIEW
-- Cria um relatório das vendas.

CREATE VIEW vw_relatorio_vendas AS
SELECT
    v.id AS id_venda,
    p.nome AS produto,
    v.quantidade,
    v.valor_total,
    v.data_venda
FROM vendas v
JOIN produtos p ON v.produto_id = p.id;


-- 8. EVENT
-- Exclui logs com mais de 30 dias.

SET GLOBAL event_scheduler = ON;

CREATE EVENT evt_limpar_logs_antigos
ON SCHEDULE EVERY 1 DAY
DO
    DELETE FROM log_estoque
    WHERE data_log < NOW() - INTERVAL 30 DAY;


-- 9. TESTAR A FUNCTION

SELECT fn_calcular_total(120.00, 5) AS total_com_desconto;


-- 10. VERIFICAR ANTES DA VENDA

SELECT * FROM produtos;
SELECT * FROM vendas;
SELECT * FROM log_estoque;


-- 11. REGISTRAR UMA VENDA

CALL sp_registrar_venda(2, 2);


-- 12. VERIFICAR DEPOIS DA VENDA

SELECT * FROM produtos;
SELECT * FROM vendas;
SELECT * FROM log_estoque;


-- 13. TESTAR A VIEW

SELECT * FROM vw_relatorio_vendas;


-- 14. VERIFICAR O EVENT

SHOW EVENTS;