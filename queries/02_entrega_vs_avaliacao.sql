-- =====================================================
-- ANÁLISE 2: Impacto do Tempo de Entrega na Avaliação
-- Objectivo: Quantificar como o tempo de entrega
-- afecta a satisfação e identificar threshold crítico
-- =====================================================

SELECT 
    DATEDIFF(day, o.order_purchase_timestamp, 
             o.order_delivered_customer_date)        AS dias_entrega,
    COUNT(DISTINCT o.order_id)                       AS total_pedidos,
    ROUND(AVG(CAST(r.review_score AS FLOAT)), 2)     AS media_avaliacao
FROM dbo.olist_orders_dataset o
JOIN dbo.olist_order_reviews_dataset r 
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL
AND DATEDIFF(day, o.order_purchase_timestamp, 
             o.order_delivered_customer_date) BETWEEN 1 AND 60
GROUP BY DATEDIFF(day, o.order_purchase_timestamp, 
                  o.order_delivered_customer_date)
ORDER BY dias_entrega ASC
