-- =============================================================
-- SIAT - Base de datos de prueba
-- Ejecutar como superusuario o usuario con permisos CREATE
-- psql -U postgres -f 01_crear_bd_prueba.sql
-- =============================================================

-- Crear base de datos (ejecutar como superusuario)
-- DROP DATABASE IF EXISTS siat_prueba;
-- CREATE DATABASE siat_prueba OWNER postgres;
-- \c siat_prueba

-- =============================================================
-- TABLAS
-- =============================================================

DROP TABLE IF EXISTS declaraciones CASCADE;
DROP TABLE IF EXISTS contribuyentes CASCADE;
DROP TABLE IF EXISTS actividades_economicas CASCADE;

CREATE TABLE actividades_economicas (
    codigo      VARCHAR(6)   PRIMARY KEY,
    descripcion VARCHAR(120) NOT NULL,
    sector      VARCHAR(40)  NOT NULL
);

CREATE TABLE contribuyentes (
    nit             BIGINT       PRIMARY KEY,
    razon_social    VARCHAR(120) NOT NULL,
    tipo            VARCHAR(20)  NOT NULL CHECK (tipo IN ('EMPRESA','PERSONA')),
    codigo_actividad VARCHAR(6)  REFERENCES actividades_economicas(codigo),
    departamento    VARCHAR(20)  NOT NULL,
    fecha_registro  DATE         NOT NULL,
    activo          BOOLEAN      DEFAULT TRUE
);

CREATE TABLE declaraciones (
    id              SERIAL       PRIMARY KEY,
    nit             BIGINT       NOT NULL REFERENCES contribuyentes(nit),
    periodo         VARCHAR(6)   NOT NULL,  -- YYYYMM
    gestion         SMALLINT     NOT NULL,
    impuesto        VARCHAR(10)  NOT NULL CHECK (impuesto IN ('IVA','IT','IUE','RC-IVA')),
    monto_declarado NUMERIC(14,2),          -- nullable: permite datos faltantes (lab calidad)
    monto_pagado    NUMERIC(14,2),          -- nullable: permite datos faltantes (lab calidad)
    fecha_presentacion DATE,
    estado          VARCHAR(15)  NOT NULL CHECK (estado IN ('PRESENTADA','OMISA','RECTIFICADA','ANULADA')),
    observacion     TEXT
);

-- =============================================================
-- ÍNDICES (buenas prácticas que se usan en el curso)
-- =============================================================
CREATE INDEX idx_decl_nit        ON declaraciones(nit);
CREATE INDEX idx_decl_gestion    ON declaraciones(gestion, periodo);
CREATE INDEX idx_decl_estado     ON declaraciones(estado);
CREATE INDEX idx_contrib_activ   ON contribuyentes(codigo_actividad);

-- =============================================================
-- DATOS: actividades económicas
-- =============================================================
INSERT INTO actividades_economicas VALUES
  ('G4711','Venta al por menor en almacenes no especializados','COMERCIO'),
  ('G4610','Venta al por mayor de materias primas','COMERCIO'),
  ('C1011','Elaboración y conservación de carne','INDUSTRIA'),
  ('C1081','Elaboración de azúcar','INDUSTRIA'),
  ('F4100','Construcción de edificios','CONSTRUCCION'),
  ('H4923','Transporte de carga por carretera','TRANSPORTE'),
  ('I5510','Actividades de alojamiento para visitas','TURISMO'),
  ('I5610','Restaurantes y puestos de comida','TURISMO'),
  ('J6201','Actividades de programación informática','TECNOLOGIA'),
  ('K6411','Actividades de banca central','FINANCIERO');

-- =============================================================
-- DATOS: contribuyentes (100 registros)
-- =============================================================
INSERT INTO contribuyentes (nit, razon_social, tipo, codigo_actividad, departamento, fecha_registro) VALUES
(1023456789,'DISTRIBUIDORA NORTE SRL','EMPRESA','G4711','LA PAZ','2010-03-15'),
(1034567890,'COMERCIAL EL CONDOR SA','EMPRESA','G4610','SANTA CRUZ','2008-07-22'),
(1045678901,'FRIGORIFICO LOS ANDES','EMPRESA','C1011','COCHABAMBA','2012-01-10'),
(1056789012,'AZUCARERA DEL ORIENTE SA','EMPRESA','C1081','SANTA CRUZ','2005-05-30'),
(1067890123,'CONSTRUCTORA ILLIMANI SRL','EMPRESA','F4100','LA PAZ','2015-08-19'),
(1078901234,'TRANSPORTES TIWANAKU','EMPRESA','H4923','LA PAZ','2011-02-28'),
(1089012345,'HOTEL GLAMOUR LTDA','EMPRESA','I5510','SANTA CRUZ','2013-06-14'),
(1090123456,'RESTAURANTE EL BUEN SABOR','PERSONA','I5610','COCHABAMBA','2018-11-03'),
(1101234567,'SOFTBOLIVIA TECH SRL','EMPRESA','J6201','LA PAZ','2019-03-20'),
(1112345678,'BANCO PRODUCTIVO SA','EMPRESA','K6411','LA PAZ','2000-01-05'),
(1123456789,'IMPORTADORA GARCIA HNOS','EMPRESA','G4711','ORURO','2009-04-17'),
(1134567890,'FERRETERIA LA UNION','PERSONA','G4711','LA PAZ','2016-09-08'),
(1145678901,'MOLINO ANDINO SRL','EMPRESA','C1011','COCHABAMBA','2007-12-01'),
(1156789012,'CONSTRUCTORA SAJAMA','EMPRESA','F4100','ORURO','2014-03-25'),
(1167890123,'TRANSPORTES CHIQUITANIA','EMPRESA','H4923','SANTA CRUZ','2010-07-11'),
(1178901234,'HOSTAL COPACABANA','PERSONA','I5510','LA PAZ','2017-05-02'),
(1189012345,'PIZZERIA DON PEPE','PERSONA','I5610','LA PAZ','2020-01-15'),
(1190123456,'DATASYSTEMS BOLIVIA','EMPRESA','J6201','COCHABAMBA','2018-08-29'),
(1201234567,'FINANCIERA PROGRESO SA','EMPRESA','K6411','SANTA CRUZ','2003-10-14'),
(1212345678,'SUPERMERCADO FAMILIAR','EMPRESA','G4711','TARIJA','2011-06-30'),
(1223456789,'AGRO EXPORTADORA BENI','EMPRESA','G4610','BENI','2006-02-19'),
(1234567890,'LACTEOS DEL ALTIPLANO SRL','EMPRESA','C1011','LA PAZ','2013-09-07'),
(1245678901,'INGENIO SUCRE SA','EMPRESA','C1081','CHUQUISACA','2004-11-23'),
(1256789012,'EDIFICACIONES POTOSI SRL','EMPRESA','F4100','POTOSI','2016-04-16'),
(1267890123,'FLOTA YUNGAS SA','EMPRESA','H4923','LA PAZ','2008-08-05'),
(1278901234,'RESORT LAGO TITICACA','EMPRESA','I5510','LA PAZ','2015-12-20'),
(1289012345,'CAFE CULTURAL SOPOCACHI','PERSONA','I5610','LA PAZ','2019-07-14'),
(1290123456,'DEVTECH SOLUTIONS','EMPRESA','J6201','LA PAZ','2020-05-08'),
(1301234567,'CAJA DE AHORRO NORTE','EMPRESA','K6411','LA PAZ','2001-03-27'),
(1312345678,'MINI MARKET LOS LEONES','PERSONA','G4711','COCHABAMBA','2017-10-19'),
(1323456789,'COMERCIAL SANTA ANA','EMPRESA','G4610','SANTA CRUZ','2009-01-12'),
(1334567890,'EMBUTIDOS LA PAZ SRL','EMPRESA','C1011','LA PAZ','2012-06-04'),
(1345678901,'CONSTRUCTORA DEL SUR','EMPRESA','F4100','TARIJA','2015-02-17'),
(1356789012,'EXPRESS CARGO BOLIVIA','EMPRESA','H4923','COCHABAMBA','2011-09-28'),
(1367890123,'APART HOTEL IRPAVI','EMPRESA','I5510','LA PAZ','2016-03-09'),
(1378901234,'COMEDOR UNIVERSITARIO','PERSONA','I5610','COCHABAMBA','2021-02-03'),
(1389012345,'NETSOLUTIONS LTDA','EMPRESA','J6201','SANTA CRUZ','2017-11-15'),
(1390123456,'BANCO REGIONAL SUR','EMPRESA','K6411','TARIJA','2002-07-31'),
(1401234567,'TIENDA NATURISTA VERDE','PERSONA','G4711','LA PAZ','2018-04-22'),
(1412345678,'EXPORTADORA CAFE ORO','EMPRESA','G4610','CARANAVI','2007-08-16'),
(1423456789,'FABRICA TEXTIL ANDINA','EMPRESA','C1011','ORURO','2010-11-07'),
(1434567890,'CONSTRUCTORA ILLIMANI 2','EMPRESA','F4100','LA PAZ','2014-07-03'),
(1445678901,'TRANSPORTE ESCOLAR ABC','PERSONA','H4923','LA PAZ','2019-01-28'),
(1456789012,'HOSTAL COLONIAL','PERSONA','I5510','SUCRE','2016-05-14'),
(1467890123,'BURGER FAST FOOD','EMPRESA','I5610','SANTA CRUZ','2020-09-01'),
(1478901234,'AGENCIA DIGITAL WEB','PERSONA','J6201','LA PAZ','2021-06-17'),
(1489012345,'COOPERATIVA AHORRO FE','EMPRESA','K6411','COCHABAMBA','2005-04-09'),
(1490123456,'FARMACIA SAN JUAN','PERSONA','G4711','LA PAZ','2014-10-25'),
(1501234567,'IMPORTADORA TECH PARTS','EMPRESA','G4610','SANTA CRUZ','2012-03-13'),
(1512345678,'PROCESADORA QUINUA SA','EMPRESA','C1011','ORURO','2015-07-29'),
(1523456789,'EMPRESA CONSTRUCTORA LH','EMPRESA','F4100','COCHABAMBA','2013-11-18'),
(1534567890,'LOGISTICA ANDINA SRL','EMPRESA','H4923','LA PAZ','2009-05-06'),
(1545678901,'ECO LODGE RURRENABAQUE','EMPRESA','I5510','BENI','2016-08-23'),
(1556789012,'SUSHI & WOKS BOLIVIA','PERSONA','I5610','LA PAZ','2020-12-10'),
(1567890123,'CLOUDBOLIVIA SISTEMAS','EMPRESA','J6201','LA PAZ','2019-09-04'),
(1578901234,'MUTUALISTA PROGRESO','EMPRESA','K6411','SANTA CRUZ','2004-02-20'),
(1589012345,'BODEGA EL CARMELO','PERSONA','G4711','TARIJA','2015-05-11'),
(1590123456,'AGRO SUR EXPORTACIONES','EMPRESA','G4610','TARIJA','2008-10-07'),
(1601234567,'AVICOLA SANTA RITA SRL','EMPRESA','C1011','SANTA CRUZ','2011-04-14'),
(1612345678,'CONSTRUCTORA POTOSI SRL','EMPRESA','F4100','POTOSI','2017-01-26'),
(1623456789,'TAXI EJECUTIVO ELITE','PERSONA','H4923','LA PAZ','2018-07-08'),
(1634567890,'HOTEL BOUTIQUE CENTRAL','EMPRESA','I5510','COCHABAMBA','2014-09-30'),
(1645678901,'PANADERIA LA MEJOR','PERSONA','I5610','ORURO','2019-04-16'),
(1656789012,'APLICACIONES MOVILES BO','EMPRESA','J6201','LA PAZ','2020-02-27'),
(1667890123,'FONDO FINANCIERO NORTE','EMPRESA','K6411','LA PAZ','2003-08-12'),
(1678901234,'DISTRIBUIDORA ORURO','EMPRESA','G4711','ORURO','2010-12-03'),
(1689012345,'COMERCIO INTERNACIONAL','EMPRESA','G4610','LA PAZ','2006-06-19'),
(1690123456,'LACTEOS SAJAMA SRL','EMPRESA','C1011','ORURO','2013-02-08'),
(1701234567,'EMPRESA CIVIL OBRAS','EMPRESA','F4100','SANTA CRUZ','2015-10-22'),
(1712345678,'CORREO Y ENCOMIENDAS','EMPRESA','H4923','LA PAZ','2008-03-17'),
(1723456789,'CAMPING Y TREKKING BO','PERSONA','I5510','LA PAZ','2017-07-05'),
(1734567890,'HELADERIA POLAR','PERSONA','I5610','LA PAZ','2021-03-19'),
(1745678901,'STARTUP FINTECH ALTIPLANO','EMPRESA','J6201','LA PAZ','2022-01-10'),
(1756789012,'LEASING FINANCIERO SA','EMPRESA','K6411','SANTA CRUZ','2002-11-28'),
(1767890123,'MINIMARKET 24 HORAS','PERSONA','G4711','COCHABAMBA','2016-06-13'),
(1778901234,'QUINUA EXPORT PREMIUM','EMPRESA','G4610','ORURO','2009-09-24'),
(1789012345,'EMBUTIDOS ARTESANALES','PERSONA','C1011','COCHABAMBA','2018-01-31'),
(1790123456,'OBRAS Y PROYECTOS SA','EMPRESA','F4100','LA PAZ','2012-08-06'),
(1801234567,'MOTOTAXI SERVICIOS','PERSONA','H4923','COCHABAMBA','2019-10-14'),
(1812345678,'CABAÑAS DEL BOSQUE','PERSONA','I5510','SANTA CRUZ','2018-04-01'),
(1823456789,'CHIFA HONG KONG','PERSONA','I5610','SANTA CRUZ','2020-07-22'),
(1834567890,'CONSULTORA IT BOLIVIA','EMPRESA','J6201','COCHABAMBA','2019-12-09'),
(1845678901,'ENTIDAD FINANCIERA SUR','EMPRESA','K6411','POTOSI','2001-05-16'),
(1856789012,'LIBRERIA EL ESTUDIANTE','PERSONA','G4711','LA PAZ','2015-11-28'),
(1867890123,'MADERA Y DERIVADOS SRL','EMPRESA','G4610','BENI','2007-03-04'),
(1878901234,'CARNES SELECTAS SRL','EMPRESA','C1011','SANTA CRUZ','2011-07-21'),
(1889012345,'CONSTRUCTORA CHACO SRL','EMPRESA','F4100','TARIJA','2016-12-15'),
(1890123456,'MUDANZAS Y FLETES BOL','EMPRESA','H4923','LA PAZ','2010-02-09'),
(1901234567,'SPA Y BIENESTAR LOUNGE','PERSONA','I5510','SANTA CRUZ','2020-06-26'),
(1912345678,'WINERY CINTIS SA','EMPRESA','I5610','CHUQUISACA','2014-01-07'),
(1923456789,'GEOCAD SISTEMAS GIS','EMPRESA','J6201','LA PAZ','2018-10-18'),
(1934567890,'BANCO COOP LA PAZ','EMPRESA','K6411','LA PAZ','2000-09-03'),
(1945678901,'TIENDA ELECTRONICA MOTO','PERSONA','G4711','SANTA CRUZ','2017-08-14'),
(1956789012,'CACAO FINO DE AROMA SA','EMPRESA','G4610','BENI','2008-12-30'),
(1967890123,'TEXTILERIA ORURO SA','EMPRESA','C1011','ORURO','2012-05-17'),
(1978901234,'CONSTRUCTORA BENI SRL','EMPRESA','F4100','BENI','2015-09-02'),
(1989012345,'COURIER EXPRESO BOL','EMPRESA','H4923','SANTA CRUZ','2009-11-11'),
(1990123456,'GLAMPING SALAR SA','EMPRESA','I5510','ORURO','2021-08-25'),
(2001234567,'LABORATORIO ANDINO SRL','EMPRESA','C1011','COCHABAMBA','2016-04-11'),
(2012345678,'SERVICIOS DIGITALES LP','PERSONA','J6201','LA PAZ','2022-03-05');

-- =============================================================
-- DATOS: declaraciones (12 meses × 100 contribuyentes × 1-4 impuestos)
-- Generamos ~480 registros realistas para 2024
-- =============================================================

INSERT INTO declaraciones (nit, periodo, gestion, impuesto, monto_declarado, monto_pagado, fecha_presentacion, estado, observacion)
SELECT
    c.nit,
    TO_CHAR(DATE '2024-01-01' + (m.mes - 1) * INTERVAL '1 month', 'YYYYMM') AS periodo,
    2024 AS gestion,
    imp.impuesto,
    -- monto declarado basado en tamaño simulado de empresa
    ROUND((RANDOM() * 45000 + 5000 + (
        CASE c.tipo WHEN 'EMPRESA' THEN 20000 ELSE 0 END
    ))::NUMERIC, 2) AS monto_declarado,
    -- monto pagado: 85% cumple completo, 10% parcial, 5% no paga
    ROUND(CASE
        WHEN RANDOM() < 0.75 THEN (RANDOM() * 45000 + 5000 + CASE c.tipo WHEN 'EMPRESA' THEN 20000 ELSE 0 END)
        WHEN RANDOM() < 0.90 THEN (RANDOM() * 20000 + 1000)
        ELSE 0
    END::NUMERIC, 2) AS monto_pagado,
    -- fecha presentación: algunos con retraso
    DATE '2024-01-20' + (m.mes - 1) * INTERVAL '1 month' + (RANDOM() * 15)::INT * INTERVAL '1 day',
    -- estado
    CASE
        WHEN RANDOM() < 0.70 THEN 'PRESENTADA'
        WHEN RANDOM() < 0.85 THEN 'RECTIFICADA'
        WHEN RANDOM() < 0.95 THEN 'OMISA'
        ELSE 'ANULADA'
    END AS estado,
    NULL
FROM contribuyentes c
CROSS JOIN generate_series(1, 12) AS m(mes)
CROSS JOIN (
    VALUES ('IVA'), ('IT')
) AS imp(impuesto)
WHERE RANDOM() < 0.80  -- no todos declaran todos los meses
LIMIT 800;

-- Agregar algunos IUE (anual, solo gestion)
INSERT INTO declaraciones (nit, periodo, gestion, impuesto, monto_declarado, monto_pagado, fecha_presentacion, estado)
SELECT
    nit, '202404', 2024, 'IUE',
    ROUND((RANDOM() * 80000 + 10000)::NUMERIC, 2),
    ROUND((RANDOM() * 80000 + 10000)::NUMERIC, 2),
    '2024-06-30',
    CASE WHEN RANDOM() < 0.8 THEN 'PRESENTADA' ELSE 'OMISA' END
FROM contribuyentes
WHERE tipo = 'EMPRESA'
AND RANDOM() < 0.7;

-- Insertar registros con problemas de calidad a propósito (para el lab de calidad)
INSERT INTO declaraciones (nit, periodo, gestion, impuesto, monto_declarado, monto_pagado, fecha_presentacion, estado, observacion)
VALUES
(1023456789, '202401', 2024, 'IVA', 0, 0, NULL, 'OMISA', 'sin presentacion'),
(1034567890, '202403', 2024, 'IT',  -500, 0, '2024-04-25', 'PRESENTADA', 'monto negativo - error carga'),
(1045678901, '202401', 2024, 'IVA', 99999999, 0, '2024-02-18', 'PRESENTADA', 'monto anormalmente alto'),
(1056789012, '202406', 2024, 'IVA', NULL, NULL, NULL, 'OMISA', 'datos faltantes'),
(1067890123, '202402', 2024, 'IT',  15000, 15000, '2024-03-20', 'PRESENTADA', NULL);

-- =============================================================
-- VISTAS útiles para el curso
-- =============================================================

CREATE OR REPLACE VIEW v_resumen_contribuyente AS
SELECT
    c.nit,
    c.razon_social,
    c.tipo,
    a.descripcion   AS actividad,
    a.sector,
    c.departamento,
    COUNT(d.id)                                     AS total_declaraciones,
    SUM(d.monto_declarado)                          AS total_declarado,
    SUM(d.monto_pagado)                             AS total_pagado,
    SUM(d.monto_declarado - d.monto_pagado)         AS brecha_total,
    ROUND(SUM(d.monto_pagado) / NULLIF(SUM(d.monto_declarado),0) * 100, 1) AS pct_cumplimiento
FROM contribuyentes c
LEFT JOIN actividades_economicas a ON c.codigo_actividad = a.codigo
LEFT JOIN declaraciones d ON c.nit = d.nit AND d.gestion = 2024
GROUP BY c.nit, c.razon_social, c.tipo, a.descripcion, a.sector, c.departamento;

CREATE OR REPLACE VIEW v_omisas_2024 AS
SELECT
    c.nit, c.razon_social, c.departamento,
    d.periodo, d.impuesto, d.estado
FROM declaraciones d
JOIN contribuyentes c ON d.nit = c.nit
WHERE d.gestion = 2024 AND d.estado = 'OMISA'
ORDER BY c.nit, d.periodo;

-- =============================================================
-- Verificación
-- =============================================================
SELECT 'actividades_economicas' AS tabla, COUNT(*) AS filas FROM actividades_economicas
UNION ALL
SELECT 'contribuyentes',  COUNT(*) FROM contribuyentes
UNION ALL
SELECT 'declaraciones',   COUNT(*) FROM declaraciones;
