-- Tina Joshi, M3: salary comparisons. Run after the existing M2 load.
-- Adds only views in a dedicated M3 schema; source and cleaned rows stay intact.
-- PostgreSQL 16+. Safe to rerun after successful creation.
BEGIN;
CREATE SCHEMA IF NOT EXISTS m3_ai_salaries;

DO $$
BEGIN
  IF to_regclass('m2_ai_salaries.cleaned_jobs') IS NULL THEN
    RAISE EXCEPTION 'Missing M2 tables. Use the existing populated database or run 01 in a fresh database.';
  END IF;
  IF (SELECT COUNT(*) FROM m2_ai_salaries.cleaned_jobs) <> 1500 THEN
    RAISE EXCEPTION 'Unexpected source snapshot: expected 1500 cleaned rows.';
  END IF;
END $$;

CREATE OR REPLACE VIEW m3_ai_salaries.salary_records AS
SELECT c.*
FROM m2_ai_salaries.cleaned_jobs c
WHERE c.salary_range_consistent AND c.country_is_specific;

CREATE OR REPLACE VIEW m3_ai_salaries.country_summary AS
SELECT country_iso2, country_name, COUNT(*) AS n,
       ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY annual_salary_usd))::numeric, 2) AS median_salary_usd,
       ROUND(AVG(annual_salary_usd)::numeric, 2) AS mean_salary_usd,
       ROUND((percentile_cont(0.25) WITHIN GROUP (ORDER BY annual_salary_usd))::numeric, 2) AS p25_salary_usd,
       ROUND((percentile_cont(0.75) WITHIN GROUP (ORDER BY annual_salary_usd))::numeric, 2) AS p75_salary_usd
FROM m3_ai_salaries.salary_records
GROUP BY country_iso2, country_name;

CREATE OR REPLACE VIEW m3_ai_salaries.us_city_summary AS
SELECT city, COUNT(*) AS n,
       ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY annual_salary_usd))::numeric, 2) AS median_salary_usd,
       ROUND(AVG(annual_salary_usd)::numeric, 2) AS mean_salary_usd,
       ROUND((percentile_cont(0.25) WITHIN GROUP (ORDER BY annual_salary_usd))::numeric, 2) AS p25_salary_usd,
       ROUND((percentile_cont(0.75) WITHIN GROUP (ORDER BY annual_salary_usd))::numeric, 2) AS p75_salary_usd
FROM m3_ai_salaries.salary_records
WHERE country_iso2 = 'US'
GROUP BY city;

CREATE OR REPLACE VIEW m3_ai_salaries.country_sensitivity AS
WITH a AS (
 SELECT country_iso2, country_name, COUNT(*) AS n_all,
        ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY annual_salary_usd))::numeric,2) AS median_salary_usd_all
 FROM m2_ai_salaries.cleaned_jobs WHERE country_is_specific
 GROUP BY country_iso2, country_name
)
SELECT a.*, b.n AS n_range_consistent, b.median_salary_usd AS median_salary_usd_range_consistent,
       a.n_all-b.n AS excluded_n, ROUND(100.0*(a.n_all-b.n)/a.n_all,2) AS excluded_pct
FROM a JOIN m3_ai_salaries.country_summary b USING (country_iso2,country_name);

CREATE OR REPLACE VIEW m3_ai_salaries.us_city_sensitivity AS
WITH a AS (
 SELECT city, COUNT(*) AS n_all,
        ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY annual_salary_usd))::numeric,2) AS median_salary_usd_all
 FROM m2_ai_salaries.cleaned_jobs WHERE country_iso2='US'
 GROUP BY city
)
SELECT a.*, b.n AS n_range_consistent, b.median_salary_usd AS median_salary_usd_range_consistent,
       a.n_all-b.n AS excluded_n, ROUND(100.0*(a.n_all-b.n)/a.n_all,2) AS excluded_pct
FROM a JOIN m3_ai_salaries.us_city_summary b USING (city);

CREATE OR REPLACE VIEW m3_ai_salaries.stage_counts AS
SELECT (SELECT COUNT(*) FROM m2_ai_salaries.raw_jobs) AS raw_rows,
       (SELECT COUNT(*) FROM m2_ai_salaries.cleaned_jobs) AS cleaned_rows,
       (SELECT COUNT(*) FROM m2_ai_salaries.cleaned_jobs WHERE salary_range_consistent) AS salary_consistent_rows,
       (SELECT COUNT(*) FROM m3_ai_salaries.salary_records) AS country_salary_rows,
       (SELECT COUNT(*) FROM m3_ai_salaries.salary_records WHERE country_iso2='US') AS us_salary_rows;

DO $$
BEGIN
  IF (SELECT COUNT(*) FROM m3_ai_salaries.salary_records) <> 1155
     OR (SELECT SUM(n) FROM m3_ai_salaries.country_summary) <> 1155
     OR (SELECT SUM(n) FROM m3_ai_salaries.us_city_summary) <> 319 THEN
    RAISE EXCEPTION 'Serving-view reconciliation failed for the pinned dataset.';
  END IF;
END $$;
COMMIT;
SELECT * FROM m3_ai_salaries.stage_counts;
