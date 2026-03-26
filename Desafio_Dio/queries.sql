-- Usando a tabela
USE ecommerce;

-- 1. Recuperação simples: Listar todos os clientes
SELECT * FROM clients;

-- 2. Filtro e Ordenação: Produtos Eletrónicos por preço (descendente)
SELECT Pname, Price FROM product 
WHERE Category = 'Eletrônico' 
ORDER BY Price DESC;

-- 3. Atributo derivado: Preço com 10% de imposto
SELECT Pname, Price, (Price * 1.1) AS Price_With_Tax FROM product;

-- 4. Junção (Join): Nome do cliente e status dos seus pedidos
SELECT c.Fname, o.idOrder, o.OrderStatus 
FROM clients c 
INNER JOIN orders o ON c.idClient = o.idOrderClient;

-- 5. Agrupamento e HAVING: Frete total por cliente (apenas > 10)
SELECT idOrderClient, SUM(SendValue) AS Total_Shipping
FROM orders
GROUP BY idOrderClient
HAVING Total_Shipping > 10;