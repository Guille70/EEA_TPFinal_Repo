# Predicción conforme: intervalos de predicción con garantía

Trabajo Final — **Enfoque Estadístico del Aprendizaje** (Maestría en Data Mining, UBA), 2026.

Repositorio: https://github.com/Guille70/EEA_TPFinal_Repo

> ¿Cómo dar, para *un individuo nuevo*, un rango que contenga su valor real el 95% de las veces, sin depender de que el modelo esté bien especificado?

## Integrantes

| Nombre | Bloque del video |
|---|---|
| Fray Campos | 1. El problema: intervalos de predicción y GLM |
| Daiana Dávalos | 2. Cómo funciona la predicción conforme (teoría y simulación) |
| Verónica Monzón | 3. Caso real: IMC en NHANES |
| Guillermo Toyos | 4. Cuándo falla: datos espaciales + cierre |

Contacto: _mail@ejemplo.com_

## Videos

| # | Título | Duración | Link |
|---|---|---|---|
| 1 | El problema: intervalos de predicción y GLM | ~8,5 min | _pendiente_ |
| 2 | Predicción conforme: teoría y qué garantiza | ~11 min | _pendiente_ |
| 3 | Caso real: ¿qué IMC esperamos para una persona? | ~8,5 min | _pendiente_ |
| 4 | Cuándo falla: datos espaciales y conclusiones | ~7,5 min | _pendiente_ |

## Hipótesis de trabajo

1. La predicción conforme alcanza la cobertura nominal (95%) en promedio, con cualquier modelo base, sin supuestos distribucionales.
2. Esa garantía es **marginal**: puede fallar en subgrupos o zonas del espacio de covariables, y la elección del *score* lo mejora o lo empeora.
3. Los intervalos paramétricos (lm, GLM) dependen de que la familia y la varianza estén bien especificadas.
4. Si los datos no son intercambiables (dependencia espacial), la garantía se pierde.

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
├── figuras/                      # figuras generadas por el notebook de Python
├── docs/
│   ├── EEA_TPFinal_Planteo.pdf        # planteo del trabajo en una página
│   ├── EEA_TPFinal_Presentacion.pptx  # slides de los videos
│   └── EEA_TPFinal_GuionVideos.docx   # guion de los videos y preguntas guía
├── requirements.txt
└── README.md
```

Los dos notebooks hacen **lo mismo** (mismas tres partes y mismas preguntas guía P1-P14). Elijan el que prefieran; como los generadores aleatorios de R y Python son distintos, los números difieren un poco pero las conclusiones no.

## Cómo correrlo

**Python**
```bash
python -m venv .venv && source .venv/bin/activate      # opcional
pip install -r requirements.txt
cd notebooks && jupyter notebook EEA_TPFinal_py.ipynb
```

**R** (RStudio)
```r
install.packages(c("dplyr", "tidyr", "ggplot2", "rmarkdown"))
# Abrir notebooks/EEA_TPFinal_R.Rmd y hacer "Knit"
```

Los notebooks leen `data/nhanes_adultos.csv` con rutas relativas: córranlos desde la carpeta `notebooks/`.

## Contenido de los notebooks

| Parte | Qué muestra | Datos |
|---|---|---|
| 1 | Garantía marginal, cobertura condicional, elección del score, modelos sin intervalo propio (kNN), variabilidad de la cobertura | Simulados (Gamma heterocedástica) |
| 2 | Intervalos para el IMC con lm, GLM Gamma y conforme; cobertura por edad y sexo; calibración por grupo (Mondrian); pacientes de ejemplo | NHANES |
| 3 | Partición aleatoria vs predicción de zonas nuevas en una grilla con autocorrelación espacial | Simulados |

## Referencias

- Angelopoulos, A. N. & Bates, S. (2023). *Conformal Prediction: A Gentle Introduction*. Foundations and Trends in Machine Learning. [arXiv:2107.07511](https://arxiv.org/abs/2107.07511)
- Lei, J., G'Sell, M., Rinaldo, A., Tibshirani, R. J. & Wasserman, L. (2018). Distribution-free predictive inference for regression. *Journal of the American Statistical Association*, 113(523), 1094-1111.
- Romano, Y., Patterson, E. & Candès, E. (2019). Conformalized quantile regression. *NeurIPS*.
- Vovk, V., Gammerman, A. & Shafer, G. (2005). *Algorithmic Learning in a Random World*. Springer.
- Pruim, R. (2015). `NHANES`: Data from the US National Health and Nutrition Examination Study. Paquete de R. Datos: CDC / National Center for Health Statistics.

## Licencia

Código bajo licencia MIT. Los datos de NHANES son de dominio público (CDC/NCHS).
