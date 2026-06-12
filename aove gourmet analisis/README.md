# Identificación de clientes potenciales para AOVE gourmet

Proyecto final de análisis de datos para una marca de aceite de oliva virgen extra ecológico gourmet elaborado con aceituna manzanilla. El objetivo es identificar clientes y mercados con mayor interés comercial usando un histórico de compras en línea, análisis RFM, SQL, comparativa de mercado y un cuadro de mando ejecutivo.

## Alcance del proyecto

Este proyecto es de **análisis de datos descriptivo**. Se centra en limpieza de datos, análisis exploratorio, reglas RFM, comparativa de mercado, SQL y Tableau.

La escala `Muy probable / Probable / Poco probable / Muy improbable` es una **prioridad comercial basada en reglas RFM**. Su finalidad es ordenar clientes de forma clara para campañas comerciales.

## Fuentes de datos

- `Online Retail.xlsx`: histórico transaccional de compras en línea.
- `aove_market_benchmark.csv`: comparativa inicial de precios y posicionamiento de productos AOVE ecológicos y gourmet.

Nota de moneda: la facturación del histórico de ventas se mantiene en la moneda original del archivo. La comparativa de mercado AOVE utiliza euros por litro. No deben mezclarse ambas magnitudes como si fueran la misma moneda.

## Datos principales

- Dataset original: 541.909 filas y 8 columnas.
- Dataset limpio: 392.692 filas y 12 columnas.
- Clientes únicos: 4.338.
- Países: 37.
- Facturas válidas: 18.532.
- Productos agrupados por código y descripción: 3.894.

## Metodología

1. Limpieza de datos con pandas.
2. Análisis exploratorio de ventas, países, clientes y productos.
3. Análisis RFM descriptivo para priorizar clientes.
4. Comparativa de mercado AOVE para estimar posicionamiento de precio.
5. Creación de base de datos SQLite y consultas SQL.
6. Preparación del paquete Tableau con el cuadro de mando completo.
7. Redacción de conclusiones comerciales.

## Estructura del proyecto

```text
├── data/
│   ├── raw/            datos originales
│   ├── clean/          datos limpios
│   ├── processed/      tablas analíticas generadas
│   └── external/       comparativa de mercado AOVE
├── notebooks/          cuadernos de limpieza, análisis, SQL y cuadro de mando
├── sql/                base de datos SQLite y consultas SQL
├── dashboard/          único archivo Tableau empaquetado (.twbx)
├── docs/               explicación, auditoría y guion de presentación
├── reports/            validaciones y figuras
└── requirements.txt    librerías necesarias
```

## Entregables principales

- Cuaderno 01: limpieza de datos.
- Cuaderno 02: análisis exploratorio, RFM y productos.
- Cuaderno 03: comparativa de mercado AOVE.
- Cuaderno 04: SQL y fuentes para cuadro de mando.
- Cuadro de mando Tableau completo: `dashboard/aove_cuadro_mando_completo.twbx`.
- Base de datos SQLite: `sql/aove_data_analysis_only.db`.
- Documento explicativo: `docs/explicacion_proyecto_solo_analisis_datos_revisada.pdf`.

## Uso de Tableau

El archivo `aove_cuadro_mando_completo.twbx` incluye el libro de Tableau y las fuentes de datos empaquetadas dentro del propio `.twbx`. La carpeta `dashboard/` se deja intencionadamente con un único archivo para evitar duplicidades y mezclas de fuentes externas.

## Limitaciones

- El histórico `Online Retail.xlsx` no contiene ventas reales de aceite de oliva.
- El análisis identifica comportamiento de compra compatible con un producto gourmet, no compras reales de AOVE.
- La comparativa AOVE tiene 11 referencias y debe interpretarse como muestra inicial, no como estudio completo del mercado.
- Las reglas RFM son transparentes y ajustables; por eso pueden revisarse según el criterio comercial de la empresa.

## Conclusión

El proyecto permite transformar un histórico de ventas en una herramienta de priorización comercial para una marca de AOVE gourmet. La propuesta final es orientar acciones de gama alta a clientes con alto valor, frecuencia y compras recientes, y usar la comparativa de mercado para posicionar el producto por precio y formato.


## Nota sobre Tableau Public

El archivo `dashboard/aove_cuadro_mando_completo.twbx` incluye una extracción `.hyper` empaquetada para la fuente principal `Clientes RFM castellano`. Esto evita el error de Tableau Public sobre fuentes CSV en vivo.
