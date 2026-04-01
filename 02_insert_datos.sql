-- ============================================
-- Proyecto: SQL Análisis de Comportamiento de Clientes
-- Archivo: 02_insert_datos.sql
-- ============================================

-- =====================
-- 1. CLIENTES
-- =====================
INSERT INTO clientes (cliente_id, nombre, ciudad, fecha_registro) VALUES
(1, 'Ana López', 'Santiago', '2024-01-15'),
(2, 'Carlos Pérez', 'Valparaíso', '2024-02-10'),
(3, 'María González', 'Concepción', '2024-02-25'),
(4, 'Javier Morales', 'La Serena', '2024-03-05'),
(5, 'Camila Rojas', 'Santiago', '2024-03-18'),
(6, 'Felipe Sánchez', 'Temuco', '2024-04-02'),
(7, 'Daniela Torres', 'Antofagasta', '2024-04-20'),
(8, 'Sebastián Fuentes', 'Puerto Montt', '2024-05-08'),
(9, 'Valentina Castro', 'Santiago', '2024-05-15'),
(10, 'Tomás Herrera', 'Rancagua', '2024-06-01');

-- =====================
-- 2. PRODUCTOS
-- =====================
INSERT INTO productos (producto_id, nombre_producto, categoria, precio) VALUES
(1, 'Mouse Inalámbrico', 'Tecnología', 15990.00),
(2, 'Teclado Mecánico', 'Tecnología', 45990.00),
(3, 'Audífonos Bluetooth', 'Tecnología', 29990.00),
(4, 'Botella Térmica', 'Hogar', 12990.00),
(5, 'Lámpara de Escritorio', 'Hogar', 24990.00),
(6, 'Mochila Urbana', 'Accesorios', 34990.00),
(7, 'Cuaderno Ejecutivo', 'Oficina', 8990.00),
(8, 'Silla Ergonómica', 'Oficina', 89990.00),
(9, 'Polera Deportiva', 'Ropa', 14990.00),
(10, 'Zapatillas Running', 'Ropa', 59990.00);

-- =====================
-- 3. ORDENES
-- =====================
INSERT INTO ordenes (orden_id, cliente_id, fecha_orden, canal, estado) VALUES
(1, 1, '2024-06-10', 'web', 'completada'),
(2, 2, '2024-06-12', 'app', 'completada'),
(3, 3, '2024-06-15', 'web', 'completada'),
(4, 1, '2024-07-01', 'app', 'completada'),
(5, 4, '2024-07-03', 'web', 'cancelada'),
(6, 5, '2024-07-08', 'app', 'completada'),
(7, 6, '2024-07-10', 'web', 'completada'),
(8, 7, '2024-07-15', 'app', 'completada'),
(9, 8, '2024-08-01', 'web', 'completada'),
(10, 9, '2024-08-05', 'app', 'completada'),
(11, 10, '2024-08-08', 'web', 'completada'),
(12, 3, '2024-08-12', 'app', 'completada'),
(13, 5, '2024-08-20', 'web', 'completada'),
(14, 2, '2024-09-01', 'app', 'completada'),
(15, 9, '2024-09-03', 'web', 'completada');

-- =====================
-- 4. DETALLE_ORDEN
-- =====================
INSERT INTO detalle_orden (detalle_id, orden_id, producto_id, cantidad) VALUES
(1, 1, 1, 1),
(2, 1, 7, 2),

(3, 2, 2, 1),
(4, 2, 3, 1),

(5, 3, 4, 2),
(6, 3, 5, 1),

(7, 4, 10, 1),
(8, 4, 9, 2),

(9, 5, 8, 1),

(10, 6, 6, 1),
(11, 6, 7, 3),

(12, 7, 3, 1),
(13, 7, 1, 1),

(14, 8, 5, 1),
(15, 8, 4, 1),

(16, 9, 8, 1),
(17, 9, 7, 2),

(18, 10, 9, 2),
(19, 10, 10, 1),

(20, 11, 2, 1),

(21, 12, 6, 1),
(22, 12, 4, 1),

(23, 13, 1, 2),

(24, 14, 3, 2),

(25, 15, 5, 1),
(26, 15, 7, 1);

