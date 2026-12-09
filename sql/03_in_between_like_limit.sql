-- =====================================================
-- الدرس ٣: IN و BETWEEN و LIKE و LIMIT و DISTINCT
-- Lesson 3: Shortcuts for filtering
-- =====================================================
-- IN ('a','b')       : واحد من القائمة (بدل تكرار OR)
-- BETWEEN x AND y    : نطاق يشمل الطرفين
-- LIKE '%كلمة%'      : البحث عن جزء من نص، % = أي حروف
-- LIMIT n            : أول n صف، ينكتب آخر شي
-- DISTINCT           : القيم بدون تكرار
-- ⚠️ التواريخ دايماً 'YYYY-MM-DD' — الصيغة الغلط تعطي نتائج غلط بدون رسالة خطأ
-- =====================================================

-- حيلة: شوفي القيم الموجودة فعلاً قبل ما تكتبين الفلتر
SELECT DISTINCT category FROM products;

-- الحلويات والقهوة الباردة
SELECT *
FROM products
WHERE category IN ('Desserts', 'Iced Coffee');

-- المنتجات اللي سعرها بين ١٥ و ٢٠
SELECT *
FROM products
WHERE price BETWEEN 15 AND 20;

-- طلبات شهر نوفمبر كامل
SELECT *
FROM orders
WHERE order_date BETWEEN '2026-11-01' AND '2026-11-30'
ORDER BY order_date;

-- المنتجات اللي فيها كلمة Latte
SELECT *
FROM products
WHERE name LIKE '%Latte%';

-- العملاء اللي اسمهم يبدأ بحرف M
SELECT *
FROM customers
WHERE name LIKE 'M%';

-- أغلى ٣ منتجات
SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 3;

-- تحدي: نوفمبر + (مدى أو Apple Pay) + كمية ٢ أو أكثر، الأحدث أول، أول ٥
SELECT *
FROM orders
WHERE order_date BETWEEN '2026-11-01' AND '2026-11-30'
  AND payment IN ('Mada', 'Apple Pay')
  AND quantity >= 2
ORDER BY order_date DESC
LIMIT 5;

-- 📝 ملاحظاتي:
--
