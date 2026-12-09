-- =====================================================
-- الدرس ٤: دوال التجميع (Aggregate Functions)
-- Lesson 4: COUNT, SUM, AVG, MIN, MAX
-- =====================================================
-- تاخذ صفوف كثيرة وترجع رقم واحد يلخصها
-- COUNT(*)      : عدد الصفوف
-- COUNT(عمود)   : عدد القيم اللي مو NULL (فاضية)
-- SUM / AVG / MIN / MAX : المجموع / المتوسط / الأقل / الأعلى
-- AS            : اسم مستعار لعمود النتيجة
-- ROUND(x, 2)   : تقريب لخانتين
-- COUNT(DISTINCT عمود) : عدد القيم المختلفة
-- =====================================================

-- عدد كل الطلبات
SELECT COUNT(*) AS total_orders
FROM orders;

-- عدد عملاء الرياض
SELECT COUNT(*) AS riyadh_customers
FROM customers
WHERE city = 'Riyadh';

-- كم قطعة انباعت إجمالاً
SELECT SUM(quantity) AS total_quantity
FROM orders;

-- متوسط سعر منتجات القهوة
SELECT ROUND(AVG(price), 2) AS avg_coffee_price
FROM products
WHERE category = 'Coffee';

-- أغلى وأرخص سعر في نفس الاستعلام
SELECT MAX(price) AS highest_price,
       MIN(price) AS lowest_price
FROM products;

-- كم عميل مختلف طلب (العميل الواحد ممكن يطلب أكثر من مرة)
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM orders;

-- طلبات الكاش في نوفمبر: عددها ومجموع كمياتها
SELECT COUNT(*) AS cash_orders,
       SUM(quantity) AS total_quantity
FROM orders
WHERE order_date BETWEEN '2026-11-01' AND '2026-11-30'
  AND payment = 'Cash';

-- 📝 ملاحظاتي:
--
