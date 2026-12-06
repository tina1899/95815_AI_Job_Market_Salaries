-- Tina's screenshot capture list. All blocks are READ-ONLY.
-- Run 03_m3_salary_views.sql first in the existing ai_jobs_product database.
-- Highlight ONE numbered SELECT statement, then Execute script / F5.
-- Capture the SQL and Data Output together before running the next block.

-- CHECK FIRST (no screenshot required).
-- Expected: current database ai_jobs_product; both table names non-NULL.
SELECT current_database() AS database_name,
       to_regclass('m2_ai_salaries.raw_jobs') AS raw_table,
       to_regclass('m2_ai_salaries.cleaned_jobs') AS cleaned_table;

-- SCREENSHOT 01: 01_raw_salary_sample.png
-- Five original records. Source salaries remain text in the raw table.
SELECT job_id, job_title, annual_salary_usd, salary_min_usd,
       salary_max_usd, city, country
FROM m2_ai_salaries.raw_jobs
ORDER BY source_row
LIMIT 5;

-- SCREENSHOT 02: 02_raw_to_serve_counts.png
-- Expected: 1500 | 1500 | 1212 | 1155 | 319.
SELECT raw_rows, cleaned_rows, salary_consistent_rows,
       country_salary_rows, us_salary_rows
FROM m3_ai_salaries.stage_counts;

-- SCREENSHOT 03: 03_salary_conflict_example.png
-- Expected: AIJOB0003 | 360000 | 160000 | 300000 | false | NULL.
SELECT job_id, annual_salary_usd, salary_min_usd, salary_max_usd,
       salary_range_consistent, annual_salary_usd_validated
FROM m2_ai_salaries.cleaned_jobs
WHERE job_id = 'AIJOB0003';

-- SCREENSHOT 04: 04_country_salary_summary.png
-- Expected: 13 rows. First row United States | 319 | 184000.00.
SELECT country_name, n, median_salary_usd
FROM m3_ai_salaries.country_summary
ORDER BY median_salary_usd DESC, country_name;

-- SCREENSHOT 05: 05_us_city_salary_summary.png
-- Expected: seven rows. First New York | 32 | 207000.00.
-- Last Los Angeles | 42 | 165500.00.
SELECT city, n, median_salary_usd
FROM m3_ai_salaries.us_city_summary
ORDER BY median_salary_usd DESC, city;

-- SCREENSHOT 06: 06_us_salary_sensitivity.png
-- Expected: 515 | 219000.00 | 319 | 184000.00 | 196.
SELECT n_all AS all_us_records,
       median_salary_usd_all AS all_us_median,
       n_range_consistent AS eligible_us_records,
       median_salary_usd_range_consistent AS eligible_us_median,
       excluded_n
FROM m3_ai_salaries.country_sensitivity
WHERE country_iso2 = 'US';

-- OPTIONAL EXTRA: 07_serving_record_sample.png
-- Five actual records in the selected serving population.
SELECT job_id, job_title, country_name, city, annual_salary_usd,
       salary_range_consistent, country_is_specific
FROM m3_ai_salaries.salary_records
ORDER BY source_row
LIMIT 5;
