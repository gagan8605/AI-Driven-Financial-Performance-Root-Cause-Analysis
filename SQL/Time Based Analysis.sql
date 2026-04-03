-- Time Based Analysis

use finanace;

-- Monthly Sales Trend
SELECT "month name", SUM(sales) AS total_sales
FROM financials
GROUP BY "month name";
# month name, total_sales
-- month name, 10299651

-- Best Sales Month
SELECT "month name", SUM(sales) AS total_sales
FROM financials
GROUP BY "month name"
ORDER BY total_sales DESC
LIMIT 1;
# month name, total_sales
-- month name, 10299651



