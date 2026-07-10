-- =====================================================
-- ANÁLISE 1: Receita vs Avaliação por Categoria
-- Objectivo: Identificar categorias com maior receita
-- e correlacionar com satisfação do cliente
-- =====================================================

SELECT 
    t.column2                                        AS categoria_en,
    COUNT(DISTINCT oi.order_id)                      AS total_pedidos,
    ROUND(SUM(oi.price), 2)                          AS receita_total,
    ROUND(AVG(oi.price), 2)                          AS ticket_medio,
    COUNT(r.review_id)                               AS total_avaliacoes,
    ROUND(AVG(CAST(r.review_score AS FLOAT)), 2)     AS media_avaliacao
FROM dbo.olist_order_items_dataset oi
JOIN dbo.olist_products_dataset p 
    ON oi.product_id = p.product_id
JOIN dbo.product_category_name_translation t 
    ON p.product_category_name = t.column1
JOIN dbo.olist_orders_dataset o 
    ON oi.order_id = o.order_id
LEFT JOIN dbo.olist_order_reviews_dataset r 
    ON oi.order_id = r.order_id
WHERE o.order_status = 'delivered'
AND t.column1 != 'product_category_name'
GROUP BY t.column1, t.column2
ORDER BY receita_total DESC
