-- =============================================================================
-- LABORATORIO DE AUDITORÍA DE BASES DE DATOS — EL BUEN SABER (DATOS SINTÉTICOS)
-- Simula las deficiencias técnicas planificadas (R-01 a R-09) para pruebas reales
-- =============================================================================

-- R-03 & R-01: Cuentas compartidas con SUPERUSER (sin RBAC) y cuenta de excolaborador activa
CREATE USER app_saas_admin WITH SUPERUSER PASSWORD 'lab_app_pass';
CREATE USER soporte_ti WITH SUPERUSER PASSWORD 'lab_soporte123';
CREATE USER dev_exempleado_carlos WITH SUPERUSER PASSWORD 'lab_carlos2025';
CREATE USER demo_guest WITH LOGIN PASSWORD 'guest';

-- R-03, R-04, R-09: Tablas en esquema public compartido por las 6 universidades
-- SIN Row-Level Security, SIN cifrado de datos sensibles, SIN FK ni CHECK ni borrado lógico
CREATE TABLE universidades (
    id_universidad VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    ciudad VARCHAR(60) NOT NULL,
    estado_contrato VARCHAR(20) NOT NULL
);

INSERT INTO universidades VALUES
('UNI-01', 'Universidad del Oriente', 'Santa Cruz', 'ACTIVO'),
('UNI-02', 'Universidad Técnica Cruceña', 'Santa Cruz', 'ACTIVO'),
('UNI-03', 'Universidad del Valle Sur', 'Cochabamba', 'ACTIVO'),
('UNI-04', 'Universidad Andina Central', 'La Paz', 'ACTIVO'),
('UNI-05', 'Universidad Metropolitana del Este', 'Santa Cruz', 'ACTIVO'),
('UNI-06', 'Universidad Amazónica de Ciencias', 'Beni', 'ACTIVO');

-- Tabla sin segregación por esquema ni cifrado en reposo (CI, correo y teléfono en texto plano)
CREATE TABLE estudiantes (
    id_estudiante SERIAL PRIMARY KEY,
    id_universidad VARCHAR(10) NOT NULL,
    nombre_completo VARCHAR(120) NOT NULL,
    ci_documento VARCHAR(30) NOT NULL,
    correo VARCHAR(120) NOT NULL,
    telefono VARCHAR(30) NOT NULL,
    password_portal VARCHAR(60) NOT NULL
);

INSERT INTO estudiantes (id_universidad, nombre_completo, ci_documento, correo, telefono, password_portal) VALUES
('UNI-01', 'Ana Lucía Rojas Méndez', '8241901-SC', 'ana.rojas@ejemplo-u1.edu', '70011223', 'ana2026'),
('UNI-01', 'Luis Fernando Castro', '7910234-SC', 'luis.castro@ejemplo-u1.edu', '70044556', 'luis1234'),
('UNI-02', 'Camila Paredes Suárez', '6349120-SC', 'camila.p@ejemplo-u2.edu', '71122334', 'camila99'),
('UNI-03', 'Diego Armando Morales', '5412890-CB', 'diego.m@ejemplo-u3.edu', '72233445', 'diego2026'),
('UNI-04', 'Sofía Valdivia Quispe', '4891023-LP', 'sofia.v@ejemplo-u4.edu', '73344556', 'sofia456'),
('UNI-05', 'Mateo Justiniano Roca', '9102345-SC', 'mateo.j@ejemplo-u5.edu', '74455667', 'mateo789'),
('UNI-06', 'Valeria Cuéllar Chávez', '8834129-BN', 'valeria.c@ejemplo-u6.edu', '75566778', 'valeria01');

-- R-09: SIN FOREIGN KEY hacia estudiantes ni universidades, SIN CHECK (nota 0..100), SIN índices
CREATE TABLE calificaciones (
    id_calificacion SERIAL PRIMARY KEY,
    id_universidad VARCHAR(10),
    id_estudiante INT,
    materia VARCHAR(100),
    nota NUMERIC(6,2),
    gestion VARCHAR(20)
);

INSERT INTO calificaciones (id_universidad, id_estudiante, materia, nota, gestion) VALUES
('UNI-01', 1, 'Auditoría de Sistemas', 88.50, 'II-2026'),
('UNI-01', 2, 'Bases de Datos II', 74.00, 'II-2026'),
('UNI-02', 3, 'Ingeniería de Software', 91.00, 'II-2026'),
('UNI-03', 4, 'Redes de Computadoras', 135.00, 'II-2026'),  -- Anomalía sin CHECK (>100)
('UNI-04', 5, 'Seguridad Informática', -10.00, 'II-2026'),  -- Anomalía sin CHECK (<0)
('UNI-05', 9999, 'Sistemas Operativos', 65.00, 'II-2026');  -- Registro huérfano sin FK

-- R-09 & R-04: Pagos sin FK, sin CHECK de monto positivo, referencia bancaria en texto plano
CREATE TABLE pagos (
    id_pago SERIAL PRIMARY KEY,
    id_universidad VARCHAR(10),
    id_estudiante INT,
    concepto VARCHAR(100),
    monto_bs NUMERIC(10,2),
    nro_cuenta_ref VARCHAR(40),
    fecha_pago DATE
);

INSERT INTO pagos (id_universidad, id_estudiante, concepto, monto_bs, nro_cuenta_ref, fecha_pago) VALUES
('UNI-01', 1, 'Matrícula II-2026', 1850.00, 'CTA-LAB-4001-9981', '2026-08-10'),
('UNI-02', 3, 'Mensualidad Agosto', 920.00, 'CTA-LAB-4002-7742', '2026-08-12'),
('UNI-06', 8888, 'Pago sin estudiante válido', -350.00, 'CTA-LAB-4006-0000', '2026-08-15');

-- R-08: Mezcla de entornos Dev y QA en la MISMA instancia con datos sin enmascarar
CREATE DATABASE elbuensaber_qa;
CREATE DATABASE elbuensaber_dev;

\connect elbuensaber_qa
CREATE TABLE estudiantes_copia_prod (
    id_estudiante INT,
    id_universidad VARCHAR(10),
    nombre_completo VARCHAR(120),
    ci_documento VARCHAR(30),
    correo VARCHAR(120)
);
INSERT INTO estudiantes_copia_prod VALUES
(1, 'UNI-01', 'Ana Lucía Rojas Méndez', '8241901-SC', 'ana.rojas@ejemplo-u1.edu'),
(3, 'UNI-02', 'Camila Paredes Suárez', '6349120-SC', 'camila.p@ejemplo-u2.edu');

\connect elbuensaber_dev
CREATE TABLE prueba_migracion_temporal (
    id INT,
    nota_debug TEXT
);
INSERT INTO prueba_migracion_temporal VALUES (1, 'Pruebas directas en el mismo servidor de producción');
