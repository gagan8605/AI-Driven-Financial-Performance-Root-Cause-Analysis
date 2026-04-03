use finanace ;

-- Sales by Country 
SELECT country, SUM(sales) AS total_sales                  
FROM financials                       
GROUP BY country
ORDER BY total_sales DESC;
# country, total_sales
-- France, 3156487
-- Germany, 2762601
-- Canada, 2093345
-- United States of America, 1281086
-- Mexico, 1006132


-- Profit by Country
SELECT country, SUM(profit) AS total_profit
FROM financials
GROUP BY country
ORDER BY total_profit DESC;

# country, total_profit
-- France, 783257
-- Germany, 700855
-- Canada, 488239
-- United States of America, 299052
-- Mexico, 288855

-- Lowest Performing Country
SELECT country, SUM(profit) AS total_profit
FROM financials
GROUP BY country
ORDER BY total_profit ASC
LIMIT 1;

# country, total_profit
-- Mexico, 288855






