-- =====================================================
-- الدرس ٢: AND و OR و ORDER BY
-- Lesson 2: Combining conditions & sorting
-- =====================================================
-- AND : لازم كل الشروط تتحقق  → النتيجة أقل
-- OR  : يكفي شرط واحد         → النتيجة أكثر
-- AND لها الأسبقية على OR، فإذا جمعتهم حطي أقواس ( ) دايماً
-- ORDER BY عمود ASC  = تصاعدي (الافتراضي)
-- ORDER BY عمود DESC = تنازلي
-- ⚠️ القيم النصية حساسة للحروف والمسافات: 'Apple Pay' ≠ 'apple pay'
-- =====================================================

-- منتجات القهوة اللي سعرها ١٦ أو أكثر
SELECT name, price
FROM products
WHERE category = 'Coffee' AND price >= 16;

-- طلبات الكاش، أو اللي كميتها ٣
SELECT *
FROM orders
WHERE payment = 'Cash' OR quantity = 3;

-- المنتجات من الأغلى للأرخص
SELECT name, price
FROM products
ORDER BY price DESC;

-- عملاء جدة من الأقدم تسجيلاً للأحدث
SELECT name, join_date
FROM customers
WHERE city = 'Jeddah'
ORDER BY join_date;

-- (مدى أو Apple Pay) و الكمية ٢ أو أكثر
-- بدون الأقواس النتيجة تختلف تماماً! (٤١ صف مع الأقواس، ١١٢ بدونها)
SELECT *
FROM orders
WHERE (payment = 'Mada' OR payment = 'Apple Pay') AND quantity >= 2;

-- 📝 ملاحظاتي:
--
