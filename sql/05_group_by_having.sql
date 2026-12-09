-- =====================================================
-- الدرس ٥: GROUP BY و HAVING
-- Lesson 5: Grouping & filtering groups
-- =====================================================
-- GROUP BY : يقسم الصفوف لمجموعات، والدالة تحسب لكل مجموعة لحالها
-- قاعدة "لكل": الكلمة اللي بعد "لكل" تروح في GROUP BY
-- القاعدة الذهبية: أي عمود في SELECT بدون دالة لازم يكون في GROUP BY
-- WHERE  : تفلتر الصفوف قبل التجميع
-- HAVING : تفلتر المجموعات بعد التجميع (الشرط فيه دالة)
--
-- ترتيب الكتابة:
-- SELECT → FROM → WHERE → GROUP BY → HAVING → ORDER BY → LIMIT
-- =====================================================

-- عدد الطلبات لكل طريقة دفع
SELECT payment, COUNT(*) AS orders_count
FROM orders
GROUP BY payment
ORDER BY orders_count DESC;

-- عدد العملاء في كل مدينة
SELECT city, COUNT(*) AS customers_count
FROM customers
GROUP BY city
ORDER BY customers_count DESC;

-- لكل تصنيف: عدد المنتجات ومتوسط السعر
SELECT category,
       COUNT(*) AS products_count,
       ROUND(AVG(price), 2) AS avg_price
FROM products
GROUP BY category
ORDER BY avg_price DESC;

-- أكثر ٣ منتجات مبيعاً بالكمية
SELECT product_id, SUM(quantity) AS total_quantity
FROM orders
GROUP BY product_id
ORDER BY total_quantity DESC
LIMIT 3;

-- العملاء اللي طلباتهم ١٢ أو أكثر (الشرط على COUNT → HAVING)
SELECT customer_id, COUNT(*) AS orders_count
FROM orders
GROUP BY customer_id
HAVING COUNT(*) >= 12
ORDER BY orders_count DESC;

-- 📝 ملاحظاتي:
--
