-- CREACION TABLAS

CREATE TABLE usuarios (
    id_usuario SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    correo VARCHAR(100),
    contrasena VARCHAR(100)
);

CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    precio NUMERIC(12,2),
    stock INT
);

CREATE TABLE compras (
    id_compra SERIAL PRIMARY KEY,
    id_usuario INT,
    fecha_compra DATE,
    subtotal NUMERIC(12,2),
    iva NUMERIC(12,2),
    total NUMERIC(12,2),
    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
);

CREATE TABLE detalle_compra (
    id_detalle SERIAL PRIMARY KEY,
    id_compra INT,
    id_producto INT,
    cantidad INT,
    precio_unitario NUMERIC(12,2),
    FOREIGN KEY (id_compra)
    REFERENCES compras(id_compra),
    FOREIGN KEY (id_producto)
    REFERENCES productos(id_producto)
);

-- INSERT USUARIOS

INSERT INTO usuarios (nombre, correo, contrasena)
VALUES
('Paola Aguayo', 'pao@gmail.com', '1234'),
('Fabian Rojas', 'fabi@gmail.com', 'abcd'),
('Camila Soto', 'camila@gmail.com', '5678'),
('Javier Torres', 'javier@gmail.com', '1111'),
('Daniela Perez', 'daniela@gmail.com', '2222');

-- INSERT PRODUCTOS

INSERT INTO productos (nombre, precio, stock)
VALUES
('Notebook Lenovo', 650000.00, 8),
('Mouse Gamer', 25000.00, 4),
('Teclado Mecanico', 55000.00, 5),
('Monitor Samsung', 180000.00, 10),
('Audifonos Bluetooth', 45000.00, 3);

-- INSERT COMPRAS

INSERT INTO compras (id_usuario, fecha_compra, subtotal, iva, total)
VALUES
(1, '2025-11-05', 700000.00, 133000.00, 833000.00),
(2, '2025-11-10', 25000.00, 4750.00, 29750.00),
(1, '2025-11-12', 45000.00, 8550.00, 53550.00),
(3, '2025-10-20', 180000.00, 34200.00, 214200.00),
(1, '2025-11-18', 55000.00, 10450.00, 65450.00);

-- INSERT DETALLE COMPRA

INSERT INTO detalle_compra (id_compra, id_producto, cantidad, precio_unitario)
VALUES
(1, 1, 1, 650000.00),
(1, 2, 2, 25000.00),
(2, 2, 1, 25000.00),
(3, 5, 1, 45000.00),
(4, 4, 1, 180000.00),
(5, 3, 1, 55000.00);

-- 1 ACTUALIZAR PRECIOS (-20%)

UPDATE productos
SET precio = precio * 0.8;

-- 2 PRODUCTOS STOCK CRITICO

SELECT *
FROM productos
WHERE stock <= 5;

-- 3 SIMULAR COMPRA

SELECT
SUM(precio_unitario * cantidad) AS subtotal,
SUM(precio_unitario * cantidad) * 0.19 AS iva,
SUM(precio_unitario * cantidad) * 1.19 AS total
FROM detalle_compra
WHERE id_compra = 1;

-- 4 TOTAL VENTAS NOVIEMBRE 2025

SELECT SUM(total) AS total_ventas_noviembre
FROM compras
WHERE fecha_compra BETWEEN '2025-11-01' AND '2025-11-30';

-- 5 USUARIO CON MAS COMPRAS

SELECT u.nombre, COUNT(c.id_compra) AS cantidad_compras
FROM usuarios u
INNER JOIN compras c
ON u.id_usuario = c.id_usuario
WHERE EXTRACT(YEAR FROM c.fecha_compra) = 2025
GROUP BY u.nombre
ORDER BY cantidad_compras DESC;