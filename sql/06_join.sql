-- =====================================================
-- الدرس ٦: JOIN (ربط الجداول)
-- Lesson 6: Joining tables
-- =====================================================
-- المفتاح الأساسي (Primary Key): فريد في جدوله (products.product_id)
-- المفتاح الأجنبي (Foreign Key): يتكرر في الجدول الثاني (orders.product_id)
-- المفتاح الأجنبي يروح دايماً في جدول طرف "الكثير"
-- orders AS o : اسم مستعار للجدول
-- o.quantity  : حددي العمود من أي جدول (يمنع خطأ Ambiguous)
-- COUNT يعد ، SUM يجمع
-- كل JOIN لازم يرتبط بجدول مذكور قبله
-- =====================================================

-- كل طلب مع اسم المنتج وسعره وقيمته
SELECT o.order_id,
       p.name,
       o.quantity,
       p.price,
       o.quantity * p.price AS revenue
FROM orders AS o
JOIN products AS p ON o.product_id = p.product_id;

-- إجمالي إيرادات المقهى
SELECT SUM(o.quantity * p.price) AS total_revenue
FROM orders AS o
JOIN products AS p ON p.product_id = o.product_id;

-- أعلى ٣ منتجات في الإيرادات
SELECT p.name,
       SUM(o.quantity * p.price) AS revenue
FROM orders AS o
JOIN products AS p ON p.product_id = o.product_id
GROUP BY p.name
ORDER BY revenue DESC
LIMIT 3;

-- أكثر ٣ عملاء طلبات
SELECT c.name, COUNT(*) AS total_orders
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_orders DESC
LIMIT 3;

-- أعلى ٣ عملاء إنفاقاً (ربط ٣ جداول)
SELECT c.name,
       SUM(o.quantity * p.price) AS total_spent
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN products  AS p ON p.product_id  = o.product_id
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 3;

-- 📝 ملاحظاتي:
--
