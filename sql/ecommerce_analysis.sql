-- =====================================================================
-- E-commerce Sales Analysis | PostgreSQL
-- Dataset: Superstore Sales (Tableau) | Período: 2023-01-03 a 2026-12-30
--
-- Origem dos dados: ecommerce_clean.csv, gerado no notebook do Colab
-- após a limpeza (remoção de 2 registros duplicados).
-- Tabela esperada: 10.192 linhas, 5.111 pedidos, 1.862 produtos.
-- =====================================================================

-- 1. CRIAÇÃO DA TABELA

CREATE TABLE vendas (
    row_id INTEGER,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    country_region VARCHAR(100),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(30),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(100),
    product_name VARCHAR(255),
    sales NUMERIC(12, 3),
    quantity INTEGER,
    discount NUMERIC(4, 2),
    profit NUMERIC(12, 4)
);

-- 2. VALIDAÇÃO DA ESTRUTURA E DA CARGA

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_name = 'vendas';

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'vendas'
ORDER BY ordinal_position;

SELECT *
FROM vendas
LIMIT 5;

SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT order_id) AS total_pedidos,
    COUNT(DISTINCT product_id) AS total_produtos,
    ROUND(SUM(sales), 2) AS receita_total,
    ROUND(SUM(profit), 2) AS lucro_total,
    SUM(quantity) AS unidades_vendidas
FROM vendas;

-- 3.1 Desempenho por categoria

SELECT
    category,
    SUM(sales)AS receita_total,
    SUM(profit) AS lucro_total,
    SUM(quantity) AS unidades_vendidas,
    ROUND((SUM(profit) / SUM(sales)) * 100,
    2) AS margem_percentual
FROM vendas
GROUP BY category
ORDER BY receita_total DESC;

-- 3.2 Desempenho mensal

SELECT 
	EXTRACT(YEAR FROM order_date) AS ano,
	EXTRACT(MONTH FROM order_date) AS mes,
	SUM (sales) AS receita_total,
	SUM (profit) AS Lucro_total
FROM vendas 
GROUP BY 
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY ano, mes;

SELECT
    EXTRACT(YEAR FROM order_date) AS ano,
    EXTRACT(MONTH FROM order_date) AS mes,
    SUM(sales) AS receita_total,
    SUM(profit) AS lucro_total
FROM vendas
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
HAVING SUM(profit) < 0
ORDER BY ano, mes;

-- 3.3 Desempenho por região

SELECT
	region,
    SUM(sales) AS receita_total,
    SUM(profit) AS lucro_total,
	SUM(quantity) AS unidades_vendidas,
	ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS margem_percentual
FROM vendas
GROUP BY region
ORDER BY receita_total DESC;

-- 3.4 Desempenho por segmento de clientes

SELECT
	segment,
    SUM(sales) AS receita_total,
    SUM(profit) AS lucro_total,
	SUM(quantity) AS unidades_vendidas,
	ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS margem_percentual
FROM vendas
GROUP BY segment
ORDER BY receita_total DESC;

SELECT
	product_name,
    SUM(sales) AS receita_total,
    SUM(profit) AS lucro_total,
	SUM(quantity) AS unidades_vendidas,
	ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS margem_percentual
FROM vendas
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY lucro_total ASC
LIMIT 10;
