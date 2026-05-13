CREATE TABLE CLIENTE(
    id serial primary key 
    nome VARCHAR(225)
);
CREATE TABLE PEDIDO(
    id serial primary key 
    item VARCHAR(255),
    nome DECIMAL (10,2),
    id_ckuebre INTEGER REFERENCES CLIENTE(id) on delete cascade
);

INSERT INTO CLIENTE (nome) VALUES ('Iago'), ('José'), ('Giulia'), ('Guilherme');
INSERT INTO PEDIDO (item, valor, id cliente) VALUES (''36000.00, 1);
INSERT INTO PEDIDO (item, valor, id cliente) VALUES (360.15, 2);
INSERT INTO PEDIDO (item, valor, id cliente) VALUES (38.00, 3);
INSERT INTO PEDIDO (item, valor, id cliente) VALUES (0.05, 4);

SELECT 
    c.nome as pessoa,
    p.item,
    p.valor as preco
FROM 
    cliente c
INNER JOIN
    pedido p ON c.id = p.id_cliente;