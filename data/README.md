# Datos

## `nhanes_adultos.csv`

Subconjunto de la encuesta **NHANES** (National Health and Nutrition Examination Survey, CDC / NCHS, EE.UU.), ciclos 2009-2010 y 2011-2012, tal como viene en el paquete de R [`NHANES`](https://cran.r-project.org/package=NHANES) (Pruim, 2015).

Se genera con `data/preparar_datos.R`: adultos (≥ 18 años), una fila por persona, sin faltantes. **4.399 personas.**

| Variable | Descripción |
|---|---|
| `ID` | Identificador de la persona |
| `SurveyYr` | Ciclo de la encuesta |
| `BMI` | Índice de masa corporal (kg/m²) — **variable respuesta** |
| `Age` | Edad en años (80 = 80 o más) |
| `Gender` | `female` / `male` |
| `Race1` | Grupo étnico autodeclarado: `Black`, `Hispanic`, `Mexican`, `White`, `Other` |
| `PhysActive` | ¿Hace actividad física moderada o intensa? `Yes` / `No` |
| `Poverty` | Ingreso familiar / umbral de pobreza (0 a 5; 5 = 5 o más) |

**Advertencia:** el data frame del paquete es un remuestreo con fines didácticos que aproxima a la población de EE.UU.; no reemplaza el análisis con los pesos muestrales del diseño original.
