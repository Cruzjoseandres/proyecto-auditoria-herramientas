-- =============================================================================
-- LABORATORIO DE AUDITORÍA DE BASES DE DATOS — EL BUEN SABER (DATOS EMPRESARIALES REALISTAS)
-- Motor: PostgreSQL 16 | Arquitectura SaaS Multicliente (6 Universidades: UNI-01 a UNI-06)
-- Reproduce fielmente los hallazgos HAL-01 a HAL-09 para verificación y demo en vivo
-- =============================================================================

-- HAL-01 & HAL-03: 4 de 5 cuentas con SUPERUSER (sin RBAC), cuenta compartida de app y excolaborador activo sin caducidad
CREATE USER app_saas_admin WITH SUPERUSER PASSWORD 'lab_app_pass';
CREATE USER soporte_ti WITH SUPERUSER PASSWORD 'lab_soporte123';
CREATE USER dev_exempleado_carlos WITH SUPERUSER PASSWORD 'lab_carlos2025';
CREATE USER demo_guest WITH LOGIN PASSWORD 'guest';

-- HAL-03, HAL-04, HAL-09: Tablas en esquema único public compartido por las 6 universidades
-- SIN Row-Level Security (rowsecurity=f), SIN cifrado en reposo, SIN FOREIGN KEY, SIN CHECK ni índices secundarios
CREATE TABLE universidades (
    id_universidad VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    ciudad VARCHAR(60) NOT NULL,
    nit_institucional VARCHAR(20) NOT NULL,
    plan_saas VARCHAR(30) NOT NULL,
    estado_contrato VARCHAR(20) NOT NULL
);

INSERT INTO universidades (id_universidad, nombre, ciudad, nit_institucional, plan_saas, estado_contrato) VALUES
('UNI-01', 'Universidad del Oriente', 'Santa Cruz', '1028451021', 'Enterprise', 'ACTIVO'),
('UNI-02', 'Universidad Técnica Cruceña', 'Santa Cruz', '1029934018', 'Enterprise', 'ACTIVO'),
('UNI-03', 'Universidad del Valle Sur', 'Cochabamba', '1031120045', 'Profesional', 'ACTIVO'),
('UNI-04', 'Universidad Andina Central', 'La Paz', '1014489022', 'Enterprise', 'ACTIVO'),
('UNI-05', 'Universidad Metropolitana del Este', 'Santa Cruz', '1045582019', 'Profesional', 'ACTIVO'),
('UNI-06', 'Universidad Amazónica de Ciencias', 'Beni', '1052219014', 'Estándar', 'ACTIVO');

-- Tabla estudiantes: PII y contraseñas de portal almacenadas en texto plano sin cifrado ni segregación por esquema
CREATE TABLE estudiantes (
    id_estudiante SERIAL PRIMARY KEY,
    id_universidad VARCHAR(10) NOT NULL,
    nombre_completo VARCHAR(120) NOT NULL,
    ci_documento VARCHAR(30) NOT NULL,
    correo VARCHAR(120) NOT NULL,
    telefono VARCHAR(30) NOT NULL,
    carrera VARCHAR(80) NOT NULL,
    password_portal VARCHAR(60) NOT NULL
);

-- Primeros 7 registros base del expediente + 53 registros empresariales realistas (10 estudiantes por universidad = 60 total)
INSERT INTO estudiantes (id_universidad, nombre_completo, ci_documento, correo, telefono, carrera, password_portal) VALUES
-- UNI-01 (10 estudiantes)
('UNI-01', 'Ana Lucía Rojas Méndez', '8241901-SC', 'ana.rojas@ejemplo-u1.edu', '70011223', 'Ingeniería de Sistemas', 'ana2026'),
('UNI-01', 'Luis Fernando Castro', '7910234-SC', 'luis.castro@ejemplo-u1.edu', '70044556', 'Ingeniería de Sistemas', 'luis1234'),
('UNI-01', 'Carlos Eduardo Vacaflores', '8452109-SC', 'carlos.vacaflores@ejemplo-u1.edu', '70812345', 'Administración de Empresas', 'carlos2026'),
('UNI-01', 'Gabriela Terrazas Justiniano', '9120455-SC', 'gabriela.terrazas@ejemplo-u1.edu', '70945123', 'Contaduría Pública', 'gaby9876'),
('UNI-01', 'Rodrigo Paniagua Saucedo', '8812341-SC', 'rodrigo.paniagua@ejemplo-u1.edu', '71023456', 'Ingeniería Comercial', 'rodri2026'),
('UNI-01', 'Natalia Ortiz Melgar', '9341208-SC', 'natalia.ortiz@ejemplo-u1.edu', '71654321', 'Derecho', 'nati4321'),
('UNI-01', 'Sebastián Añez Hurtado', '8675432-SC', 'sebastian.anez@ejemplo-u1.edu', '72198765', 'Ingeniería de Sistemas', 'sebas2026'),
('UNI-01', 'Mariana Céspedes Roca', '9021876-SC', 'mariana.cespedes@ejemplo-u1.edu', '73112233', 'Psicología', 'mariana01'),
('UNI-01', 'Jorge Andrés Landívar', '8190432-SC', 'jorge.landivar@ejemplo-u1.edu', '74667788', 'Ingeniería Industrial', 'jorge2025'),
('UNI-01', 'Luciana Dorado Salvatierra', '9512340-SC', 'luciana.dorado@ejemplo-u1.edu', '75011229', 'Arquitectura', 'luci2026'),
-- UNI-02 (10 estudiantes)
('UNI-02', 'Camila Paredes Suárez', '6349120-SC', 'camila.p@ejemplo-u2.edu', '71122334', 'Ingeniería de Software', 'camila99'),
('UNI-02', 'Alejandro Ribera Cuéllar', '7745120-SC', 'alejandro.ribera@ejemplo-u2.edu', '71334455', 'Ingeniería de Redes', 'alejo2026'),
('UNI-02', 'Fernanda Banegas Vaca', '8923411-SC', 'fernanda.banegas@ejemplo-u2.edu', '71445566', 'Ingeniería de Software', 'fer12345'),
('UNI-02', 'Mauricio Chávez Pinto', '7632198-SC', 'mauricio.chavez@ejemplo-u2.edu', '71556677', 'Ingeniería Civil', 'mauro2026'),
('UNI-02', 'Daniela Mercado Gutiérrez', '9411223-SC', 'daniela.mercado@ejemplo-u2.edu', '71778899', 'Ingeniería Comercial', 'dani2026'),
('UNI-02', 'Nicolás Serrate Méndez', '8321654-SC', 'nicolas.serrate@ejemplo-u2.edu', '71889900', 'Ingeniería de Sistemas', 'nico9988'),
('UNI-02', 'Paola Andrea Egüez', '8991234-SC', 'paola.eguez@ejemplo-u2.edu', '72001122', 'Contaduría Pública', 'paola2026'),
('UNI-02', 'Esteban Montero Salas', '7451908-SC', 'esteban.montero@ejemplo-u2.edu', '72223344', 'Ingeniería Electrónica', 'esteban77'),
('UNI-02', 'Valentina Pedraza Cruz', '9623412-SC', 'valentina.pedraza@ejemplo-u2.edu', '72445566', 'Diseño Gráfico', 'vale2026'),
('UNI-02', 'Cristian Flores Sandoval', '8112390-SC', 'cristian.flores@ejemplo-u2.edu', '72667788', 'Ingeniería de Sistemas', 'cris2026'),
-- UNI-03 (10 estudiantes)
('UNI-03', 'Diego Armando Morales', '5412890-CB', 'diego.m@ejemplo-u3.edu', '72233445', 'Ingeniería Informática', 'diego2026'),
('UNI-03', 'Adriana Balderrama Torrico', '6512349-CB', 'adriana.balderrama@ejemplo-u3.edu', '70711223', 'Administración de Empresas', 'adri2026'),
('UNI-03', 'Sergio Montaño Arze', '5981234-CB', 'sergio.montano@ejemplo-u3.edu', '70744556', 'Ingeniería Informática', 'sergio123'),
('UNI-03', 'Carla Patricia Claros', '6890123-CB', 'carla.claros@ejemplo-u3.edu', '71722334', 'Economía', 'carla2026'),
('UNI-03', 'Javier Camacho Quiroga', '5321987-CB', 'javier.camacho@ejemplo-u3.edu', '71755667', 'Ingeniería Civil', 'javi2025'),
('UNI-03', 'Mónica Rojas Villarroel', '6445123-CB', 'monica.rojas@ejemplo-u3.edu', '72788990', 'Medicina', 'moni2026'),
('UNI-03', 'Fabián Orellana Zegarra', '7012345-CB', 'fabian.orellana@ejemplo-u3.edu', '73711223', 'Ingeniería de Sistemas', 'fabian88'),
('UNI-03', 'Andrea Sejas Fernández', '6789120-CB', 'andrea.sejas@ejemplo-u3.edu', '74744556', 'Derecho', 'andrea2026'),
('UNI-03', 'Kevin Alcócer Mercado', '7123980-CB', 'kevin.alcocer@ejemplo-u3.edu', '75777889', 'Ingeniería Industrial', 'kevin99'),
('UNI-03', 'Romina Antezana Luján', '6934512-CB', 'romina.antezana@ejemplo-u3.edu', '76700112', 'Bioquímica', 'romi2026'),
-- UNI-04 (10 estudiantes)
('UNI-04', 'Sofía Valdivia Quispe', '4891023-LP', 'sofia.v@ejemplo-u4.edu', '73344556', 'Ingeniería de Sistemas', 'sofia456'),
('UNI-04', 'Álvaro Mamani Condori', '6123450-LP', 'alvaro.mamani@ejemplo-u4.edu', '70511223', 'Ingeniería Electrónica', 'alvaro2026'),
('UNI-04', 'Beatriz Loayza Mendoza', '5891234-LP', 'beatriz.loayza@ejemplo-u4.edu', '70544556', 'Economía', 'bea2026'),
('UNI-04', 'Gerson Choque Apaza', '6712398-LP', 'gerson.choque@ejemplo-u4.edu', '71577889', 'Ingeniería de Sistemas', 'gerson123'),
('UNI-04', 'Claudia Ticona Paredes', '6923411-LP', 'claudia.ticona@ejemplo-u4.edu', '72500112', 'Contaduría Pública', 'clau2026'),
('UNI-04', 'Hugo Ernesto Aramayo', '4987654-LP', 'hugo.aramayo@ejemplo-u4.edu', '73533445', 'Derecho', 'hugo2025'),
('UNI-04', 'Jessica Yujra Flores', '7091234-LP', 'jessica.yujra@ejemplo-u4.edu', '74566778', 'Administración de Empresas', 'jessi99'),
('UNI-04', 'Marco Antonio Tarqui', '6234890-LP', 'marco.tarqui@ejemplo-u4.edu', '75599001', 'Ingeniería Civil', 'marco2026'),
('UNI-04', 'Ximena Pacheco Aliaga', '6845123-LP', 'ximena.pacheco@ejemplo-u4.edu', '76522334', 'Arquitectura', 'xime2026'),
('UNI-04', 'Raúl Fernando Callisaya', '6012399-LP', 'raul.callisaya@ejemplo-u4.edu', '77555667', 'Ingeniería de Sistemas', 'raul2026'),
-- UNI-05 (10 estudiantes)
('UNI-05', 'Mateo Justiniano Roca', '9102345-SC', 'mateo.j@ejemplo-u5.edu', '74455667', 'Ingeniería de Sistemas', 'mateo789'),
('UNI-05', 'Belén Araúz Morales', '9234512-SC', 'belen.arauz@ejemplo-u5.edu', '76011223', 'Marketing y Publicidad', 'belen2026'),
('UNI-05', 'Ignacio Parada Saucedo', '8765123-SC', 'ignacio.parada@ejemplo-u5.edu', '76044556', 'Ingeniería Comercial', 'ignacio123'),
('UNI-05', 'Romina Salces Peinado', '9456123-SC', 'romina.salces@ejemplo-u5.edu', '76377889', 'Ingeniería de Sistemas', 'romi2026'),
('UNI-05', 'Bruno Melgar Ortiz', '8890123-SC', 'bruno.melgar@ejemplo-u5.edu', '76600112', 'Ingeniería Industrial', 'bruno99'),
('UNI-05', 'Camila Vaca Díez', '9567123-SC', 'camila.vacadiez@ejemplo-u5.edu', '77033445', 'Derecho', 'cami2026'),
('UNI-05', 'Eduardo Soruco Zambrana', '8345612-SC', 'eduardo.soruco@ejemplo-u5.edu', '77366778', 'Contaduría Pública', 'edu2026'),
('UNI-05', 'Fiorella Gil Castedo', '9712345-SC', 'fiorella.gil@ejemplo-u5.edu', '77699001', 'Comunicación Social', 'fio2026'),
('UNI-05', 'Leonardo Paz Barba', '8543210-SC', 'leonardo.paz@ejemplo-u5.edu', '78022334', 'Ingeniería de Sistemas', 'leo2026'),
('UNI-05', 'Renata Coimbra Áñez', '9823410-SC', 'renata.coimbra@ejemplo-u5.edu', '78155667', 'Administración de Empresas', 'rena2026'),
-- UNI-06 (10 estudiantes)
('UNI-06', 'Valeria Cuéllar Chávez', '8834129-BN', 'valeria.c@ejemplo-u6.edu', '75566778', 'Ingeniería de Sistemas', 'valeria01'),
('UNI-06', 'Óscar Suárez Vaca', '7543219-BN', 'oscar.suarez@ejemplo-u6.edu', '71188990', 'Agronomía', 'oscar2026'),
('UNI-06', 'Tatiana Rivero Roca', '7891234-BN', 'tatiana.rivero@ejemplo-u6.edu', '72811223', 'Veterinaria', 'tati2026'),
('UNI-06', 'Mauricio Ojopi Mendoza', '7612345-BN', 'mauricio.ojopi@ejemplo-u6.edu', '72844556', 'Ingeniería de Sistemas', 'mau2026'),
('UNI-06', 'Yolanda Guaji Aponte', '7934512-BN', 'yolanda.guaji@ejemplo-u6.edu', '73977889', 'Contaduría Pública', 'yoli2026'),
('UNI-06', 'Humberto Natusch Justiniano', '7412398-BN', 'humberto.natusch@ejemplo-u6.edu', '74900112', 'Derecho', 'humberto26'),
('UNI-06', 'Silvana Limpias Vargas', '8023411-BN', 'silvana.limpias@ejemplo-u6.edu', '76833445', 'Administración de Empresas', 'silva2026'),
('UNI-06', 'Dario Céspedes Moreno', '7723490-BN', 'dario.cespedes@ejemplo-u6.edu', '77466778', 'Ingeniería Civil', 'dario2026'),
('UNI-06', 'Karem Arteaga Cuéllar', '8145678-BN', 'karem.arteaga@ejemplo-u6.edu', '78499001', 'Ingeniería Ambiental', 'karem2026'),
('UNI-06', 'Fabricio Temo Salvatierra', '7865432-BN', 'fabricio.temo@ejemplo-u6.edu', '79222334', 'Ingeniería de Sistemas', 'fabri2026');

-- HAL-09: SIN FOREIGN KEY hacia estudiantes ni universidades, SIN CHECK (nota 0..100), SIN índices secundarios
CREATE TABLE calificaciones (
    id_calificacion SERIAL PRIMARY KEY,
    id_universidad VARCHAR(10),
    id_estudiante INT,
    materia VARCHAR(100),
    nota NUMERIC(6,2),
    gestion VARCHAR(20)
);

-- 120 calificaciones empresariales válidas (2 materias por cada uno de los 60 estudiantes)
INSERT INTO calificaciones (id_universidad, id_estudiante, materia, nota, gestion)
SELECT
    e.id_universidad,
    e.id_estudiante,
    CASE (e.id_estudiante % 6)
        WHEN 1 THEN 'Auditoría de Sistemas'
        WHEN 2 THEN 'Bases de Datos II'
        WHEN 3 THEN 'Ingeniería de Software'
        WHEN 4 THEN 'Redes de Computadoras'
        WHEN 5 THEN 'Seguridad Informática'
        ELSE 'Sistemas Operativos'
    END,
    ROUND((62 + ((e.id_estudiante * 7) % 34))::numeric, 2),
    'II-2026'
FROM estudiantes e
ORDER BY e.id_estudiante;

INSERT INTO calificaciones (id_universidad, id_estudiante, materia, nota, gestion)
SELECT
    e.id_universidad,
    e.id_estudiante,
    CASE (e.id_estudiante % 6)
        WHEN 1 THEN 'Gestión de Proyectos TI'
        WHEN 2 THEN 'Arquitectura de Datos'
        WHEN 3 THEN 'Desarrollo Web Avanzado'
        WHEN 4 THEN 'Administración de Servidores'
        WHEN 5 THEN 'Gobierno de TI (COBIT)'
        ELSE 'Derecho Informático'
    END,
    ROUND((65 + ((e.id_estudiante * 5) % 31))::numeric, 2),
    'II-2026'
FROM estudiantes e
ORDER BY e.id_estudiante;

-- Exactamente las 3 anomalías documentadas en HAL-09 (2 notas fuera de rango 0..100 y 1 registro huérfano sin FK)
INSERT INTO calificaciones (id_universidad, id_estudiante, materia, nota, gestion) VALUES
('UNI-03', 21, 'Redes de Computadoras', 135.00, 'II-2026'),  -- Anomalía sin CHECK (>100)
('UNI-04', 31, 'Seguridad Informática', -10.00, 'II-2026'),  -- Anomalía sin CHECK (<0)
('UNI-05', 9999, 'Sistemas Operativos', 65.00, 'II-2026');   -- Registro huérfano sin FK

-- HAL-09 & HAL-04: Pagos sin FK, sin CHECK de monto positivo, referencia bancaria en texto plano
CREATE TABLE pagos (
    id_pago SERIAL PRIMARY KEY,
    id_universidad VARCHAR(10),
    id_estudiante INT,
    concepto VARCHAR(100),
    monto_bs NUMERIC(10,2),
    nro_cuenta_ref VARCHAR(40),
    fecha_pago DATE
);

-- 60 pagos empresariales válidos (1 matrícula/mensualidad por estudiante con referencia bancaria en claro)
INSERT INTO pagos (id_universidad, id_estudiante, concepto, monto_bs, nro_cuenta_ref, fecha_pago)
SELECT
    e.id_universidad,
    e.id_estudiante,
    CASE WHEN (e.id_estudiante % 2 = 1) THEN 'Matrícula II-2026' ELSE 'Mensualidad Agosto 2026' END,
    CASE WHEN (e.id_estudiante % 2 = 1) THEN 1850.00 ELSE 920.00 END,
    'CTA-LAB-' || LPAD((4000 + e.id_estudiante)::text, 4, '0') || '-' || LPAD(((e.id_estudiante * 137) % 9999)::text, 4, '0'),
    DATE '2026-08-05' + (e.id_estudiante % 25)
FROM estudiantes e
ORDER BY e.id_estudiante;

-- Exactamente la 1 anomalía de pago documentada en HAL-09 (monto negativo y estudiante inexistente 8888)
INSERT INTO pagos (id_universidad, id_estudiante, concepto, monto_bs, nro_cuenta_ref, fecha_pago) VALUES
('UNI-06', 8888, 'Pago sin estudiante válido', -350.00, 'CTA-LAB-4006-0000', '2026-08-15');

-- HAL-08: Mezcla de entornos Dev y QA en la MISMA instancia con copia de datos reales sin enmascarar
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
(2, 'UNI-01', 'Luis Fernando Castro', '7910234-SC', 'luis.castro@ejemplo-u1.edu'),
(11, 'UNI-02', 'Camila Paredes Suárez', '6349120-SC', 'camila.p@ejemplo-u2.edu'),
(21, 'UNI-03', 'Diego Armando Morales', '5412890-CB', 'diego.m@ejemplo-u3.edu'),
(31, 'UNI-04', 'Sofía Valdivia Quispe', '4891023-LP', 'sofia.v@ejemplo-u4.edu'),
(41, 'UNI-05', 'Mateo Justiniano Roca', '9102345-SC', 'mateo.j@ejemplo-u5.edu'),
(51, 'UNI-06', 'Valeria Cuéllar Chávez', '8834129-BN', 'valeria.c@ejemplo-u6.edu');

\connect elbuensaber_dev
CREATE TABLE prueba_migracion_temporal (
    id INT,
    nota_debug TEXT
);
INSERT INTO prueba_migracion_temporal VALUES
(1, 'Pruebas directas en el mismo servidor de producción'),
(2, 'Script temporal de migración sin aprobación de cambio');
