-- =============================================================
-- SIAT - Script de corrección (aplicar sobre BD ya creada)
-- psql -U postgres -d siat_prueba -f sql/02_fix_bd.sql
-- =============================================================

-- 1. Quitar constraint NOT NULL en columnas de monto (para datos faltantes)
ALTER TABLE declaraciones
    ALTER COLUMN monto_declarado DROP NOT NULL,
    ALTER COLUMN monto_pagado    DROP NOT NULL;

-- 2. Insertar los 2 contribuyentes faltantes (para llegar a 100)
INSERT INTO contribuyentes (nit, razon_social, tipo, codigo_actividad, departamento, fecha_registro)
VALUES
(2001234567,'LABORATORIO ANDINO SRL','EMPRESA','C1011','COCHABAMBA','2016-04-11'),
(2012345678,'SERVICIOS DIGITALES LP','PERSONA','J6201','LA PAZ','2022-03-05')
ON CONFLICT (nit) DO NOTHING;

-- 3. Insertar el registro de calidad con NULL que fallaba antes
INSERT INTO declaraciones (nit, periodo, gestion, impuesto, monto_declarado, monto_pagado, fecha_presentacion, estado, observacion)
VALUES (1056789012, '202406', 2024, 'IVA', NULL, NULL, NULL, 'OMISA', 'datos faltantes')
ON CONFLICT DO NOTHING;

-- 4. Verificación final
SELECT 'actividades_economicas' AS tabla, COUNT(*) AS filas FROM actividades_economicas
UNION ALL
SELECT 'contribuyentes',  COUNT(*) FROM contribuyentes
UNION ALL
SELECT 'declaraciones',   COUNT(*) FROM declaraciones;

-- Resultado esperado:
--  actividades_economicas |  10
--  contribuyentes         | 100
--  declaraciones          | 854+
