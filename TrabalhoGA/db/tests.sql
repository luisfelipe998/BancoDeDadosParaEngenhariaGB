-- Inserir vendedores
INSERT INTO vendedor (nome, email, documento) VALUES ('Coiote', 'coyote@acme.com', '12345678900');
INSERT INTO vendedor (nome, email, documento) VALUES ('Gaguinho', 'gaguinho@acme.com', '00123456789');

-- Inserir compradores
INSERT INTO comprador (nome_completo, endereco, documento, telefone)
VALUES ('Papa Léguas', 'Deserto do Arizona', '987654321', '555-0000');

-- Inserir produtos
INSERT INTO produto (data_fabricacao, codigo_barras, custo_unitario, massa, volume, largura, altura, comprimento)
VALUES (CURRENT_DATE, '1234567890123', 10.50, 1.2, 0.5, 10, 5, 3);

INSERT INTO produto (data_fabricacao, codigo_barras, custo_unitario, massa, volume, largura, altura, comprimento)
VALUES (CURRENT_DATE, '50394810414303', 7, 1, 0.8, 13, 4, 2);

-- Criar uma venda entre Coiote e Papa Léguas
INSERT INTO venda (id_vendedor, id_comprador) VALUES (1, 1);

-- Adicionar 2 items à venda
INSERT INTO item_venda (id_venda, id_produto, quantidade, preco_unitario) VALUES (1, 1, 5, 10.50);
INSERT INTO item_venda (id_venda, id_produto, quantidade, preco_unitario) VALUES (1, 2, 3, 7);

-- Verificar tabelas e views
SELECT * FROM venda;
SELECT * FROM item_venda;
SELECT * FROM vendas_por_vendedor_mes;
SELECT * FROM detalhes_venda;

-- Criar outra venda entre Coiote e Papa Léguas
INSERT INTO venda (id_vendedor, id_comprador) VALUES (1, 1);

-- Adicionar 1 item à venda
INSERT INTO item_venda (id_venda, id_produto, quantidade, preco_unitario) VALUES (2, 1, 30, 10.50);

-- Verificar tabelas e views
SELECT * FROM venda;
SELECT * FROM item_venda;
SELECT * FROM vendas_por_vendedor_mes;
SELECT * FROM detalhes_venda;

-- Criar uma venda entre o Gaguinho e Papa Léguas
INSERT INTO venda (id_vendedor, id_comprador) VALUES (2, 1);

-- Adicionar 1 item à venda
INSERT INTO item_venda (id_venda, id_produto, quantidade, preco_unitario) VALUES (3, 2, 20, 10.50);

-- Verificar tabelas e views
SELECT * FROM venda;
SELECT * FROM item_venda;
SELECT * FROM vendas_por_vendedor_mes;
SELECT * FROM detalhes_venda;

-- Deletar Venda do Gaguinho
delete from venda where id_venda = 3;

-- Verificar tabelas e views
SELECT * FROM venda;
SELECT * FROM item_venda;
SELECT * FROM vendas_por_vendedor_mes;
SELECT * FROM detalhes_venda;

-- Deletar item 1 da venda 1 do Coiote
delete from item_venda where id_item = 1;

-- Verificar tabelas e views
SELECT * FROM venda;
SELECT * FROM item_venda;
SELECT * FROM vendas_por_vendedor_mes;
SELECT * FROM detalhes_venda;



-- Testar views

SELECT * FROM vendas_por_vendedor_mes;
SELECT * FROM detalhes_venda;
SELECT * FROM estoque_simulado;


-- Testar tabelas
SELECT * FROM venda;
SELECT * FROM item_venda;
SELECT * FROM comprador;
SELECT * FROM vendedor;
SELECT * FROM produto;
