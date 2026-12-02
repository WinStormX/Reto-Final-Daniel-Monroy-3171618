-- Migración 002: entidad principal del dominio Ferretería.
-- Catálogo de productos con datos sintéticos, sin dependencia de libros.

CREATE TABLE productos (
    id        SERIAL PRIMARY KEY,
    codigo    VARCHAR(20)   NOT NULL UNIQUE,
    nombre    VARCHAR(120)  NOT NULL,
    categoria VARCHAR(60)   NOT NULL,
    precio    NUMERIC(12,2) NOT NULL CHECK (precio >= 0),
    stock     INTEGER       NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

INSERT INTO productos (codigo, nombre, categoria, precio, stock) VALUES
    ('FER-001', 'Martillo de acero 16 oz', 'Herramienta manual', 45900.00, 35),
    ('FER-002', 'Taladro percutor 650 W', 'Herramienta eléctrica', 289900.00, 12),
    ('FER-003', 'Caja de tornillos 1/4 x 2 pulgadas', 'Fijaciones', 18900.00, 80),
    ('FER-004', 'Cinta métrica 5 metros', 'Medición', 12500.00, 50),
    ('FER-005', 'Guantes de seguridad industrial', 'Protección personal', 9800.00, 120),
    ('FER-006', 'Pintura anticorrosiva 1 galón', 'Pinturas', 76500.00, 18);
