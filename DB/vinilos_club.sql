-- Crear la base de datos

SET NAMES 'utf8';
DROP DATABASE IF EXISTS vinilos_club;
CREATE DATABASE IF NOT EXISTS vinilos_club DEFAULT CHARACTER SET utf8;
USE vinilos_club;

CREATE DATABASE vinilos_club;
USE vinilos_club;

-- Tabla: Cooperativistas
CREATE TABLE cooperativistas
(
    numero_cooperativista INT PRIMARY KEY,
    nombre                VARCHAR(100),
    apellido_paterno      VARCHAR(100),
    apellido_materno      VARCHAR(100),
    correo_electronico    VARCHAR(150),
    telefono              VARCHAR(20),
    PRIMARY KEY (numero_cooperativista);
);

-- Tabla: Articulos
CREATE TABLE articulos
(
    numero_articulo       INT PRIMARY KEY,
    numero_cooperativista INT,
    categoria             VARCHAR(100),
    nombre                VARCHAR(100),
    descripcion           VARCHAR(200),
    precio                DECIMAL(10, 2),
    fotografias           VARCHAR(50),
    PRIMARY KEY (numero_articulo)
);

-- Tabla: Inventario
CREATE TABLE inventario
(
    numero_inventario     INT,
    numero_articulo       INT,
    articulos_disponibles INT,
    FOREIGN KEY (numero_articulo) REFERENCES Articulos (numero_articulo)
);

-- Tabla: Ventas
CREATE TABLE ventas
(
    numero_venta       INT,
    numero_articulo    INT,
    articulos_vendidos INT,
    PRIMARY KEY (numero_venta)
);

-- Tabla: Clientes
CREATE TABLE clientes
(
    numero_cliente INT,
    nombre         VARCHAR(50),
    apellido       VARCHAR(50),
    email          varchar(50),
    PRIMARY KEY (numero_cliente)
);



