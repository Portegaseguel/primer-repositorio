CREATE DATABASE IF NOT EXISTS abp_ae_1
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE abp_ae_1;

-- Tabla ventas
CREATE TABLE ventas (
  idventa        INT PRIMARY KEY,
  comprador      VARCHAR(30),
  vendedor       VARCHAR(30),
  cantarticulos  INT,
  subtotal       DECIMAL(12,2),
  impuesto       DECIMAL(12,2),
  total          DECIMAL(12,2)
) ENGINE=InnoDB;


SHOW TABLES;
DESCRIBE ventas;

SELECT *
FROM ventas
WHERE cantarticulos > 2;

SELECT idventa, comprador, cantarticulos
FROM ventas
WHERE subtotal < 1000;

SELECT 
  total, impuesto, subtotal, cantarticulos, vendedor, comprador, idventa
FROM ventas
WHERE vendedor = 'SONIA GARRIDO'
  AND total >= 5000;
  
SELECT vendedor, comprador, total
FROM ventas
WHERE comprador = 'LUCAS'
   OR vendedor = 'MARIA';
   
SELECT *
FROM ventas
WHERE idventa IN (2, 5, 6, 9);


-- Datos de prueba para las consultas
INSERT INTO ventas (idventa, comprador, vendedor, cantarticulos, subtotal, impuesto, total) VALUES
  (1, 'LUCAS', 'MARIA', 1,  900.00, 171.00, 1071.00),
  (2, 'ANA',   'SONIA GARRIDO', 3, 5200.00, 988.00, 6188.00),
  (3, 'PEDRO', 'JUAN', 5, 12000.00, 2280.00, 14280.00);

   
  





