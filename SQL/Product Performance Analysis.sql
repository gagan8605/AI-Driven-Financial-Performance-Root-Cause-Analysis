use finanace ;

-- Sales by Product
SELECT product, SUM(sales) AS total_sales
FROM financials
GROUP BY product
ORDER BY total_sales DESC;
# product, total_sales
 -- Paseo , 2691038
--  VTT , 2307523
--  Amarilla , 1757599
--  Velo , 1422852
--  Montana , 1131216
--  Carretera , 989423

-- Profit by Product
SELECT product, SUM(profit) AS total_profit
FROM financials
GROUP BY product
ORDER BY total_profit DESC;
# product, total_profit
--  Paseo , 752520
--  VTT , 506211
--  Amarilla , 406092
--  Carretera , 348929
--  Velo , 303825
--  Montana , 242681


-- Worst Performing Product
SELECT product, SUM(profit) AS total_profit
FROM financials
GROUP BY product
ORDER BY total_profit ASC
LIMIT 3;
# product, total_profit
--  Montana , 242681
--  Velo , 303825
--  Carretera , 348929





