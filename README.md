# ¿Qué rango de IMC le damos a una persona?
### Intervalos de predicción con GLM Gamma y Predicción Conforme

Trabajo Final — **Enfoque Estadístico del Aprendizaje** (Maestría en Data Mining, UBA), 2026.

Repositorio: https://github.com/Guille70/EEA_TPFinal_Repo

> Un modelo puede decir «esperamos un IMC (índice de masa corporal) de 28», pero personas con el mismo perfil tienen IMC muy distintos: hace falta un **rango**. Comparamos dos formas de armarlo, los **Cuantiles Gamma** y la **Predicción Conforme**, con datos reales de NHANES.

**Cuantiles Gamma** es el intervalo de predicción paramétrico de un GLM Gamma: los cuantiles 2,5% y 97,5% de la Gamma ajustada para cada persona. En el planteo y la notebook figura como «GLM Gamma».

## Objetivos

**General:** comparar dos formas de armar un intervalo de predicción para el IMC de una persona: los Cuantiles Gamma y la predicción conforme.

**Específicos:**
- Explicar cómo se arman los intervalos con los cuantiles de un GLM Gamma y cuáles son sus supuestos (§4.1).
- Evaluar con datos reales los rangos: si aciertan el porcentaje pedido, en total y por grupo de edad (§5).
- Explicar cómo funciona la predicción conforme y aplicarla sobre el mismo modelo (§4.2).
- Comparar los dos métodos en cobertura, ancho del rango y garantías (§6).
- Identificar ventajas y limitaciones de ambos métodos (§7).

## Resultados principales

Rangos armados con los datos de entrenamiento y calibración, evaluados en 1.122 personas de test:

| Pedimos | Deberían acertar | Cuantiles Gamma acierta | Ancho medio Gamma | Conforme acierta | Ancho conforme |
|---|---|---|---|---|---|
| 50% | 561 | 623 (55,5%) | 8,8 | 555 (49,5%) | 7,8 |
| 80% | 898 | 948 (84,5%) | 16,8 | 901 (80,3%) | 15,0 |
| 95% | 1.066 | 1.081 (96,3%) | 25,8 | 1.074 (95,7%) | 26,2 |

- **Cuantiles Gamma:** acierta de más al 50% y al 80%, fuera del margen de azar; al 95% queda en el borde y con el rango mal ubicado (0,2% afuera por debajo y 3,5% por encima).
- **Predicción conforme:** acierta lo pedido en todos los niveles, dentro del margen de azar, con rangos más angostos o iguales y con garantía por teorema.
- **Límite compartido:** en los jóvenes (18 a 34 años) los dos aciertan cerca de 92% en vez de 95%. Calibrar la conforme por grupo de edad lo lleva a 94,3%.

La interpretación completa está en el planteo (`docs/EEA_TPFinal_Planteo.pdf`, secciones 6 y 7).

## Estructura

```
.
├── data/
│   ├── nhanes_adultos.csv        # datos usados (4.399 adultos)
│   ├── preparar_datos.R          # genera el CSV desde el paquete de R NHANES
│   └── README.md                 # diccionario de variables y fuente
├── notebooks/
│   └── EEA_TPFinal_py.ipynb      # notebook (Python)
├── figuras/                      # figuras generadas por la notebook
├── docs/
│   ├── EEA_TPFinal_Planteo.pdf        # planteo del trabajo
│   └── EEA_TPFinal_Presentacion.pptx  # presentación
├── requirements.txt
├── LICENSE
└── README.md
```

## Contenido de la notebook

Sigue las mismas secciones que el planteo. Las celdas de teoría llevan un título que empieza con «Teoría:».

| Sección | Qué hay |
|---|---|
| 1. El problema | Por qué no alcanza con un número: intervalo de predicción y cobertura |
| 2. Objetivos | Qué comparamos |
| 3. Datos | NHANES y la partición en entrenamiento (50%), calibración (25%) y test (25%) |
| 4. Metodología | 4.1 GLM Gamma · 4.2 Predicción Conforme · 4.3 Cómo comparamos, con su teoría |
| 5. Resultados | Una persona de ejemplo, todas las personas de test, dónde quedan afuera y por grupo de edad |
| 6. Interpretación de los resultados | Criterios, margen de azar y veredicto para cada método |
| 7. Ventajas, limitaciones y cómo abordarlas | Cobertura marginal y condicional, calibración por grupo, CQR y otras mejoras |

La partición en entrenamiento, calibración y test se hace según el ID de cada persona, así los resultados no dependen del generador aleatorio.

## Cómo correrlo

Clonen el repo o bájenlo como zip (**Code → Download ZIP**) y respeten la estructura de carpetas: la notebook lee `data/nhanes_adultos.csv` con rutas relativas.

```bash
pip install -r requirements.txt
cd notebooks && jupyter notebook EEA_TPFinal_py.ipynb
```

Si la abren desde VS Code con el repo como carpeta, la primera celda de código se ubica sola en `notebooks/`.

Para ver los resultados sin correr nada: la notebook ya tiene las salidas guardadas.

## Referencias

- Angelopoulos, A. N. y Bates, S. (2023). *Conformal Prediction: A Gentle Introduction*. Foundations and Trends in Machine Learning, 16(4). [arXiv:2107.07511](https://arxiv.org/abs/2107.07511)
- Lei, J., G'Sell, M., Rinaldo, A., Tibshirani, R. J. y Wasserman, L. (2018). Distribution-free predictive inference for regression. *Journal of the American Statistical Association*, 113(523), 1094-1111.
- Romano, Y., Patterson, E. y Candès, E. (2019). Conformalized Quantile Regression. *Advances in Neural Information Processing Systems*, 32.
- Material de la cátedra: Modelos Lineales Generalizados (Gamma y gamlss) e intervalos de predicción.
- Pruim, R. (2015). `NHANES`: Data from the US National Health and Nutrition Examination Study. Paquete de R. Datos: CDC / National Center for Health Statistics.

## Uso de herramientas de IA

Usamos Claude (Anthropic) y Gemini (Google) como asistentes para redactar y programar. El diseño del trabajo, la revisión de los resultados y las conclusiones son del grupo.

- Anthropic. (2026). *Claude* (Opus 5.5) [Modelo de lenguaje de gran escala]. https://claude.ai
- Google. (2026). *Gemini* [Modelo de lenguaje de gran escala]. https://gemini.google.com

## Licencia

Código bajo licencia MIT. Los datos de NHANES son de dominio público (CDC/NCHS).
