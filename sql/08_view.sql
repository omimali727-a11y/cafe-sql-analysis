-- =====================================================
-- الدرس ٨: VIEW (الجدول الافتراضي) و SUBSTR
-- Lesson 8: Saving a query as a view
-- =====================================================
-- CREATE VIEW اسم AS استعلام : يحفظ الاستعلام باسم
-- نستخدمه كأنه جدول عادي، والأسماء المستعارة داخله تصير أعمدة حقيقية
-- ما يحفظ بيانات: يشغل الاستعلام من جديد كل مرة، فيشوف البيانات الجديدة تلقائياً
-- ما يقبل عمودين بنفس الاسم (لذلك customer_name و product_name)
-- بعد CREATE VIEW لازم Write Changes (Ctrl+S)
-- SUBSTR(نص, البداية, الطول) : يقص جزء من النص
--   SUBSTR('2026-11-27', 1, 7) = '2026-11'
-- =====================================================

-- إنشاء الـ View (مرة وحدة بس، لو شغلتيه مرة ثانية يطلع خطأ إنه موجود)
CREATE VIEW sales AS
SELECT o.order_id,
       o.order_date,
       c.name AS customer_name,
       c.city,
       p.name AS product_name,
       p.category,
       o.quantity,
       p.price,
       o.quantity * p.price AS revenue,
       o.payment
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN products  AS p ON p.product_id  = o.product_id;

-- أول ٥ صفوف من الـ View (بدون أي JOIN)
SELECT * FROM sales LIMIT 5;

-- إجمالي الإيرادات (نفس نتيجة الدرس ٦: 4236)
SELECT SUM(revenue) AS total_revenue
FROM sales;

-- الإيرادات لكل مدينة
SELECT city, SUM(revenue) AS total_revenue
FROM sales
GROUP BY city
ORDER BY total_revenue DESC;

-- الإيرادات لكل تصنيف
SELECT category, SUM(revenue) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- الإيرادات لكل شهر
SELECT SUBSTR(order_date, 1, 7) AS month,
       SUM(revenue) AS total_revenue
FROM sales
GROUP BY month
ORDER BY month;

-- 📝 ملاحظاتي:
--
