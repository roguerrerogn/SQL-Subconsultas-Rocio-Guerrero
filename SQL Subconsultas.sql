-- =========================================================
--  W3SCHOOLS (modelo simplificado tipo Northwind)
--  Versión mejorada con integridad referencial y buenas prácticas
-- =========================================================

-- Opcional: limpiar
-- DROP DATABASE IF EXISTS w3schools;

-- 1) Crear y usar la BD
CREATE DATABASE IF NOT EXISTS w3schools
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;
USE w3schools;

-- 2) Tabla: customers
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id   INT NOT NULL AUTO_INCREMENT,
    customer_name VARCHAR(255) NOT NULL,
    contact_name  VARCHAR(255) NOT NULL,
    country       VARCHAR(50)  NOT NULL,
    PRIMARY KEY (customer_id)
) ENGINE=InnoDB;

-- Datos: customers (91 filas)
INSERT INTO customers (customer_id, customer_name, contact_name, country) VALUES
(1, 'Alfreds Futterkiste', 'Maria Anders', 'Germany'),
(2, 'Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Mexico'),
(3, 'Antonio Moreno Taquería', 'Antonio Moreno', 'Mexico'),
(4, 'Around the Horn', 'Thomas Hardy', 'UK'),
(5, 'Berglunds snabbköp', 'Christina Berglund', 'Sweden'),
(6, 'Blauer See Delikatessen', 'Hanna Moos', 'Germany'),
(7, 'Blondel père et fils', 'Frédérique Citeaux', 'France'),
(8, 'Bólido Comidas preparadas', 'Martín Sommer', 'Spain'),
(9, 'Bon app''', 'Laurence Lebihans', 'France'),
(10, 'Bottom-Dollar Markets', 'Elizabeth Lincoln', 'Canada'),
(11, 'Cactus Comidas para llevar', 'Patricio Simpson', 'Argentina'),
(12, 'Centro comercial Moctezuma', 'Francisco Chang', 'Mexico'),
(13, 'Chop-suey Chinese', 'Yang Wang', 'Switzerland'),
(14, 'Comércio Mineiro', 'Pedro Afonso', 'Brazil'),
(15, 'Consolidated Holdings', 'Elizabeth Brown', 'UK'),
(16, 'Drachenblut Delikatessen', 'Sven Ottlieb', 'Germany'),
(17, 'Du monde entier', 'Janine Labrune', 'France'),
(18, 'Eastern Connection', 'Ann Devon', 'UK'),
(19, 'Ernst Handel', 'Roland Mendel', 'Austria'),
(20, 'Familia Arquibaldo', 'Aria Cruz', 'Brazil'),
(21, 'FISSA Fabrica Inter. Salchichas S.A.', 'Diego Roel', 'Spain'),
(22, 'Folies gourmandes', 'Martine Rancé', 'France'),
(23, 'Folk och fä HB', 'Maria Larsson', 'Sweden'),
(24, 'Frankenversand', 'Peter Franken', 'Germany'),
(25, 'France restauration', 'Carine Schmitt', 'France'),
(26, 'Franchi S.p.A.', 'Paolo Accorti', 'Italy'),
(27, 'Furia Bacalhau e Frutos do Mar', 'José Pedro Carneiro', 'Portugal'),
(28, 'Galería del gastronómo', 'Eduardo Saavedra', 'Spain'),
(29, 'Godos Cocina Típica', 'Manuel Pereira', 'Spain'),
(30, 'Gourmet Lanchonetes', 'André Fonseca', 'Brazil'),
(31, 'Great Lakes Food Market', 'Howard Snyder', 'USA'),
(32, 'GROSELLA-Restaurante', 'Eduardo Domínguez', 'Venezuela'),
(33, 'Hanari Carnes', 'Mario Pontes', 'Brazil'),
(34, 'HILARIÓN-Abastos', 'Carlos Hernández', 'Venezuela'),
(35, 'Hungry Owl All-Night Grocers', 'Patricia McKenna', 'Ireland'),
(36, 'Island Trading', 'Helen Bennett', 'UK'),
(37, 'Königlich Essen', 'Philip Cramer', 'Germany'),
(38, 'La corne d''abondance', 'Daniel Tonini', 'France'),
(39, 'La maison d''Asie', 'Annette Roulet', 'France'),
(40, 'Laughing Bacchus Wine Cellars', 'Yoshi Tannamuri', 'Canada'),
(41, 'Lazy K Kountry Store', 'John Steel', 'USA'),
(42, 'Lehmanns Marktstand', 'Renate Messner', 'Germany'),
(43, 'Let''s Stop N Shop', 'Jaime Yorres', 'USA'),
(44, 'LILA-Supermercado', 'Carlos González', 'Venezuela'),
(45, 'LINO-Delicateses', 'Felipe Izquierdo', 'Argentina'),
(46, 'Lonesome Pine Restaurant', 'Fran Wilson', 'USA'),
(47, 'Magazzini Alimentari Riuniti', 'Giovanni Rovelli', 'Italy'),
(48, 'Maison Dewey', 'Catherine Dewey', 'Belgium'),
(49, 'Mère Paillarde', 'Jean Fresnière', 'Canada'),
(50, 'Morgenstern Gesundkost', 'Alexander Feuer', 'Germany'),
(51, 'North/South', 'Simon Crowther', 'UK'),
(52, 'Océano Atlántico Ltda.', 'Yvonne Moncada', 'Argentina'),
(53, 'Old World Delicatessen', 'Rene Phillips', 'USA'),
(54, 'Ottilies Käseladen', 'Henriette Pfalzheim', 'Germany'),
(55, 'Paris spécialités', 'Marie Bertrand', 'France'),
(56, 'Pericles Comidas clásicas', 'Guillermo Fernández', 'Mexico'),
(57, 'Piccolo und mehr', 'Georg Pipps', 'Austria'),
(58, 'Princesa Isabel Vinhos', 'Isabel de Castro', 'Portugal'),
(59, 'Que Delícia', 'Bernardo Batista', 'Brazil'),
(60, 'Queen Cozinha', 'Lúcia Carvalho', 'Brazil'),
(61, 'QUICK-Stop', 'Horst Kloss', 'Germany'),
(62, 'Rancho grande', 'Sergio Gutiérrez', 'Mexico'),
(63, 'Rattlesnake Canyon Grocery', 'Paula Wilson', 'USA'),
(64, 'Reggiani Caseifici', 'Maurizio Moroni', 'Italy'),
(65, 'Ricardo Adocicados', 'Janete Limeira', 'Brazil'),
(66, 'Richter Supermarkt', 'Michael Holz', 'Switzerland'),
(67, 'Romero y tomillo', 'Alejandra Camino', 'Spain'),
(68, 'Santé Gourmet', 'Jonas Bergulfsen', 'Norway'),
(69, 'Save-a-lot Markets', 'Jose Pavarotti', 'USA'),
(70, 'Seven Seas Imports', 'Hari Kumar', 'UK'),
(71, 'Simons bistro', 'Jytte Petersen', 'Denmark'),
(72, 'Spécialités du monde', 'Dominique Perrier', 'France'),
(73, 'Split Rail Beer & Ale', 'Art Braunschweiger', 'USA'),
(74, 'Suprêmes délices', 'Pascale Cartrain', 'Belgium'),
(75, 'Tortuga Restaurante', 'Miguel Angel Paolino', 'Mexico'),
(76, 'Tradição Hipermercados', 'Anabela Domingues', 'Brazil'),
(77, 'Trail''s Head Gourmet Provisioners', 'Helvetius Nagy', 'USA'),
(78, 'Vaffeljernet', 'Palle Ibsen', 'Denmark'),
(79, 'Victuailles en stock', 'Mary Saveley', 'France'),
(80, 'Wartian Herkku', 'Pirkko Koskitalo', 'Finland'),
(81, 'Wellington Importadora', 'Paula Parente', 'Brazil'),
(82, 'White Clover Markets', 'Karl Jablonski', 'USA'),
(83, 'Wilman Kala', 'Matti Karttunen', 'Finland'),
(84, 'Wolski Zajazd', 'Zbyszek Piestrzeniewicz', 'Poland'),
(85, 'Zezé Tapas', 'Ismael Quintero', 'Brazil'),
(86, 'Carlos Abastos', 'Carlos Monzón', 'Mexico'),
(87, 'Delicious Snacks', 'Simon Baldwin', 'UK'),
(88, 'Casa de Comidas', 'Karina Pérez', 'Spain'),
(89, 'Fast Food', 'Marco Ricci', 'Italy'),
(90, 'Bavaria Delicatessen', 'Benedikt Bauer', 'Germany'),
(91, 'Alimentos Rica', 'Luis Alonzo', 'Spain');

-- Ajustar el AUTO_INCREMENT al siguiente id
ALTER TABLE customers AUTO_INCREMENT = 92;

-- 3) Tabla: employees
DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    employee_id INT NOT NULL AUTO_INCREMENT,
    last_name   VARCHAR(255) NOT NULL,
    first_name  VARCHAR(255) NOT NULL,
    birth_date  DATE NULL,
    photo       VARCHAR(255) NULL,
    notes       TEXT NULL,
    PRIMARY KEY (employee_id)
) ENGINE=InnoDB;

-- Datos: employees (10 filas)
INSERT INTO employees (employee_id, last_name, first_name, birth_date, photo, notes) VALUES
(1, 'Davolio', 'Nancy', '1968-12-08', 'nancy.jpg', 'Nancy is a Sales Representative.'),
(2, 'Fuller', 'Andrew', '1952-02-19', 'andrew.jpg', 'Andrew is the Vice President, Sales.'),
(3, 'Leverling', 'Janet', '1963-08-30', 'janet.jpg', 'Janet is a Sales Representative.'),
(4, 'Peacock', 'Margaret', '1958-09-19', 'margaret.jpg', 'Margaret is the Sales Manager.'),
(5, 'Buchanan', 'Steven', '1955-03-04', 'steven.jpg', 'Steven is the Sales Manager for the western region.'),
(6, 'Suyama', 'Michael', '1963-07-02', 'michael.jpg', 'Michael is a Sales Representative.'),
(7, 'King', 'Robert', '1960-05-29', 'robert.jpg', 'Robert is a Sales Representative.'),
(8, 'Callahan', 'Laura', '1958-01-09', 'laura.jpg', 'Laura is an Inside Sales Coordinator.'),
(9, 'Dodsworth', 'Anne', '1969-01-27', 'anne.jpg', 'Anne is a Sales Representative.'),
(10, 'West', 'Adam', '1980-11-11', 'adam.jpg', 'Adam is a new intern in the Sales department.');

ALTER TABLE employees AUTO_INCREMENT = 11;

-- 4) Tabla: orders (mejorada)
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    order_id    INT NOT NULL AUTO_INCREMENT,
    customer_id INT NOT NULL,
    employee_id INT NULL,  -- lo dejamos NULL hasta asignar responsables
    order_date  DATE NOT NULL,
    status      ENUM('Pending','Shipped','Cancelled') NOT NULL,
    PRIMARY KEY (order_id),
    KEY idx_orders_customer_id (customer_id),
    KEY idx_orders_employee_id (employee_id),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_orders_employee
        FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
        ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

-- Datos: orders (los existentes; employee_id queda NULL por ahora)
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(1, 1, '2024-01-15', 'Shipped'),
(2, 1, '2024-02-05', 'Pending'),
(3, 2, '2024-01-20', 'Cancelled'),
(4, 3, '2024-01-25', 'Shipped'),
(5, 4, '2024-02-10', 'Pending'),
(6, 5, '2024-02-15', 'Shipped'),
(7, 6, '2024-02-28', 'Shipped'),
(8, 7, '2024-03-05', 'Pending'),
(9, 8, '2024-03-15', 'Cancelled'),
(10, 9, '2024-03-20', 'Shipped'),
(11, 10, '2024-03-12', 'Cancelled'),
(12, 11, '2024-03-20', 'Shipped'),
(13, 12, '2024-03-25', 'Pending'),
(14, 13, '2024-04-05', 'Shipped'),
(15, 14, '2024-04-15', 'Pending'),
(16, 15, '2024-04-20', 'Shipped'),
(17, 10, '2024-04-25', 'Cancelled'),
(18, 11, '2024-05-05', 'Shipped'),
(19, 12, '2024-05-15', 'Pending'),
(20, 13, '2024-05-20', 'Cancelled'),
(21, 14, '2024-05-25', 'Shipped'),
(22, 15, '2024-06-01', 'Shipped'),
(23, 10, '2024-06-05', 'Pending'),
(24, 11, '2024-06-10', 'Cancelled'),
(25, 12, '2024-06-15', 'Shipped'),
(26, 13, '2024-06-20', 'Pending'),
(27, 14, '2024-06-25', 'Cancelled'),
(28, 15, '2024-07-01', 'Shipped'),
(29, 10, '2024-07-05', 'Pending'),
(30, 11, '2024-07-10', 'Cancelled'),
(31, 12, '2024-07-15', 'Shipped'),
(32, 13, '2024-07-20', 'Pending'),
(33, 14, '2024-07-25', 'Cancelled'),
(34, 15, '2024-07-30', 'Shipped'),
(35, 10, '2024-08-01', 'Pending'),
(36, 11, '2024-08-05', 'Cancelled'),
(37, 12, '2024-08-10', 'Shipped'),
(38, 13, '2024-08-15', 'Pending'),
(39, 14, '2024-08-20', 'Cancelled'),
(40, 15, '2024-08-25', 'Shipped'),
(41, 10, '2024-08-30', 'Pending'),
(42, 11, '2024-09-05', 'Cancelled'),
(43, 12, '2024-09-10', 'Shipped'),
(44, 13, '2024-09-15', 'Pending'),
(45, 14, '2024-09-20', 'Cancelled'),
(46, 15, '2024-09-25', 'Shipped'),
(47, 10, '2024-09-30', 'Pending'),
(48, 11, '2024-10-05', 'Cancelled'),
(49, 12, '2024-10-10', 'Shipped'),
(50, 13, '2024-10-15', 'Pending'),
(51, 14, '2024-10-20', 'Cancelled'),
(52, 15, '2024-10-25', 'Shipped'),
(53, 10, '2024-10-30', 'Pending'),
(54, 11, '2024-11-05', 'Cancelled'),
(55, 12, '2024-11-10', 'Shipped'),
(56, 13, '2024-11-15', 'Pending'),
(57, 14, '2024-11-20', 'Cancelled'),
(58, 15, '2024-11-25', 'Shipped'),
(59, 10, '2024-11-30', 'Pending'),
(60, 11, '2024-12-05', 'Cancelled'),
(61, 12, '2024-12-10', 'Shipped'),
(62, 13, '2024-12-15', 'Pending'),
(63, 14, '2024-12-20', 'Cancelled'),
(64, 15, '2024-12-25', 'Shipped'),
(65, 10, '2025-01-01', 'Pending'),
(66, 11, '2025-01-05', 'Cancelled'),
(67, 12, '2025-01-10', 'Shipped'),
(68, 13, '2025-01-15', 'Pending'),
(69, 14, '2025-01-20', 'Cancelled'),
(70, 15, '2025-01-25', 'Shipped'),
(71, 10, '2025-01-30', 'Pending'),
(72, 11, '2025-02-05', 'Cancelled'),
(73, 12, '2025-02-10', 'Shipped'),
(74, 13, '2025-02-15', 'Pending'),
(75, 14, '2025-02-20', 'Cancelled'),
(76, 15, '2025-02-25', 'Shipped'),
(77, 10, '2025-03-01', 'Pending'),
(78, 11, '2025-03-05', 'Cancelled'),
(79, 12, '2025-03-10', 'Shipped'),
(80, 13, '2025-03-15', 'Pending'),
(81, 14, '2025-03-20', 'Cancelled'),
(82, 15, '2025-03-25', 'Shipped'),
(83, 10, '2025-03-30', 'Pending'),
(84, 11, '2025-04-05', 'Cancelled'),
(85, 12, '2025-04-10', 'Shipped'),
(86, 13, '2025-04-15', 'Pending'),
(87, 14, '2025-04-20', 'Cancelled'),
(88, 15, '2025-04-25', 'Shipped'),
(89, 10, '2025-04-30', 'Pending'),
(90, 11, '2025-05-05', 'Cancelled'),
(91, 12, '2025-05-10', 'Shipped'),
(92, 13, '2025-05-15', 'Pending'),
(93, 14, '2025-05-20', 'Cancelled'),
(94, 15, '2025-05-25', 'Shipped'),
(95, 10, '2025-05-30', 'Pending'),
(96, 11, '2025-06-05', 'Cancelled'),
(195, 85, '2024-08-15', 'Pending'),
(196, 91, '2024-08-20', 'Shipped');

-- Ajustar el AUTO_INCREMENT al siguiente id disponible
ALTER TABLE orders AUTO_INCREMENT = 197;

-- =========================================================
-- 1. Contar el número de clientes que tienen pedidos en estado 'Shipped'
SELECT COUNT(DISTINCT customer_id) AS num_clientes_shipped
FROM orders
WHERE status = 'Shipped';

-- 2.Mostrar los clientes, sus pedidos y el empleado que gestionó el pedido
SELECT 
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status,
    e.employee_id,
    e.first_name,
    e.last_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN employees e ON o.employee_id = e.employee_id;

-- 3.Obtener los clientes que han realizado más de 3 pedidos:
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS num_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 4. Obtener el número total de pedidos por cliente:
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_pedidos
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- =============================================================================================

-- DROP DATABASE AppleDB;

CREATE DATABASE AppleDB;

USE AppleDB;

-- Crear tabla Clientes
CREATE TABLE clientes (
    cliente_id INT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100),
    ciudad VARCHAR(100),
    pais VARCHAR(50),
    genero VARCHAR(10),
	edad INT
);

-- Crear tabla Productos
CREATE TABLE productos (
    producto_id INT PRIMARY KEY,
    nombre_producto VARCHAR(100),
    categoria VARCHAR(50),
    precio DECIMAL(10, 2)
);

-- Crear tabla Ventas
CREATE TABLE ventas (
    venta_id INT PRIMARY KEY,
    cliente_id INT,
    producto_id INT,
    cantidad INT,
    fecha_venta DATE,
    FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id),
    FOREIGN KEY (producto_id) REFERENCES productos(producto_id)
);

-- Insertar datos en Clientes
INSERT INTO clientes VALUES
(1, 'Juan Perez', 'juan.perez@gmail.com', 'Madrid', 'España', 'Masculino', 34),
(2, 'Laura Gómez', 'laura.gomez@gmail.com', 'Barcelona', 'España', 'Femenino', 28),
(3, 'Carlos Díaz', 'carlos.diaz@hotmail.com', 'Sevilla', 'España', 'Masculino', 42),
(4, 'Marta Torres', 'marta.torres@yahoo.com', 'Lisboa', 'Portugal', 'Femenino', 30),
(5, 'Ana Sanchez', 'ana.sanchez@gmail.com', 'Paris', 'Francia', 'Femenino', 27),
(6, 'Pedro Garcia', 'pedro.garcia@hotmail.com', 'Madrid', 'España', 'Masculino', 39),
(7, 'Sofia Martinez', 'sofia.martinez@gmail.com', 'Valencia', 'España', 'Femenino', 26),
(8, 'David López', 'david.lopez@hotmail.com', 'Madrid', 'España', 'Masculino', 31),
(9, 'Elena Rodríguez', 'elena.rodriguez@yahoo.com', 'Sevilla', 'España', 'Femenino', 35),
(10, 'Mario Hernández', 'mario.hernandez@gmail.com', 'Madrid', 'España', 'Masculino', 40),
(11, 'Clara Jiménez', 'clara.jimenez@gmail.com', 'Lisboa', 'Portugal', 'Femenino', 29),
(12, 'Pablo González', 'pablo.gonzalez@gmail.com', 'Madrid', 'España', 'Masculino', 37),
(13, 'Sandra Núñez', 'sandra.nunez@hotmail.com', 'Barcelona', 'España', 'Femenino', 33),
(14, 'Jorge Vidal', 'jorge.vidal@gmail.com', 'Bilbao', 'España', 'Masculino', 45),
(15, 'Lucía Ortiz', 'lucia.ortiz@gmail.com', 'Madrid', 'España', 'Femenino', 38),
(16, 'Raúl Fernández', 'raul.fernandez@hotmail.com', 'Valencia', 'España', 'Masculino', 32),
(17, 'Carla Suárez', 'carla.suarez@gmail.com', 'Oporto', 'Portugal', 'Femenino', 25),
(18, 'Francisco Torres', 'francisco.torres@gmail.com', 'Madrid', 'España', 'Masculino', 46),
(19, 'Verónica Castro', 'veronica.castro@gmail.com', 'Barcelona', 'España', 'Femenino', 29),
(20, 'Álvaro Ruiz', 'alvaro.ruiz@hotmail.com', 'Sevilla', 'España', 'Masculino', 41);

-- Insertar datos en Productos 
INSERT INTO productos (producto_id, nombre_producto, categoria, precio) VALUES
(1, 'Laptop', 'Electrónica', 1000.00),
(2, 'Smartphone', 'Electrónica', 800.00),
(3, 'Tablet', 'Electrónica', 600.00),
(4, 'Auriculares', 'Accesorios', 50.00),
(5, 'Monitor', 'Accesorios', 200.00),
(6, 'Teclado', 'Accesorios', 40.00),
(7, 'Ratón Inalámbrico', 'Accesorios', 35.00),
(8, 'Impresora', 'Oficina', 150.00),
(9, 'Altavoces Bluetooth', 'Accesorios', 70.00),
(10, 'Cámara Web', 'Accesorios', 80.00),
(11, 'Disco Duro Externo', 'Almacenamiento', 120.00),
(12, 'Pendrive 64GB', 'Almacenamiento', 15.00),
(13, 'Router Wi-Fi', 'Redes', 90.00),
(14, 'Switch de Red', 'Redes', 60.00),
(15, 'Cargador Portátil', 'Accesorios', 25.00),
(16, 'Silla de Oficina', 'Mobiliario', 180.00),
(17, 'Escritorio Ajustable', 'Mobiliario', 250.00),
(18, 'Lámpara LED', 'Iluminación', 35.00),
(19, 'Cargador USB', 'Accesorios', 20.00),
(20, 'Adaptador HDMI', 'Accesorios', 15.00),
(21, 'Estuche para Laptop', 'Accesorios', 45.00),
(22, 'Cámara Digital', 'Electrónica', 650.00),
(23, 'Smartwatch', 'Electrónica', 300.00),
(24, 'Dron', 'Electrónica', 1200.00),
(25, 'Proyector', 'Electrónica', 500.00),
(26, 'Micrófono USB', 'Accesorios', 100.00),
(27, 'Panel Solar', 'Energía', 800.00),
(28, 'Batería Externa', 'Accesorios', 60.00),
(29, 'Auriculares Gaming', 'Accesorios', 120.00),
(30, 'Consola de Videojuegos', 'Electrónica', 400.00);


-- Insertar datos en Ventas
INSERT INTO ventas (venta_id, cliente_id, producto_id, cantidad, fecha_venta) VALUES
(1, 1, 2, 1, '2024-09-01'),
(2, 1, 5, 2, '2024-09-02'),
(3, 2, 1, 1, '2024-09-03'),
(4, 2, 10, 3, '2024-09-04'),
(5, 3, 3, 1, '2024-09-05'),
(6, 4, 12, 2, '2024-09-06'),
(7, 5, 7, 1, '2024-09-07'),
(8, 5, 8, 1, '2024-09-08'),
(9, 6, 9, 1, '2024-09-09'),
(10, 7, 6, 1, '2024-09-10'),
(11, 7, 11, 2, '2024-09-11'),
(12, 8, 4, 1, '2024-09-12'),
(13, 9, 15, 1, '2024-09-13'),
(14, 10, 16, 2, '2024-09-14'),
(15, 11, 20, 1, '2024-09-15'),
(16, 12, 1, 1, '2024-09-16'),
(17, 12, 18, 1, '2024-09-17'),
(18, 13, 22, 1, '2024-09-18'),
(19, 14, 23, 1, '2024-09-19'),
(20, 14, 27, 1, '2024-09-20'),
(21, 15, 4, 2, '2024-09-21'),
(22, 16, 30, 1, '2024-09-22'),
(23, 17, 14, 1, '2024-09-23'),
(24, 18, 25, 1, '2024-09-24'),
(25, 19, 29, 1, '2024-09-25'),
(26, 20, 3, 1, '2024-09-26'),
(27, 1, 13, 1, '2024-09-27'),
(28, 2, 2, 2, '2024-09-28'),
(29, 3, 12, 1, '2024-09-29'),
(30, 4, 6, 1, '2024-09-30'),
(31, 5, 24, 1, '2024-10-01'),
(32, 6, 21, 1, '2024-10-02'),
(33, 7, 19, 1, '2024-10-03'),
(34, 8, 8, 1, '2024-10-04'),
(35, 9, 2, 3, '2024-10-05'),
(36, 10, 4, 1, '2024-10-06'),
(37, 11, 26, 1, '2024-10-07'),
(38, 12, 14, 2, '2024-10-08'),
(39, 13, 7, 1, '2024-10-09'),
(40, 14, 15, 1, '2024-10-10'),
(41, 15, 28, 1, '2024-10-11'),
(42, 16, 17, 1, '2024-10-12'),
(43, 17, 9, 2, '2024-10-13'),
(44, 18, 5, 1, '2024-10-14'),
(45, 19, 30, 1, '2024-10-15'),
(46, 20, 1, 1, '2024-10-16'),
(47, 1, 10, 1, '2024-10-17'),
(48, 2, 25, 1, '2024-10-18'),
(49, 3, 3, 1, '2024-10-19'),
(50, 4, 29, 1, '2024-10-20');

-- 1.Subquery: Obtener los nombres de los clientes que han realizado al menos una venta
SELECT nombre
FROM clientes
WHERE cliente_id IN (
    SELECT cliente_id
    FROM ventas
);

-- 2.Subquery en la cláusula FROM: Total de compras por cliente y producto en el último mes 
SELECT t.cliente_id, t.producto_id, t.total_cantidad
FROM (
    SELECT cliente_id, producto_id, SUM(cantidad) AS total_cantidad
    FROM ventas
    WHERE fecha_venta >= '2024-10-01' AND fecha_venta <= '2024-10-31'
    GROUP BY cliente_id, producto_id
) AS t;

-- 3.Subquery en la cláusula WHERE: Clientes que compraron productos de Electrónica 
SELECT DISTINCT c.nombre
FROM clientes c
JOIN ventas v ON c.cliente_id = v.cliente_id
WHERE v.producto_id IN (
    SELECT producto_id
    FROM productos
    WHERE categoria = 'Electrónica'
);

-- 4. Con 1 JOIN mostrando cliente_id
SELECT v.cliente_id, SUM(v.cantidad) AS total_compras
FROM ventas v
JOIN productos p ON v.producto_id = p.producto_id
WHERE p.categoria = 'Accesorios'
GROUP BY v.cliente_id;

-- 5. Con 2 JOINs mostrando el nombre del cliente
SELECT c.nombre, p.nombre_producto, SUM(v.cantidad) AS total_comprado
FROM ventas v
JOIN clientes c ON v.cliente_id = c.cliente_id
JOIN productos p ON v.producto_id = p.producto_id
GROUP BY c.nombre, p.nombre_producto;

-- 6. Con Subquery: Precio promedio de productos vendidos
SELECT AVG(precio) AS precio_promedio
FROM productos
WHERE producto_id IN (
    SELECT producto_id
    FROM ventas
);





