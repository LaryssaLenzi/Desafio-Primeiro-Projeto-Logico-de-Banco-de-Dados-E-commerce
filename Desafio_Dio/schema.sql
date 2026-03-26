-- 1. Limpar o banco anterior para evitar erros de duplicidade
DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce;
USE ecommerce;

-- 2. Tabela Cliente 
CREATE TABLE clients (
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    Fname VARCHAR(15),
    Lname VARCHAR(20),
    Address VARCHAR(255),
    ClientType ENUM('PF', 'PJ') NOT NULL,
    CPF CHAR(11),
    CNPJ CHAR(14),
    CONSTRAINT unique_cpf_client UNIQUE (CPF),
    CONSTRAINT unique_cnpj_client UNIQUE (CNPJ)
);

-- 3. Tabela Produto
CREATE TABLE product (
    idProduct INT AUTO_INCREMENT PRIMARY KEY,
    Pname VARCHAR(30) NOT NULL,
    Category ENUM('Eletrônico', 'Vestuário', 'Brinquedos', 'Alimentos') DEFAULT 'Eletrônico',
    Price FLOAT NOT NULL
);

-- 4. Tabela Pedido 
CREATE TABLE orders (
    idOrder INT AUTO_INCREMENT PRIMARY KEY,
    idOrderClient INT,
    OrderDescription VARCHAR(255),
    SendValue FLOAT DEFAULT 10,
    OrderStatus ENUM('Cancelado', 'Confirmado', 'Em processamento') DEFAULT 'Em processamento',
    TrackingCode VARCHAR(45),
    CONSTRAINT fk_orders_client FOREIGN KEY (idOrderClient) REFERENCES clients(idClient)
);

-- 5. Tabela Pagamento
CREATE TABLE payment (
    idPayment INT AUTO_INCREMENT PRIMARY KEY,
    idPayClient INT,
    TypePayment ENUM('Boleto', 'Cartão', 'Dois Cartões', 'Pix'),
    LimitAvailable FLOAT,
    CONSTRAINT fk_payment_client FOREIGN KEY (idPayClient) REFERENCES clients(idClient)
);

-- 6. Tabela de Relação Produto/Pedido 
CREATE TABLE productOrder (
    idPOproduct INT,
    idPOorder INT,
    poQuantity INT DEFAULT 1,
    poStatus ENUM('Disponível', 'Sem estoque') DEFAULT 'Disponível',
    PRIMARY KEY (idPOproduct, idPOorder),
    CONSTRAINT fk_productorder_product FOREIGN KEY (idPOproduct) REFERENCES product(idProduct),
    CONSTRAINT fk_productorder_order FOREIGN KEY (idPOorder) REFERENCES orders(idOrder)
);