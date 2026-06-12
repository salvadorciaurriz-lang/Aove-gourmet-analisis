-- Proyecto: identificación de clientes potenciales para AOVE gourmet
-- Versión: solo análisis de datos

-- 1. Indicadores generales
SELECT
    COUNT(*) AS lineas_venta,
    COUNT(DISTINCT invoice_no) AS facturas,
    COUNT(DISTINCT customer_id) AS clientes,
    COUNT(DISTINCT country) AS paises,
    ROUND(SUM(total_price), 2) AS facturacion_total,
    ROUND(AVG(total_price), 2) AS importe_medio_linea
FROM sales_clean;

-- 2. Principales países por facturación
SELECT
    country AS pais,
    customers AS clientes,
    invoices AS facturas,
    ROUND(revenue, 2) AS facturacion,
    ROUND(avg_revenue_per_customer, 2) AS facturacion_media_por_cliente,
    ROUND(revenue_share, 4) AS peso_facturacion
FROM country_sales
ORDER BY revenue DESC
LIMIT 10;

-- 3. Resumen por nivel de potencial comercial
SELECT
    potential_level AS nivel_potencial,
    COUNT(*) AS clientes,
    ROUND(AVG(monetary_value), 2) AS gasto_medio,
    ROUND(AVG(frequency_orders), 2) AS frecuencia_media,
    ROUND(AVG(recency_days), 2) AS recencia_media,
    ROUND(SUM(monetary_value), 2) AS gasto_total
FROM customer_rfm
GROUP BY potential_level
ORDER BY gasto_medio DESC;

-- 4. Clientes prioritarios por reglas RFM
SELECT
    customer_id AS id_cliente,
    country AS pais,
    potential_level AS nivel_potencial,
    rfm_total_score AS puntuacion_rfm,
    ROUND(monetary_value, 2) AS gasto_total,
    frequency_orders AS frecuencia_compras,
    recency_days AS dias_desde_ultima_compra,
    ROUND(avg_order_value, 2) AS ticket_medio,
    recommended_action AS accion_recomendada
FROM customer_rfm
ORDER BY rfm_total_score DESC, monetary_value DESC
LIMIT 100;

-- 5. Evolución mensual de facturación
SELECT
    invoice_month AS mes_factura,
    ROUND(revenue, 2) AS facturacion,
    invoices AS facturas,
    customers AS clientes,
    ROUND(avg_invoice_value, 2) AS importe_medio_factura
FROM monthly_sales
ORDER BY invoice_month;

-- 6. Productos con mayor facturación
SELECT
    stock_code AS codigo_producto,
    description AS descripcion,
    ROUND(revenue, 2) AS facturacion,
    quantity AS cantidad,
    invoices AS facturas,
    customers AS clientes,
    ROUND(avg_unit_price, 2) AS precio_unitario_medio
FROM product_sales
ORDER BY revenue DESC
LIMIT 20;

-- 7. Comparativa de mercado AOVE: precio medio por distribuidor
SELECT
    distribuidor AS distribuidor,
    COUNT(*) AS productos,
    ROUND(AVG(price_per_liter_eur), 2) AS precio_medio_por_litro,
    ROUND(MIN(price_per_liter_eur), 2) AS precio_minimo_por_litro,
    ROUND(MAX(price_per_liter_eur), 2) AS precio_maximo_por_litro
FROM aove_market_benchmark
GROUP BY distribuidor
ORDER BY precio_medio_por_litro DESC;

-- 8. Comparativa de mercado AOVE: segmentos de precio
SELECT
    comparativa_segment AS segmento_precio,
    COUNT(*) AS productos,
    ROUND(AVG(price_per_liter_eur), 2) AS precio_medio_por_litro,
    ROUND(MIN(price_per_liter_eur), 2) AS precio_minimo_por_litro,
    ROUND(MAX(price_per_liter_eur), 2) AS precio_maximo_por_litro,
    ROUND(AVG(price_eur), 2) AS precio_medio
FROM aove_market_benchmark
GROUP BY comparativa_segment
ORDER BY precio_medio_por_litro DESC;
