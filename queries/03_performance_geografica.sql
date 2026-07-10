-- =====================================================
-- ANÁLISE 3: Performance Geográfica por Estado
-- Objectivo: Identificar disparidades regionais em
-- receita, volume, satisfação e tempo de entrega
-- =====================================================

SELECT 
    c.customer_state                                            AS estado,
    COUNT(DISTINCT o.order_id)                                  AS total_pedidos,
    ROUND(AVG(CAST(r.review_score AS FLOAT)), 2)               AS media_avaliacao,
    ROUND(AVG(DATEDIFF(day, o.order_purchase_timestamp, 
              o.order_delivered_customer_date)), 1)             AS media_dias_entrega,
    ROUND(SUM(oi.price), 2)                                     AS receita_total
FROM dbo.olist_orders_dataset o
JOIN dbo.olist_customers_dataset c 
    ON o.customer_id = c.customer_id
JOIN dbo.olist_order_items_dataset oi 
    ON o.order_id = oi.order_id
JOIN dbo.olist_order_reviews_dataset r 
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY receita_total DESC
