CREATE DATABASE ud6_tienda_juguetes CHARACTER SET utf8mb4 COLLATE utf8mb4_es_0900_as_cs;
USE ud6_tienda_juguetes;

CREATE TABLE proveedor (
    cod_prov VARCHAR(5) PRIMARY KEY,
    nombre_prov VARCHAR(50),
    cod_postal VARCHAR(5)
);

CREATE TABLE producto (
    ref_prod VARCHAR(5) PRIMARY KEY,
    nombre_prod VARCHAR(50),
    precio DECIMAL(6,2)
);

CREATE TABLE pedido (
    num_ped INT PRIMARY KEY,
    fecha DATE,
    cod_prov VARCHAR(5),
    FOREIGN KEY (cod_prov) REFERENCES proveedor(cod_prov)
);

CREATE TABLE detalle_pedido (
    num_ped INT,
    ref_prod VARCHAR(5),
    cantidad INT,
    PRIMARY KEY (num_ped, ref_prod),
    FOREIGN KEY (num_ped) REFERENCES pedido(num_ped),
    FOREIGN KEY (ref_prod) REFERENCES producto(ref_prod)
);


INSERT INTO proveedor VALUES
('BA843', 'CARMELO DIAZ, S.L.', '6004'),
('MA280', 'TOYPLAY, S.A.', '28005'),
('SE391', 'ARTEAND, S.L.', '41400'),
('TO342', 'JUGUETOS, S.A.', '45600');


INSERT INTO producto VALUES
('AFK11', 'AVION FK20', 31.75),
('BB75', 'BOLA BOOM', 22.20),
('HM12', 'HOOP MUSICAL', 12.80),
('NPP10', 'NAIPES PETER PARKER', 3.00),
('P3R20', 'PATINETE 3 RUEDAS', 22.50),
('PM30', 'PELUCHE MAYA', 15.00),
('PT50', 'PETER PAN', 25.00);


INSERT INTO pedido VALUES
(1, '2013-06-10', 'TO342'),
(2, '2013-06-10', 'MA280'),
(3, '2013-06-12', 'BA843'),
(4, '2013-06-14', 'TO342'),
(5, '2013-06-14', 'MA280');


INSERT INTO detalle_pedido VALUES
(1, 'AFK11', 12),
(1, 'NPP10', 10),
(2, 'P3R20', 15),
(3, 'HM12', 10),
(3, 'P3R20', 10),
(3, 'PM30', 20),
(4, 'AFK11', 30),
(4, 'BB75', 12),
(5, 'BB75', 5),
(5, 'NPP10', 3),
(5, 'P3R20', 18);