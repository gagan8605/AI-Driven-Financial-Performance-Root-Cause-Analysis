use finanace ;

-- Business Questions 

-- Total Company Revenue

SELECT SUM(sales) AS total_revenue FROM financials ; 
-- # total_revenue
-- '10299651'


-- Total Profit

SELECT SUM(profit) AS total_profit FROM financials;
-- # total_profit
-- '2560258'


-- Overall Profit Margin

SELECT 
SUM(profit)/SUM(sales)*100 AS profit_margin_percent
FROM financials;
-- # profit_margin_percent
-- 24.8577

-- Revenue by Year

SELECT year, SUM(sales) AS revenue
FROM financials
GROUP BY year
ORDER BY year;
-- # year, revenue
-- 2014, 8112350
-- 2013, 2187301

-- Profit by Year
SELECT year, SUM(profit) AS profit
FROM financials
GROUP BY year;
-- # year, profit
-- 2014, 2013756
-- 2013, 546502











