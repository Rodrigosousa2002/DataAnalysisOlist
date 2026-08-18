
SET search_path TO ecommerce;

-- =====================================
-- CONSULTA 01
-- Total de pedidos
-- =====================================

SELECT COUNT(*) AS total_orders
FROM orders;

-- =====================================
-- CONSULTA 02
-- Quantidade de vezes que cada status de entrega se repete, em ordem decrescente
-- =====================================

SELECT order_status, 
	COUNT(*) AS qtd_status
	FROM orders
	GROUP BY order_status
	ORDER BY qtd_status DESC;

-- =====================================
-- CONSULTA 03
-- Quantidade de modalidades de pagamento que existem no banco
-- =====================================

SELECT payment_type,
	COUNT(*) AS qtd_pagamentos
	FROM order_payments
	GROUP BY payment_type
	ORDER BY qtd_pagamentos DESC;

-- =====================================
-- CONSULTA 04
-- Qual foi o valor total recebido em pagamentos?
-- =====================================

SELECT SUM (payment_value) AS pagamento_total
	FROM order_payments;

-- =====================================
-- CONSULTA 05
-- Qual foi o maior valor recebido em pagamentos?
-- =====================================

SELECT MAX (payment_value) AS greatest_value
	FROM order_payments;

-- =====================================
-- CONSULTA 06
-- Qual foi a media de valor recebido em pagamentos?
-- =====================================

SELECT ROUND(AVG (payment_value), 2) AS average_value
	FROM order_payments;

-- =====================================
-- CONSULTA 07
-- Qual é o valor médio dos pagamentos para cada tipo de pagamento?
-- =====================================

SELECT payment_type, ROUND(AVG(payment_value),2) AS media_each_payment
	FROM order_payments
	GROUP BY payment_type
	ORDER BY media_each_payment DESC;

-- =====================================
-- CONSULTA 08
-- Qual é o valor total dos pagamentos para cada tipo de pagamento?
-- =====================================

SELECT payment_type, SUM(payment_value)AS total_each_payment
	FROM order_payments
	GROUP BY payment_type
	ORDER BY total_each_payment DESC;

-- =====================================
-- CONSULTA 09
-- Qual é o valor total dos pagamentos para cada estado?
-- =====================================

SELECT customer_state, SUM(payment_value)AS receita_por_estado
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
JOIN order_payments ON orders.order_id = order_payments.order_id
GROUP BY customer_state
ORDER BY receita_por_estado DESC;

-- =====================================
-- CONSULTA 10
-- Qual é maior valor de receita gerada por categoria?
-- =====================================

SELECT product_category_name, SUM(price) AS categoria_maior_receita
FROM products 
JOIN order_items ON products.product_id= order_items.product_id
GROUP BY product_category_name
ORDER BY categoria_maior_receita DESC;

-- =====================================
-- CONSULTA 11
-- Qual categoria foi mais vendida?
-- =====================================

SELECT product_category_name, COUNT(*) AS categoria_mais_vendida
FROM products
JOIN order_items ON order_items.product_id= products.product_id
GROUP BY product_category_name
ORDER BY categoria_mais_vendida DESC 
LIMIT 10;

-- =====================================
-- CONSULTA 12
-- Qual foi o ticket médio dos pedidos?
-- =====================================

SELECT ROUND(AVG(valor_pedido),2) AS media_pedido
FROM (SELECT order_id,SUM(price) AS valor_pedido
FROM order_items
GROUP BY order_id) AS valor_somado;

-- =====================================
-- CONSULTA 13
-- Qual foi o ticket médio dos pedidos?
-- =====================================

SELECT seller_id, SUM(price) AS total_por_vendedor
FROM order_items
GROUP BY seller_id
ORDER BY total_por_vendedor DESC
LIMIT 25;

-- =====================================
-- CONSULTA 14
-- Quais cidades possuem o maior número de pedidos?
-- =====================================

SELECT customer_city, COUNT(order_id) AS pedido_por_cidade
FROM customers
JOIN orders ON orders.customer_id = customers.customer_id
GROUP BY customer_city
ORDER BY pedido_por_cidade DESC
LIMIT 50;

-- =====================================
-- CONSULTA 15
-- Quais cidades possuem o maior número de pedidos?
-- =====================================

SELECT customer_state, ROUND(AVG(soma_dos_pedidos),2) AS media_dos_estados 
FROM (SELECT customer_state, orders.order_id, SUM(price) AS soma_dos_pedidos
FROM customers
JOIN orders ON customers.customer_id= orders.customer_id 
JOIN order_items ON orders.order_id= order_items.order_id 
GROUP BY orders.order_id, customer_state) AS valor_somado 
GROUP BY customer_state 
ORDER BY media_dos_estados DESC;

-- =====================================
-- CONSULTA 16
-- Qual o valor de Ticket médio por vendedor?
-- =====================================

SELECT seller_id, ROUND(AVG(soma_por_vendedor),2) AS media_por_vendedor 
FROM (SELECT order_id, seller_id, SUM(price) AS soma_por_vendedor
FROM order_items
GROUP BY seller_id, order_id) AS valor_somado  
GROUP BY seller_id
ORDER BY media_por_vendedor DESC
LIMIT 10; 

-- =====================================
-- CONSULTA 17
-- Quais categorias de produto possuem a maior nota média de avaliação (review_score)?
-- =====================================

SELECT product_category_name, ROUND(AVG(review_score),2) AS media_score_pedido 
FROM products
JOIN order_items ON products.product_id= order_items.product_id
JOIN order_reviews ON order_items.order_id= order_reviews.order_id
GROUP BY product_category_name
ORDER BY media_score_pedido DESC 
LIMIT 20;

-- =====================================
-- CONSULTA 18
-- Quais vendedores possuem o maior faturamento total?
-- =====================================

SELECT seller_id, SUM(price) AS faturamento_por_vendedor
FROM order_items
GROUP BY seller_id
ORDER BY faturamento_por_vendedor DESC
LIMIT 10;

-- =====================================
-- CONSULTA 19
-- Qual foi o faturamento total apenas dos pedidos entregues?
-- =====================================

SELECT COUNT(DISTINCT orders.order_id) AS total_entregue, sum(price) AS maiores_faturamentos
FROM orders
JOIN order_items ON orders.order_id= order_items.order_id
WHERE order_status= 'delivered';

-- =====================================
-- CONSULTA 20
-- Quais estados possuem mais de 1.000 pedidos?
-- =====================================

SELECT customer_state, COUNT(*) AS total_pedidos
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customer_state
HAVING COUNT(*) >1000;

-- =====================================
-- CONSULTA 21
-- Quais produtos nunca foram vendidos?
-- =====================================

SELECT products.product_id AS produtos_nunca_pedidos
FROM products
LEFT JOIN order_items ON products.product_id = order_items.product_id
WHERE order_items.product_id IS NULL;