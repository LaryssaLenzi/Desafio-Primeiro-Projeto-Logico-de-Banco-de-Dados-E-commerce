USE ecommerce;

-- Inserindo Clientes (PF e PJ)
INSERT INTO clients (Fname, Lname, Address, ClientType, CPF, CNPJ) VALUES 
('Maria', 'Silva', 'Rua das Flores, 1 - SP', 'PF', '12345678901', NULL),
('Tech Store', 'S/A', 'Av Central, 100 - RJ', 'PJ', NULL, '10203040000199'),
('Ricardo', 'Oliveira', 'Rua do Mar, 55 - SC', 'PF', '98765432100', NULL);

-- Inserindo Produtos
INSERT INTO product (Pname, Category, Price) VALUES 
('Fone Bluetooth', 'Eletrônico', 150.00),
('Monitor 24', 'Eletrônico', 890.00),
('Mouse Gamer', 'Eletrônico', 120.00),
('Chocolate', 'Alimentos', 15.00);

-- Inserindo Pedidos
INSERT INTO orders (idOrderClient, OrderDescription, SendValue, OrderStatus, TrackingCode) VALUES 
(1, 'Compra via App', 15.00, 'Confirmado', 'BR0001ABC'),
(2, 'Compra Direta', 0.00, 'Confirmado', 'BR0002XYZ'),
(1, 'Segunda Compra', 12.00, 'Em processamento', 'BR0003DEF');

-- Inserindo itens nos pedidos
INSERT INTO productOrder (idPOproduct, idPOorder, poQuantity) VALUES 
(1, 1, 2), 
(3, 1, 1), 
(2, 2, 1);