-- =====================================================
-- الدرس ٧: LEFT JOIN و NULL
-- Lesson 7: Keeping unmatched rows
-- =====================================================
-- JOIN (INNER JOIN) : يعرض بس الصفوف اللي لها تطابق في الجدولين
-- LEFT JOIN         : يعرض كل صفوف الجدول اليسار (اللي في FROM)
--                     واللي ما له تطابق، أعمدة الجدول اليمين تصير NULL
-- NULL = لا توجد قيمة
-- مع LEFT JOIN اعدي عمود من الجدول اليمين: COUNT(o.order_id) مو COUNT(*)
-- للفلترة على NULL: IS NULL / IS NOT NULL  (مو = NULL)
-- INSERT INTO : إضافة صف جديد (بعدها Write Changes / Ctrl+S)
-- =====================================================

-- إضافة منتج جديد (product_id ينعطى تلقائياً)
-- ⚠️ موجود في ملف cafe.db المرفق، لا تشغلينه مرة ثانية وإلا ينضاف مكرر
-- INSERT INTO products (name, category, price)
-- VALUES ('Pistachio Latte', 'Coffee', 23);

-- JOIN العادي: المنتج الجديد يختفي (١٥ صف)
SELECT p.name, COUNT(o.order_id) AS orders_count
FROM products AS p
JOIN orders AS o ON o.product_id = p.product_id
GROUP BY p.name
ORDER BY orders_count;

-- LEFT JOIN: كل المنتجات تطلع (١٦ صف) والجديد عدده ٠
SELECT p.name, COUNT(o.order_id) AS orders_count
FROM products AS p
LEFT JOIN orders AS o ON o.product_id = p.product_id
GROUP BY p.name
ORDER BY orders_count;

-- المنتجات اللي ما انطلبت أبداً
SELECT p.name
FROM products AS p
LEFT JOIN orders AS o ON o.product_id = p.product_id
WHERE o.order_id IS NULL;

-- 📝 ملاحظاتي:
--
