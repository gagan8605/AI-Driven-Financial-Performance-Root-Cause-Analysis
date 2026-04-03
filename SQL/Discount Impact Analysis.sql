-- Discount Impact Analysis
use finanace;

-- Profit by Discount Band
SELECT "discount band", SUM(profit) AS profit
FROM financials
GROUP BY "discount band";
# discount band, profit
-- discount band, 2560258

-- Profit Margin by Discount Level
SELECT "discount band",
SUM(profit)/SUM(sales)*100 AS margin
FROM financials
GROUP BY "discount band";
# discount band, margin
-- discount band, 24.8577



