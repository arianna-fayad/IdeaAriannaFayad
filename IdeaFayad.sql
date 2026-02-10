
/* ============================================================
   GOODRECORDS - Base de Datos Tienda de Música
   Script de creación completo
   Motor: MySQL 8+
   ============================================================ */

-- ============================================================
-- CREAR BASE DE DATOS
-- ============================================================

DROP DATABASE IF EXISTS goodrecords;

CREATE DATABASE goodrecords
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE goodrecords;


-- ============================================================
-- TABLA: CLIENTE
-- ============================================================

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    dni VARCHAR(100) NOT NULL,
    email VARCHAR(150),

    UNIQUE (dni),
    UNIQUE (email)
) ENGINE=InnoDB;


-- ============================================================
-- TABLA: ARTISTA
-- ============================================================

CREATE TABLE artista (
    id_artista INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,

    UNIQUE (nombre)
) ENGINE=InnoDB;


-- ============================================================
-- TABLA: GENERO
-- ============================================================

CREATE TABLE genero (
    id_genero INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,

    UNIQUE (nombre)
) ENGINE=InnoDB;


-- ============================================================
-- TABLA: FORMATO
-- ============================================================

CREATE TABLE formato (
    id_formato INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,

    UNIQUE (nombre)
) ENGINE=InnoDB;


-- ============================================================
-- TABLA: PRODUCTO
-- Cada producto pertenece a:
-- 1 artista
-- 1 género
-- 1 formato
-- ============================================================

CREATE TABLE producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,

    id_artista INT NOT NULL,
    id_genero INT NOT NULL,
    id_formato INT NOT NULL,

    INDEX (id_artista),
    INDEX (id_genero),
    INDEX (id_formato),

    CONSTRAINT fk_producto_artista
        FOREIGN KEY (id_artista)
        REFERENCES artista(id_artista)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_producto_genero
        FOREIGN KEY (id_genero)
        REFERENCES genero(id_genero)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_producto_formato
        FOREIGN KEY (id_formato)
        REFERENCES formato(id_formato)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ============================================================
-- TABLA: FACTURA
-- ============================================================

CREATE TABLE factura (
    id_factura INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    total DECIMAL(10,2) NOT NULL,

    id_cliente INT NOT NULL,

    INDEX (id_cliente),

    CONSTRAINT fk_factura_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ============================================================
-- TABLA: DETALLE_FACTURA
-- Relación N:M entre factura y producto
-- PK compuesta
-- ============================================================

CREATE TABLE detalle_fac_
