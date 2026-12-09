-- =====================================================
-- الدرس ١: SELECT و WHERE
-- Lesson 1: Selecting columns & filtering rows
-- =====================================================
-- SELECT : وش الأعمدة اللي أبي أعرضها
-- FROM   : من أي جدول
-- WHERE  : شرط يفلتر الصفوف
-- النص بين ' ' ، والأرقام بدونها
-- علامات المقارنة: =  >  <  >=  <=  <> (لا يساوي)
-- =====================================================

-- كل الأعمدة من جدول المنتجات (* = كل الأعمدة)
SELECT * FROM products;

-- اسم ومدينة كل العملاء
SELECT name, city
FROM customers;

-- أسماء العملاء اللي مدينتهم جدة
SELECT name
FROM customers
WHERE city = 'Jeddah';

-- الطلبات اللي كميتها ٢ أو أكثر
SELECT *
FROM orders
WHERE quantity >= 2;

-- المنتجات اللي سعرها أقل من ١٥
SELECT name, price
FROM products
WHERE price < 15;

-- 📝 ملاحظاتي:
--
