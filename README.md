# SQL Sales Analytics: Digital Music Store

**Fifteen business questions answered in SQL for a digital music retailer: revenue trends, markets, customers, sales team, products and basket behaviour.**

The data is the [Chinook](https://github.com/lerocha/chinook-database) sample database (SQLite, MIT licence). It models a real online store with 11 related tables: customers, invoices, invoice lines, tracks, albums, artists, genres, media types, playlists and employees. It is a sample dataset, so the point of this project is the analysis method and the SQL. The findings describe the sample data, not a real company.

**Tools:** SQL (SQLite) · Python (pandas, Matplotlib) to run the queries and chart the results

**SQL techniques used:** multi-table JOINs · CTEs (`WITH`) · aggregation with `GROUP BY` / `HAVING` · window functions (`LAG`, `RANK`, `NTILE`, running totals, moving averages) · `CASE` segmentation · subqueries · date functions

---

## Key findings

| Question | Answer |
|---|---|
| Business size (2021–2025) | **$2,328.60** revenue from **412 invoices**, **59 customers** in **24 countries**; average invoice **$5.65** |
| Growth | Revenue is flat at about $450–480 a year, and fell **5.6%** in 2025 |
| Customer acquisition | **All 59 customers were first acquired in 2021–2022.** No new customers have been won since |
| Markets | The USA (22.5%) and Canada (13.1%) bring in 36% of revenue; the top five countries bring in 59% |
| Products | Rock earns **35.5%** of revenue, and four genres (Rock, Latin, Metal, Alternative & Punk) earn **73.5%** |
| Basket size | Invoices with 10+ tracks are **14% of invoices but 38% of revenue**; single-track invoices are 14% of invoices and only 3% of revenue |
| Customers at risk | **14 high-value customers** have not bought for about 11 months on average; together they are worth **$579** (25% of revenue) |
| Catalogue | **1,519 of 3,503 tracks (43%)** have never sold |

### What I would recommend to the business

1. **Fix acquisition first.** Revenue is flat because the customer base stopped growing in 2022. A referral offer or new-market campaign matters more than squeezing existing customers.
2. **Win back the "high value, at risk" segment** (Q11) with a targeted offer. They spend as much as the best customers but have gone quiet.
3. **Push bigger baskets.** Album bundles and "complete the album" prompts move customers into the 10+ track group, which brings in the most revenue per invoice.
4. **Prune or promote the dead catalogue.** 43% of tracks have never sold; feature them in playlists or remove them to simplify the store.

## Charts

![Monthly revenue](charts/01_monthly_revenue.png)
![Revenue by country](charts/02_revenue_by_country.png)
![Genre share](charts/03_genre_share.png)
![Basket size](charts/04_basket_size.png)

## The 15 questions

| # | Question | Techniques |
|---|---|---|
| 1 | [Headline numbers](sql/01_business_overview.sql) | aggregation, subquery |
| 2 | [Annual revenue and year-on-year growth](sql/02_annual_revenue_growth.sql) | CTE, `LAG` |
| 3 | [Monthly trend with 3-month moving average and running total](sql/03_monthly_trend_moving_average.sql) | window frames |
| 4 | [Revenue and revenue per customer by country](sql/04_revenue_by_country.sql) | JOIN, share of total |
| 5 | [Top 10 customers and their support rep](sql/05_top_customers.sql) | `RANK`, LEFT JOIN |
| 6 | [Sales rep performance](sql/06_sales_rep_performance.sql) | multi-table JOIN |
| 7 | [Revenue by genre with cumulative share](sql/07_genre_performance.sql) | running sum window |
| 8 | [Top 10 artists](sql/08_top_artists.sql) | 4-table JOIN |
| 9 | [Audio vs video revenue](sql/09_media_type_revenue.sql) | aggregation |
| 10 | [Purchase frequency and days between purchases](sql/10_purchase_frequency.sql) | `LAG` with `PARTITION BY`, `JULIANDAY` |
| 11 | [RFM customer segmentation](sql/11_rfm_segmentation.sql) | `NTILE`, `CASE` |
| 12 | [Customer cohorts by first purchase year](sql/12_cohort_revenue.sql) | CTE, conditional aggregation |
| 13 | [Unsold catalogue by genre](sql/13_unsold_catalogue.sql) | anti-join, `HAVING` |
| 14 | [Revenue concentration by customer quintile](sql/14_revenue_concentration.sql) | `NTILE` |
| 15 | [Basket size vs revenue](sql/15_basket_size.sql) | CTE, `CASE` banding |

Full outputs for every query are in [RESULTS.md](RESULTS.md) and the `results/` folder (CSV).

## How to run

```bash
git clone https://github.com/DIGeagh/sql-sales-analytics.git
cd sql-sales-analytics
pip install -r requirements.txt
python src/run_queries.py   # runs every query in sql/, writes results/ and RESULTS.md
python src/make_charts.py   # builds the charts in charts/
```

Each `.sql` file also runs on its own in any SQLite client (for example DB Browser for SQLite or `sqlite3 data/chinook.sqlite < sql/02_annual_revenue_growth.sql`).

## Notes and limitations

- Chinook is a sample database with generated transactions, so some patterns are unusually regular (for example, 58 of the 59 customers have exactly seven invoices, which is why revenue is spread evenly across customers in Q14).
- "Recency" in Q11 is measured from the last invoice date in the data (22 December 2025), not today's date.

## Author

**Darlington Itai Gavi**, data analyst and economist ([LinkedIn](https://www.linkedin.com/in/darlington-gavi-30a515167))
