# Tina: pgAdmin screenshots and teammate handoff

Tina runs the SQL and captures the evidence. The teammate narrates and records the video.

## 1. Download and extract the new GitHub update

Extract Tina_GitHub_M3_Update.zip. Open the folder 95815_AI_Job_Market_Salaries inside it. The instructions below use that as the project folder. Leave the folders and filenames intact. You will add six actual pgAdmin screenshots to evidence/m3_screenshots/.

## 2. Open the existing database in pgAdmin

Open pgAdmin. In the left Browser/Object Explorer, expand Servers, then your existing de-postgres server, then Databases. Use the same server connection and saved credentials as M2. Locate ai_jobs_product. Right-click that database and choose Query Tool. You run SQL in this database-level editor; you do not paste it into a table or manually create tables.

## 3. Check that you selected the M2 database

Paste the check below into the Query Tool, select it and click Execute script (F5). Data Output should show ai_jobs_product and both table names. If either table is NULL, stop and check the selected database/server. Do not rerun the old M2 load just to make the check pass.

```sql
SELECT current_database() AS database_name,
       to_regclass('m2_ai_salaries.raw_jobs') AS raw_table,
       to_regclass('m2_ai_salaries.cleaned_jobs') AS cleaned_table;
```

## 4. Run the new setup script once

In Query Tool, choose Open File (Ctrl+O) and open sql/03_m3_salary_views.sql. Click inside the SQL editor, press Ctrl+A, then Execute script (F5) so the entire file runs. It adds six views in m3_ai_salaries and leaves the M2 data intact. The last Data Output result should be 1500, 1500, 1212, 1155, 319. Do not run 01_pgadmin_load_and_clean.sql again in this populated database.

## 5. Refresh the database tree

Under ai_jobs_product, right-click Schemas and Refresh. Expand m3_ai_salaries, then Views. You should see salary_records, country_summary, us_city_summary, country_sensitivity, us_city_sensitivity and stage_counts. You can inspect them, but use the numbered queries for clean screenshots.

## Capture the six screenshots

Open sql/05_m3_screenshot_queries.sql in Query Tool. For each numbered screenshot, highlight only that complete SELECT statement and click Execute script (F5). Do not run all blocks together: the next result can replace the previous Data Output. Enlarge the bottom Data Output pane and widen columns so the headers and values are readable. Capture the query and output together with Windows+Shift+S, then save the image to evidence/m3_screenshots/ using the exact filename shown. Save one image before running the next query. No video recording is required from Tina.

### Screenshot 1: Original salary rows

Save as `evidence/m3_screenshots/01_raw_salary_sample.png`.

```sql
SELECT job_id, job_title, annual_salary_usd, salary_min_usd,
       salary_max_usd, city, country
FROM m2_ai_salaries.raw_jobs
ORDER BY source_row
LIMIT 5;
```

Expected: Five rows. The source contains 25 columns; this query shows the main fields.

### Screenshot 2: Pipeline counts

Save as `evidence/m3_screenshots/02_raw_to_serve_counts.png`.

```sql
SELECT raw_rows, cleaned_rows, salary_consistent_rows,
       country_salary_rows, us_salary_rows
FROM m3_ai_salaries.stage_counts;
```

Expected: One row: 1500, 1500, 1212, 1155, 319 in that order.

### Screenshot 3: A retained salary conflict

Save as `evidence/m3_screenshots/03_salary_conflict_example.png`.

```sql
SELECT job_id, annual_salary_usd, salary_min_usd, salary_max_usd,
       salary_range_consistent, annual_salary_usd_validated
FROM m2_ai_salaries.cleaned_jobs
WHERE job_id = 'AIJOB0003';
```

Expected: One row: AIJOB0003, 360000, 160000, 300000, false, NULL. A blank cell may represent NULL.

### Screenshot 4: Country medians

Save as `evidence/m3_screenshots/04_country_salary_summary.png`.

```sql
SELECT country_name, n, median_salary_usd
FROM m3_ai_salaries.country_summary
ORDER BY median_salary_usd DESC, country_name;
```

Expected: 13 rows. First: United States, 319, 184000.00. Next: United Arab Emirates, 58, 181000.00.

### Screenshot 5: U.S. city medians

Save as `evidence/m3_screenshots/05_us_city_salary_summary.png`.

```sql
SELECT city, n, median_salary_usd
FROM m3_ai_salaries.us_city_summary
ORDER BY median_salary_usd DESC, city;
```

Expected: Seven rows. First: New York, 32, 207000.00. Last: Los Angeles, 42, 165500.00.

### Screenshot 6: Effect of the salary filter

Save as `evidence/m3_screenshots/06_us_salary_sensitivity.png`.

```sql
SELECT n_all AS all_us_records,
       median_salary_usd_all AS all_us_median,
       n_range_consistent AS eligible_us_records,
       median_salary_usd_range_consistent AS eligible_us_median,
       excluded_n
FROM m3_ai_salaries.country_sensitivity
WHERE country_iso2 = 'US';
```

Expected: One row: 515, 219000.00, 319, 184000.00, 196.

## 6. Upload your completed handoff to GitHub

After saving all six images in the extracted project folder, open https://github.com/tina1899/95815_AI_Job_Market_Salaries at the repository root. Choose Add file, then Upload files. Drag the extracted README.md and the 95815_AI_Job_Market_Salaries folder into the upload area. Do not drag the ZIP or its enclosing extraction folder. Review the paths, then commit with: Add final salary analysis and teammate video handoff. This merges files into the existing project folder.

## 7. Check the upload

Open 95815_AI_Job_Market_Salaries/video/Teammate_Salary_Video_Script.md on GitHub. Check that all six screenshots render, the country/city charts open, and the narration is readable. Also check docs/Tina_PgAdmin_Screenshot_Steps.md and sql/05_m3_screenshot_queries.sql. The staged update has not been pushed by the assistant; the web upload is the publishing step.

## 8. Tell the teammate what to do

Give the teammate the GitHub link to video/Teammate_Salary_Video_Script.md. They record the actual screenshot/data walkthrough while reading its narration, showing each image and the two charts in sequence. They can do this from GitHub without your database login. If they already have database access, they can instead run the same queries live. They combine the clip with the rest of the team video and add the final video link to the shared report.

## If something fails

If a transaction is aborted, run ROLLBACK; once, then address the first error before rerunning 03. If a relation does not exist, confirm ai_jobs_product and the two m2_ai_salaries tables, then run 03. If expected counts differ, keep the actual output and ask for a check before changing data. If labels are cut off, widen the columns or enlarge Data Output. If a file appears in the wrong GitHub folder, cancel the upload and start again at the repository root.

## pgAdmin references

https://www.pgadmin.org/docs/pgadmin4/latest/query_tool.html

https://www.pgadmin.org/docs/pgadmin4/latest/query_tool_toolbar.html