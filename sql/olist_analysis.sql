SELECT *
FROM orders
LIMIT 10;

#KAÇ TANE SİPARİŞ VAR?
SELECT COUNT(*) AS total_orders
FROM orders;

#NULL VAR MI?
SELECT COUNT(*) AS null_order_ids
FROM orders
WHERE order_id IS NULL;

#GERÇEK SATIR SAYISI VS ORDER_ID SAYISI
SELECT 
    COUNT(*) AS total_rows,
    COUNT(order_id) AS non_null_order_ids
FROM orders;


#TESLİM EDİLEN SİPARİŞ SAYISI
SELECT COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'delivered';

#SİPARİŞ DURUMLARINA GÖRE SİPARİŞ SAYISI
SELECT 
    order_status,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;


#TESLİM EDİLEN SİPARİŞ ORANI
SELECT 
    ROUND(
        100.0 * 
        SUM(CASE WHEN order_status = 'delivered' THEN 1 ELSE 0 END) 
        / COUNT(*), 
    2) AS delivery_rate_percentage
FROM orders;


#YILLIK SİPARİŞ SAYISI
SELECT 
    STRFTIME('%Y', order_purchase_timestamp) AS order_year,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_year
ORDER BY order_year;


#AYLIK SİPARİŞ SAYISI
SELECT 
    STRFTIME('%Y-%m', order_purchase_timestamp) AS year_month,
    COUNT(*) AS order_count
FROM orders
GROUP BY year_month
ORDER BY year_month;



SELECT 
    STRFTIME('%Y-%m', order_purchase_timestamp) AS year_month,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'delivered' THEN 1 ELSE 0 END) AS delivered_orders
FROM orders
GROUP BY year_month
ORDER BY year_month;
