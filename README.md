# Análisis del Mercado de Airbnb en Málaga (Python + SQL + Tableau)

![Dashboard Airbnb Málaga](dashboard_airbnb_malaga.png)

Proyecto *end-to-end* de análisis de datos sobre la oferta de alquiler turístico en Málaga utilizando datos públicos de *Inside Airbnb*. El objetivo es evaluar la distribución geográfica de precios, el peso de la oferta sin licencia turística y el grado de concentración en grandes tenedores.

## 🛠️ Stack Tecnológico
* **Python (Pandas / SQLite):** Limpieza de datos, imputación de valores nulos, ingeniería de variables (`has_license`) y exportación a base de datos relacional (`01_limpieza_datos_.ipynb`).
* **SQL (DataGrip):** Consultas analíticas con agregaciones múltiples, segmentación mediante `CASE WHEN` y filtrado de grupos con `HAVING` (`02_analisis_airbnb_malaga.sql`).
* **Tableau Public:** Dashboard ejecutivo interactivo con campos calculados y filtros cruzados.

## 📊 Hallazgos Principales (n = 8.445 alojamientos)
* **Distribución por distrito:** El **Centro** concentra el 68,1 % de la oferta (5.748 pisos), mientras que **Este** presenta la tarifa media más alta entre los grandes distritos (194,59 €/noche).
* **Impacto regulatorio:** El 23,4 % de los anuncios carece de licencia turística declarada. Este segmento opera con tarifas un 16,4 % inferiores (160,79 € vs. 187,23 €) pero registra un 35,5 % más de reseñas en los últimos 12 meses.
* **Estructura de propiedad:** El 9,3 % de los anfitriones (275 operadores con >5 alojamientos) gestiona el 52,8 % del parque total de viviendas turísticas.

## 🔗 Enlaces
* **Dashboard Interactivo:** [Ver en Tableau Public](https://public.tableau.com/app/profile/juan.manuel.bonet.moreno/viz/AirbnbMlaga-AnlisisdeMercado/Dashboard1)
