use finanace;

-- Profit by Product and Country
SELECT country, product,
SUM(profit) AS total_profit
FROM financials
GROUP BY country, product;
# country, product, total_profit
-- Canada,  Carretera , 62043
-- Germany,  Carretera , 171958
-- France,  Carretera , 44564
-- Mexico,  Carretera , 26556
-- Germany,  Montana , 30921
-- Canada,  Montana , 47250
-- France,  Montana , 52385
-- Mexico,  Montana , 81526
-- United States of America,  Montana , 30599
-- Canada,  Paseo , 238104
-- Mexico,  Paseo , 92384
-- Germany,  Paseo , 260470
-- France,  Paseo , 74870
-- United States of America,  Paseo , 86692
-- Mexico,  Velo , 40151
-- France,  Velo , 57362
-- Germany,  Velo , 136289
-- United States of America,  Velo , 54063
-- Canada,  Velo , 15960
-- Canada,  VTT , 123168
-- Germany,  VTT , 68508
-- France,  VTT , 272354
-- France,  Amarilla , 281722
-- United States of America,  Amarilla , 74687
-- Germany,  Amarilla , 32709
-- United States of America,  Carretera , 43808
-- United States of America,  VTT , 9203
-- Mexico,  VTT , 32978
-- Mexico,  Amarilla , 15260
-- Canada,  Amarilla , 1714

-- High Discount but Low Profit
SELECT product, SUM(discounts), SUM(profit)
FROM financials
GROUP BY product
ORDER BY SUM(discounts) DESC;
# product, SUM(discounts), SUM(profit)
 -- Paseo , 25368, 752520
--  Velo , 15238, 303825
--  VTT , 14319, 506211
--  Carretera , 10122, 348929
--  Montana , 8367, 242681
--  Amarilla , 6820, 406092

-- Window Function Ranking
SELECT product,
SUM(profit) AS total_profit,
RANK() OVER (ORDER BY SUM(profit) DESC) AS profit_rank
FROM financials
GROUP BY product;
# product, total_profit, profit_rank
--  Paseo , 752520, 1
--  VTT , 506211, 2
--  Amarilla , 406092, 3
--  Carretera , 348929, 4
--  Velo , 303825, 5
--  Montana , 242681, 6

-- Year-over-Year Growth
SELECT year,
SUM(sales) AS revenue
FROM financials
GROUP BY year;
# year, revenue
-- 2014, 8112350
-- 2013, 2187301




