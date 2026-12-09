


-- 1. БД «Комп. фірма». Отримати інформацію про всі принтери, які не є 
-- матричними та коштують менше 300 дол. Вихідні дані впорядкувати 
-- за спаданням за стовпцем type.
-- ===================================================================================
USE computer_firm;

SELECT *
FROM Printer
WHERE type != 'Matrix' AND price < 300
ORDER BY type DESC;
-- ===================================================================================



-- 2. БД «Кораблі». З таблиці Ships вивести назви кораблів та роки їх 
-- спущення на воду, назва яких не закінчується на літеру 'a'. 
-- ===================================================================================
USE ships_db;

SELECT name, launched
FROM Ships
WHERE name NOT LIKE '%a';
-- ===================================================================================



-- 3. БД «Комп. фірма». Вкажіть виробника для тих ПК, що мають 
-- жорсткий диск об’ємом не більше 8 Гбайт. Вивести: maker, type, 
-- speed, hd. 
-- ===================================================================================
USE computer_firm;

SELECT p.maker, p.type, pc.speed, pc.hd
FROM PC pc
JOIN Product p ON pc.model = p.model
WHERE pc.hd <= 8;
-- ===================================================================================



-- 4. БД «Комп. фірма». Знайдіть виробників, що випускають одночасно 
-- ПК та ноутбуки (використати операцію IN). Вивести maker. 
-- ===================================================================================
USE computer_firm;

SELECT DISTINCT maker
FROM Product
WHERE type = 'PC'
  AND maker IN (
      SELECT maker
      FROM Product
      WHERE type = 'Laptop'
  );
-- ===================================================================================



-- 5. БД «Кораблі». Знайдіть класи кораблів, у яких хоча б один корабель 
-- був затоплений у битвах. Вивести: class. (Назви класів кораблів визна
-- чати за таблицею Ships, якщо його там немає, тоді  порівнювати чи 
-- його назва не співпадає з назвою класу, тобто він є головним) 
-- ===================================================================================
USE ships_db;

SELECT DISTINCT COALESCE(s.class, o.ship) AS class
FROM Outcomes o
LEFT JOIN Ships s ON o.ship = s.name
LEFT JOIN Classes c ON o.ship = c.class
WHERE o.result = 'sunk'
  AND (s.class IS NOT NULL OR c.class IS NOT NULL);
-- ===================================================================================



-- 6. БД «Кораблі». З таблиці Battles виведіть дати в такому форматі: 
-- рік.число_місяця.день, наприклад, 2001.02.21 (без формату часу). 
-- ===================================================================================
USE ships_db;

SELECT DATE_FORMAT(date, '%Y.%m.%d') AS formatted_date
FROM Battles;
-- ===================================================================================


-- 7. БД «Комп. фірма». Знайдіть виробників найдешевших кольорових 
-- принтерів. Вивести: maker, price. 
-- ===================================================================================
USE computer_firm;

SELECT DISTINCT p.maker, pr.price
FROM Printer pr
JOIN Product p ON pr.model = p.model
WHERE pr.color = 'y'
  AND pr.price = (
      SELECT MIN(price)
      FROM Printer
      WHERE color = 'y'
  );
-- ===================================================================================



-- 8. БД «Комп. фірма». Знайдіть середній розмір жорсткого диску ПК 
-- кожного з тих виробників, які випускають також і принтери. Вивести: 
-- maker, середній розмір жорсткого диску. (Підказка: використовувати 
-- підзапити  в якості обчислювальних стовпців)
-- ===================================================================================
USE computer_firm;

SELECT DISTINCT p.maker,
       (SELECT AVG(pc.hd)
        FROM PC pc
        JOIN Product p2 ON pc.model = p2.model
        WHERE p2.maker = p.maker) AS avg_hd
FROM Product p
WHERE p.maker IN (
    SELECT maker
    FROM Product
    WHERE type = 'Printer'
)
AND p.maker IN (
    SELECT maker
    FROM Product
    WHERE type = 'PC'
);
-- ===================================================================================



-- 9. БД «Кораблі». Визначити назви всіх кораблів із таблиці Ships, які 
-- задовольняють, у крайньому випадку, комбінації будь-яких чотирьох 
-- критеріїв із наступного списку: numGuns=12, bore=16, 
-- displacement=46000, type='bc', country='Gt.Britain', launched=1941, 
-- class='North Carolina'. Вивести: name, numGuns, bore, displacement, 
-- type, country, launched, class. (Підказка: використати для перевірки 
-- умов оператор CASE) 
-- ===================================================================================
USE ships_db;

SELECT s.name, c.numGuns, c.bore, c.displacement, c.type, c.country, s.launched, s.class
FROM Ships s
JOIN Classes c ON s.class = c.class
WHERE (
    (CASE WHEN c.numGuns = 12 THEN 1 ELSE 0 END) +
    (CASE WHEN c.bore = 16 THEN 1 ELSE 0 END) +
    (CASE WHEN c.displacement = 46000 THEN 1 ELSE 0 END) +
    (CASE WHEN c.type = 'bc' THEN 1 ELSE 0 END) +
    (CASE WHEN c.country = 'Gt.Britain' THEN 1 ELSE 0 END) +
    (CASE WHEN s.launched = 1941 THEN 1 ELSE 0 END) +
    (CASE WHEN s.class = 'North Carolina' THEN 1 ELSE 0 END)
) >= 4;
-- ===================================================================================



-- 10. БД «Кораблі». Знайдіть назви всіх кораблів із БД, про які можна 
-- однозначно сказати, що вони були спущені на воду до 1942 р. Виве
-- сти: назву кораблів. (Підказка: використовувати оператор UNION ) 
-- ===================================================================================
USE ships_db;

-- Кораблі з таблиці Ships з відомим року спуску < 1942
SELECT name
FROM Ships
WHERE launched < 1942

UNION

-- Головні кораблі (назва яких є назвою класу), де в інших кораблів того ж класу рік спуску < 1942
SELECT c.class AS name
FROM Classes c
JOIN Ships s ON c.class = s.class
WHERE s.launched < 1942;
==================================================================================