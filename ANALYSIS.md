# Retail Sales Analysis with SQL

Analysis of 9,994 retail orders (2014-2017) in SQLite, answering five business questions about profit.

## Questions
1. Which categories actually make money?
2. At what discount level does profit turn negative?
3. Which cities lose the most money?
4. What share of orders are returned, and does profit account for it?
5. Is revenue seasonal?

## Findings
1. Furniture earns almost the same revenue as Office Supplies (742k vs 719k) but a 2.5% margin against 17%.
2. Average profit turns negative once the discount goes above 20%.
3. Philadelphia (-13,838) and Houston (-10,153) are the biggest loss-making cities.
4. 800 orders (8%) were returned, yet profit on returned orders is still +23,232, so the profit column ignores returns.
5. Revenue peaks in the last quarter in three of the four years.

## Data
Retail Supply Chain Sales Dataset, 9,994 rows. The CSV is not included here; download it from the source and load it into SQLite.
https://www.kaggle.com/datasets/shandeep777/retail-supply-chain-sales-dataset?resource=download

## Files
- queries.sql: the query behind each finding

## Caveats
- The profit column does not account for returns, so real profit is lower than reported.
- Discount is stored as a fraction: 0.2 means 20%.


-----------------------------------
AI was used in this document for a more clear and improved reading
