-- Read-only. Run one numbered block at a time in pgAdmin for the video.

-- 1. Original source structure and actual sample records.
SELECT job_id, job_title, annual_salary_usd, salary_min_usd, salary_max_usd, city, country
FROM m2_ai_salaries.raw_jobs ORDER BY source_row LIMIT 5;

-- 2. Cleaning decisions and full raw-to-serve reconciliation.
SELECT check_name, affected_count, decision FROM m2_ai_salaries.quality_checks
ORDER BY check_name;
SELECT * FROM m3_ai_salaries.stage_counts;

-- 3. Trace an excluded salary without losing the original record.
SELECT job_id, annual_salary_usd, salary_min_usd, salary_max_usd,
       salary_range_consistent, annual_salary_usd_validated
FROM m2_ai_salaries.cleaned_jobs WHERE job_id='AIJOB0003';

-- 4. Country result used in chart 1. n is records, not employers.
SELECT * FROM m3_ai_salaries.country_summary
ORDER BY median_salary_usd DESC, country_name;

-- 5. U.S. city result used in chart 2.
SELECT * FROM m3_ai_salaries.us_city_summary
ORDER BY median_salary_usd DESC, city;

-- 6. Sensitivity: compare retaining source salary conflicts against excluding them.
SELECT * FROM m3_ai_salaries.country_sensitivity
ORDER BY median_salary_usd_range_consistent DESC, country_name;
SELECT * FROM m3_ai_salaries.us_city_sensitivity
ORDER BY median_salary_usd_range_consistent DESC, city;

-- 7. Role mix is available to inspect; the published comparisons are unadjusted.
SELECT city, job_title, COUNT(*) AS n
FROM m3_ai_salaries.salary_records WHERE country_iso2='US'
GROUP BY city,job_title ORDER BY city,n DESC,job_title;
