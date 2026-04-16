# 🗂️ SIAT Jupyter — Curso Práctico Paso a Paso
**Alejandro Gutiérrez — Material de práctica para entrevistas de datos tributarios**

---

## 📁 Estructura del proyecto

```
siat_practica/
├── sql/
│   └── 01_crear_bd_prueba.sql      ← Script PostgreSQL con 100 contribuyentes
├── notebooks/
│   ├── 01_conexion_consultas.ipynb  ← Conexión, JOINs, parámetros SQL
│   ├── 02_analisis_exploratorio.ipynb ← EDA, outliers, brecha tributaria
│   ├── 03_visualizacion.ipynb       ← Matplotlib, Seaborn, Plotly
│   ├── 04_calidad_datos.ipynb       ← Pandera, controles de integridad
│   └── 05_pipeline_reporte.ipynb    ← CTE, EXPLAIN, Excel, Dashboard
├── data/                            ← CSVs generados durante prácticas
├── reports/                         ← PNGs, HTMLs, XLSXs generados
├── .env.example                     ← Plantilla de credenciales
└── requirements.txt
```

---

## 🚀 SETUP INICIAL (una sola vez)

### 1. Crear entorno virtual

```bash
python3 -m venv ~/venvs/siat
source ~/venvs/siat/bin/activate
pip install -r requirements.txt
python -m ipykernel install --user --name siat --display-name "SIAT (Python)"
```

### 2. Configurar credenciales

```bash
cp .env.example .env
# Editar .env con tu editor:
nano .env
# o:
kate .env
```

Contenido mínimo del `.env`:
```
DB_HOST=localhost
DB_PORT=5432
DB_NAME=siat_prueba
DB_USER=postgres
DB_PASS=tu_password
```

### 3. Crear la base de datos de prueba

```bash
# Como superusuario de PostgreSQL:
sudo -u postgres psql

# Dentro de psql:
CREATE DATABASE siat_prueba;
\c siat_prueba
\i /ruta/completa/a/siat_practica/sql/01_crear_bd_prueba.sql

# Verificar:
SELECT tabla, filas FROM (
  SELECT 'contribuyentes' AS tabla, COUNT(*) AS filas FROM contribuyentes
  UNION ALL
  SELECT 'declaraciones', COUNT(*) FROM declaraciones
) t;
# Debe mostrar: ~100 contribuyentes, ~800+ declaraciones
```

### 4. Abrir en VSCode

```bash
code siat_practica/
```

- Abrir cualquier `.ipynb` en `notebooks/`
- Seleccionar kernel: **SIAT (Python)**
- Ejecutar celda por celda con `Shift+Enter`

---

## 📚 ORDEN DE PRÁCTICA RECOMENDADO

| Notebook | Tema | Tiempo estimado |
|----------|------|-----------------|
| `01_conexion_consultas.ipynb` | SQLAlchemy, pool, JOINs, parámetros | 30 min |
| `02_analisis_exploratorio.ipynb` | EDA, outliers IQR, brecha, pivot | 45 min |
| `03_visualizacion.ipynb` | Matplotlib, Seaborn, Plotly | 40 min |
| `04_calidad_datos.ipynb` | Pandera, controles de negocio, log | 35 min |
| `05_pipeline_reporte.ipynb` | CTE, EXPLAIN, Excel, Dashboard | 50 min |

---

## 🔑 DATOS DE PRUEBA INCLUIDOS

La BD tiene **errores intencionales** para practicar detección de calidad:

- 1 registro con `monto_declarado = NULL`
- 1 registro con `monto_declarado` negativo (-500)
- 1 registro con monto anormalmente alto (99,999,999)
- Declaraciones OMISAS con y sin montos
- Contribuyentes con 0% de cumplimiento (deuda total)
- Contribuyentes con >100% cumplimiento (rectificadas)

---

## 💡 CONSEJOS PARA LA ENTREVISTA

1. **Siempre usa parámetros SQL** — nunca f-strings con datos de usuario
2. **Filtra en SQL, no en Python** — la BD es más eficiente que pandas para filtrar
3. **EXPLAIN ANALYZE** antes de optimizar — medir antes de asumir
4. **Registra la calidad** — un log de controles es más valioso que solo "limpiar"
5. **Separa datos problemáticos** — cuarentena en lugar de borrar

---

## 🔧 COMANDOS ÚTILES

```bash
# Activar entorno
source ~/venvs/siat/bin/activate

# Lanzar JupyterLab independiente
jupyter lab --no-browser --port=8888

# Ejecutar notebook desde terminal (parametrizado)
papermill notebooks/05_pipeline_reporte.ipynb reports/ejecutado.ipynb -p GESTION 2024

# Ver kernels registrados
jupyter kernelspec list

# Reconectar a PostgreSQL si falla
psql -U postgres -d siat_prueba -c "SELECT COUNT(*) FROM declaraciones;"
```
