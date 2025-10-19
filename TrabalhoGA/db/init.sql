-- Criação de tabelas

CREATE TABLE produto (
    id_produto SERIAL PRIMARY KEY,
    data_fabricacao DATE NOT NULL,
    codigo_barras VARCHAR(50) UNIQUE NOT NULL,
    custo_unitario NUMERIC(10, 2) NOT NULL,
    massa NUMERIC(10, 2),
    volume NUMERIC(10, 2),
    largura NUMERIC(10, 2),
    altura NUMERIC(10, 2),
    comprimento NUMERIC(10, 2)
);

CREATE TABLE vendedor (
    id_vendedor SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    documento VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE comprador (
    id_comprador SERIAL PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    endereco TEXT,
    documento VARCHAR(20) UNIQUE,
    telefone VARCHAR(20)
);

CREATE TABLE venda (
    id_venda SERIAL PRIMARY KEY,
    data_venda TIMESTAMP NOT NULL DEFAULT NOW(),
    id_vendedor INTEGER REFERENCES vendedor(id_vendedor),
    id_comprador INTEGER REFERENCES comprador(id_comprador)
);

CREATE TABLE item_venda (
    id_item SERIAL PRIMARY KEY,
    id_venda INTEGER REFERENCES venda(id_venda) ON DELETE CASCADE,
    id_produto INTEGER REFERENCES produto(id_produto),
    quantidade INTEGER NOT NULL,
    preco_unitario NUMERIC(10, 2) NOT NULL
);

-- Criação de Views

CREATE VIEW vendas_por_vendedor_mes AS
SELECT
    v.id_vendedor,
    to_char(v.data_venda, 'YYYY-MM') AS mes,
    COUNT(iv.id_item) AS total_itens,
    SUM(iv.quantidade * iv.preco_unitario) AS total_vendas
FROM venda v
JOIN item_venda iv ON v.id_venda = iv.id_venda
GROUP BY v.id_vendedor, mes;

CREATE VIEW detalhes_venda AS
SELECT
    v.id_venda,
    v.data_venda,
    c.nome_completo AS comprador,
    ve.nome AS vendedor,
    SUM(iv.quantidade * iv.preco_unitario) AS valor_total
FROM venda v
JOIN item_venda iv ON v.id_venda = iv.id_venda
JOIN comprador c ON v.id_comprador = c.id_comprador
JOIN vendedor ve ON v.id_vendedor = ve.id_vendedor
GROUP BY v.id_venda, v.data_venda, c.nome_completo, ve.nome;

CREATE VIEW estoque_simulado AS
SELECT
    p.id_produto,
    p.codigo_barras,
    p.custo_unitario,
    COALESCE(SUM(iv.quantidade), 0) AS total_vendido
FROM produto p
LEFT JOIN item_venda iv ON p.id_produto = iv.id_produto
GROUP BY p.id_produto;

