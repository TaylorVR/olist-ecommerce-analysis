-- =====================================================
-- ANÁLISE 4: Segmentação de Vendedores por Performance
-- Objectivo: Distinguir top vendedores dos restantes
-- com base em receita, avaliação e tempo de entrega
-- =====================================================

WITH receita_por_vendedor AS (
    SELECT 
        oi.seller_id,
        COUNT(DISTINCT oi.order_id)                          AS total_pedidos,
        ROUND(SUM(oi.price), 2)                              AS receita_total,
        ROUND(AVG(oi.price), 2)                              AS ticket_medio,
        ROUND(AVG(CAST(r.review_score AS FLOAT)), 2)         AS media_avaliacao,
        ROUND(AVG(DATEDIFF(day, o.order_purchase_timestamp,
                  o.order_delivered_customer_date)), 1)      AS media_dias_entrega
    FROM dbo.olist_order_items_dataset oi
    JOIN dbo.olist_orders_dataset o 
        ON oi.order_id = o.order_id
    JOIN dbo.olist_order_reviews_dataset r 
        ON oi.order_id = r.order_id
    WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
    GROUP BY oi.seller_id
),
percentis AS (
    SELECT 
        PERCENTILE_CONT(0.1) WITHIN GROUP (ORDER BY receita_total) 
            OVER () AS p10,
        PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY receita_total) 
            OVER () AS p90,
        seller_id,
        total_pedidos,
        receita_total,
        ticket_medio,
        media_avaliacao,
        media_dias_entrega
    FROM receita_por_vendedor
)
SELECT DISTINCT
    p.seller_id,
    s.seller_state,
    p.total_pedidos,
    p.receita_total,
    p.ticket_medio,
    p.media_avaliacao,
    p.media_dias_entrega,
    CASE 
        WHEN p.receita_total >= p.p90 THEN 'Top 10%'
        WHEN p.receita_total <= p.p10 THEN 'Bottom 10%'
        ELSE 'Middle 80%'
    END AS segmento
FROM percentis p
JOIN dbo.olist_sellers_dataset s 
    ON p.seller_id = s.seller_id
ORDER BY p.receita_total DESC
