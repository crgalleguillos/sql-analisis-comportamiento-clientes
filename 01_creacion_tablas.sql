-- ============================================
-- Proyecto: SQL Análisis de Comportamiento de Clientes
-- Archivo: 01_creacion_tablas.sql
-- ============================================

-- Tabla de clientes
CREATE TABLE clientes (
    cliente_id INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100),
    fecha_registro DATE NOT NULL
);

-- Tabla de productos
CREATE TABLE productos (
    producto_id INT PRIMARY KEY,
    nombre_producto VARCHAR(150) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL
);

-- Tabla de órdenes
CREATE TABLE ordenes (
    orden_id INT PRIMARY KEY,
    cliente_id INT NOT NULL,
    fecha_orden DATE NOT NULL,
    canal VARCHAR(50) NOT NULL,
    estado VARCHAR(50) NOT NULL,
    CONSTRAINT fk_cliente
        FOREIGN KEY (cliente_id)
        REFERENCES clientes(cliente_id)
);

-- Tabla de detalle de órdenes
CREATE TABLE detalle_orden (
    detalle_id INT PRIMARY KEY,
    orden_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    CONSTRAINT fk_orden
        FOREIGN KEY (orden_id)
        REFERENCES ordenes(orden_id),
    CONSTRAINT fk_producto
        FOREIGN KEY (producto_id)
        REFERENCES productos(producto_id)
);