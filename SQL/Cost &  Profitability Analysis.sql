 use finanace;
 
 -- Total Cost (COGS)
 SELECT SUM(cogs) AS total_cost
FROM financials;
# total_cost
-- 7739394

-- Cost by Product
SELECT product, SUM(cogs) AS total_cost
FROM financials
GROUP BY product
ORDER BY total_cost DESC;
# product, total_cost
 -- Paseo , 1938519
--  VTT , 1801312
--  Amarilla , 1351507
--  Velo , 1119027
--  Montana , 888535
--  Carretera , 640494

-- Cost vs Revenue
SELECT 
SUM(sales) AS revenue,
SUM(cogs) AS cost
FROM financials;
# revenue, cost
-- 10299651, 7739394

-- Profit Margin by Product
SELECT product,
SUM(profit)/SUM(sales)*100 AS profit_margin
FROM financials
GROUP BY product
ORDER BY profit_margin DESC;
# product, profit_margin
--  Carretera , 35.2659
--  Paseo , 27.9639
--  Amarilla , 23.1049
--  VTT , 21.9374
--  Montana , 21.4531
--  Velo , 21.3532

-- Profit Margin by Country
SELECT country,
SUM(profit)/SUM(sales)*100 AS margin
FROM financials
GROUP BY country;
# country, margin
-- Canada, 23.3234
-- Germany, 25.3694
-- France, 24.8142
-- Mexico, 28.7095
-- United States of America, 23.3436





