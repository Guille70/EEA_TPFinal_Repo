# Genera data/nhanes_adultos.csv a partir del paquete de R NHANES.
# Uso (desde la raíz del repo):  Rscript data/preparar_datos.R
#
# Decisiones:
# - Solo adultos (>= 18 años): el IMC en niños se interpreta con percentiles por edad.
# - Una fila por persona: el data frame NHANES del paquete trae algunas personas repetidas
#   (es un remuestreo pensado para enseñanza); si quedaran duplicados, una misma persona
#   podría caer en entrenamiento y en test a la vez.
# - Casos completos en las variables que usamos.

if (!requireNamespace("NHANES", quietly = TRUE)) install.packages("NHANES")
library(NHANES)

vars <- c("ID", "SurveyYr", "BMI", "Age", "Gender", "Race1", "PhysActive", "Poverty")

adultos <- NHANES[NHANES$Age >= 18 & !duplicated(NHANES$ID), vars]
adultos <- adultos[complete.cases(adultos), ]
adultos$SurveyYr <- as.character(adultos$SurveyYr)

dir.create("data", showWarnings = FALSE)
write.csv(adultos, "data/nhanes_adultos.csv", row.names = FALSE)
cat("Filas guardadas:", nrow(adultos), "\n")   # 4399
