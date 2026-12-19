# ¿Qué rango de IMC le damos a una persona?
### Intervalos de predicción con GLM Gamma y Predicción Conforme

Trabajo Final — **Enfoque Estadístico del Aprendizaje** (Maestría en Data Mining, UBA), 2026.

Repositorio: https://github.com/Guille70/EEA_TPFinal_Repo

> Dados la edad, el sexo, el grupo étnico, la actividad física y el nivel de ingresos de una persona, ¿entre qué valores esperamos que esté su IMC? Comparamos dos formas de armar ese rango: el **GLM Gamma** y la **predicción conforme**, y vemos cuál acierta el porcentaje que promete.

## Integrantes

| Nombre | Video |
|---|---|
| Fray | 1. El problema y el GLM Gamma |
| Verónica | 2. ¿El GLM Gamma cumple lo que promete? |
| Daiana | 3. La predicción conforme |
| Guillermo | 4. Comparación y límites |

Contacto: _mail@ejemplo.com_

## Videos

| # | Título | Duración | Link |
|---|---|---|---|
| 1 | El problema y el GLM Gamma | ~9 min | _pendiente_ |
| 2 | ¿El GLM Gamma cumple lo que promete? | ~7,5 min | _pendiente_ |
| 3 | La predicción conforme | ~10,5 min | _pendiente_ |
| 4 | Comparación y límites | ~8,5 min | _pendiente_ |

## Hipótesis

1. **H1.** El GLM Gamma respeta la forma del IMC (positivo y asimétrico), pero su cobertura depende de que la distribución Gamma describa bien los datos. Si no la describe, no acierta lo que promete.
2. **H2.** La predicción conforme acierta la cobertura pedida sin suponer ninguna distribución, pero solo en promedio: no asegura lo mismo dentro de cada grupo.

## Resultados principales

Rangos armados con datos de entrenamiento y calibración, evaluados en 1.122 personas de test:

| | GLM Gamma | Predicción conforme |
|---|---|---|
| Cobertura al pedir 50% | 55,5% | 49,5% |
| Cobertura al pedir 80% | 84,5% | 80,3% |
| Cobertura al pedir 95% | 96,3% | 95,7% |
| Cobertura 95%, edad 18-34 | 92,2% | 92,0% |
| Ancho medio del rango del 95% (IMC) | 25,8 | 26,2 |

La interpretación completa está en el planteo (`docs/EEA_TPFinal_Planteo.pdf`, sección 6).

## Estructura

```
.
├── data/
│   ├── nhanes_adultos.csv        # datos usados (4.399 adultos)
│   ├── preparar_datos.R          # genera el CSV desde el paquete NHANES
│   └── README.md                 # diccionario de variables y fuente
├── notebooks/
│   ├── EEA_TPFinal_py.ipynb      # versión Python
│   ├── EEA_TPFinal_R.Rmd         # versión R
│   └── EEA_TPFinal_R.html        # versión R renderizada
├── figuras/                      # figuras generadas por los notebooks
├── docs/
│   ├── EEA_TPFinal_Planteo.pdf        # planteo del trabajo
│   ├── EEA_TPFinal_Presentacion.pptx  # slides de los videos
│   └── EEA_TPFinal_GuionVideos.docx   # guion de los videos
├── requirements.txt
└── README.md
```

Los dos notebooks hacen lo mismo, en cuatro partes (una por video), y dan **exactamente los mismos números**: la partición en entrenamiento, calibración y test se hace según el ID de cada persona, así no depende del generador aleatorio de cada lenguaje.

## Contenido de los notebooks

| Parte | Video | Qué muestra |
|---|---|---|
| 1 | Fray | Los datos, el GLM Gamma (teoría y ajuste) y su intervalo de predicción |
| 2 | Verónica | Si el GLM Gamma acierta el porcentaje pedido: niveles, colas y grupos de edad |
| 3 | Daiana | La predicción conforme: paso a paso con 10 personas, teoría (intercambiabilidad y teorema de cobertura) y resultados |
| 4 | Guillermo | Comparación final, cobertura marginal vs condicional y calibración por grupo de edad |

## Cómo correrlo

Clonen el repo o bájenlo como zip (**Code → Download ZIP**) y respeten la estructura de carpetas: los notebooks leen `data/nhanes_adultos.csv` con rutas relativas, así que hay que abrirlos desde la carpeta `notebooks/`.

**Python**
```bash
pip install -r requirements.txt
cd notebooks && jupyter notebook EEA_TPFinal_py.ipynb
```

**R** (RStudio)
```r
install.packages(c("dplyr", "ggplot2", "rmarkdown"))
# Abrir notebooks/EEA_TPFinal_R.Rmd y hacer "Knit"
```

Para ver los resultados sin correr nada: el `.ipynb` ya tiene las salidas guardadas y el `.html` de R se abre en el navegador.

## Referencias

- Angelopoulos, A. N. & Bates, S. (2023). *Conformal Prediction: A Gentle Introduction*. Foundations and Trends in Machine Learning, 16(4). [arXiv:2107.07511](https://arxiv.org/abs/2107.07511)
- Lei, J., G'Sell, M., Rinaldo, A., Tibshirani, R. J. & Wasserman, L. (2018). Distribution-free predictive inference for regression. *Journal of the American Statistical Association*, 113(523), 1094-1111.
- Material de la cátedra: Modelos Lineales Generalizados (Gamma y gamlss) e intervalos de predicción.
- Pruim, R. (2015). `NHANES`: Data from the US National Health and Nutrition Examination Study. Paquete de R. Datos: CDC / National Center for Health Statistics.

## Licencia

Código bajo licencia MIT. Los datos de NHANES son de dominio público (CDC/NCHS).
