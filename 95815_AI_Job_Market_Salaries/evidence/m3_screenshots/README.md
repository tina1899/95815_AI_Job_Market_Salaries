# M3 pgAdmin screenshot evidence
Status: awaiting Tina's actual captures. The screenshot PNG files have not been created or supplied yet. SQL was checked locally; no AWS screenshots are fabricated.
Run ../../sql/03_m3_salary_views.sql first, then the six numbered SELECT statements in ../../sql/05_m3_screenshot_queries.sql. Full steps: ../../docs/Tina_PgAdmin_Screenshot_Steps.md.
| Filename | What must be visible | Expected result |
|---|---|---|
| 01_raw_salary_sample.png | Original salary rows, SQL and Data Output | Five rows. The source contains 25 columns; this query shows the main fields. |
| 02_raw_to_serve_counts.png | Pipeline counts, SQL and Data Output | One row: 1500, 1500, 1212, 1155, 319 in that order. |
| 03_salary_conflict_example.png | A retained salary conflict, SQL and Data Output | One row: AIJOB0003, 360000, 160000, 300000, false, NULL. A blank cell may represent NULL. |
| 04_country_salary_summary.png | Country medians, SQL and Data Output | 13 rows. First: United States, 319, 184000.00. Next: United Arab Emirates, 58, 181000.00. |
| 05_us_city_salary_summary.png | U.S. city medians, SQL and Data Output | Seven rows. First: New York, 32, 207000.00. Last: Los Angeles, 42, 165500.00. |
| 06_us_salary_sensitivity.png | Effect of the salary filter, SQL and Data Output | One row: 515, 219000.00, 319, 184000.00, 196. |
Use the exact lowercase filenames. Save real pgAdmin captures, with readable column headers and values. After upload, the video script renders them inline.