# Teammate video script: salary contribution

Target: approximately 3 minutes. The teammate speaks and records; Tina supplies the SQL outputs and screenshots. These are system/data images, not the class presentation slides.

## Before recording

Tina must first run 03 and the six queries in 05, upload the named screenshots to evidence/m3_screenshots/, and commit the files. Until those captures are added, image links below are pending. Do not describe the local validation log as an AWS screenshot.

Open this GitHub file and each image at a readable size. Record the actual query/output screenshots and charts while reading the narration. If you have database access, you can run the queries live instead. The class presentation script is separate: presentation/Tina_Presentation_Script.md.

## 0:00-0:25: Original data

**Show:** `evidence/m3_screenshots/01_raw_salary_sample.png`

![Original data](../evidence/m3_screenshots/01_raw_salary_sample.png)

**Say:**

This section covers our AI salaries data. The source has fifteen hundred records and twenty-five columns, with recorded periods from January 2025 to March 2026. Here are actual source rows showing the role, salary range and location. We keep the original source values available throughout the pipeline.

## 0:25-0:55: Raw-to-serving counts

**Show:** `evidence/m3_screenshots/02_raw_to_serve_counts.png`

![Raw-to-serving counts](../evidence/m3_screenshots/02_raw_to_serve_counts.png)

**Say:**

The cleaned table retains all fifteen hundred records. Our main comparison uses salaries within their accompanying minimum and maximum. That gives 1,212 records. Excluding Global geography from that subset leaves 1,155 records across thirteen physical countries. Of these, 319 are U.S. records. These are view filters, so the original records remain intact.

## 0:55-1:20: A quality issue and its handling

**Show:** `evidence/m3_screenshots/03_salary_conflict_example.png`

![A quality issue and its handling](../evidence/m3_screenshots/03_salary_conflict_example.png)

**Say:**

This example has a salary of 360 thousand dollars beside a range of 160 to 300 thousand. We preserve the original values and mark the range conflict. The separate validated salary field is null. We do not guess a replacement or clip the salary. The main comparison excludes this record, while the sensitivity comparison keeps it.

## 1:20-1:55: Country result and chart

**Show:** `evidence/m3_screenshots/04_country_salary_summary.png`

![Country result and chart](../evidence/m3_screenshots/04_country_salary_summary.png)

**Say:**

This serving summary reports the record count and median salary for each country. The United States median is 184 thousand dollars, based on 319 records. The UAE follows at 181 thousand, based on 58 records. The chart shows the same values, with counts beside each country. These are nominal U.S. dollar comparisons within this compiled sample.

Then show the matching country chart:

![Country salary medians](../charts/01_country_salary_medians.png)

## 1:55-2:25: U.S. city result and chart

**Show:** `evidence/m3_screenshots/05_us_city_salary_summary.png`

![U.S. city result and chart](../evidence/m3_screenshots/05_us_city_salary_summary.png)

**Say:**

The U.S. city summary covers seven cities. New York has the highest median at 207 thousand dollars, with 32 records. Los Angeles has the lowest at 165 thousand five hundred, with 42 records. The gap is 41 thousand five hundred dollars, about twenty-five percent of the Los Angeles median. The chart uses these same query results.

Then show the matching city chart:

![U.S. city salary medians](../charts/02_us_city_salary_medians.png)

## 2:25-3:00: Sensitivity and limits

**Show:** `evidence/m3_screenshots/06_us_salary_sensitivity.png`

![Sensitivity and limits](../evidence/m3_screenshots/06_us_salary_sensitivity.png)

**Say:**

Including all 515 U.S. records gives a median of 219 thousand dollars. The range check excludes 196 records and gives the main median of 184 thousand. We keep both comparisons visible because the source ranges may be role benchmarks. Individual posting provenance is not independently verified, and we do not adjust for role mix, taxes or living costs. The results are descriptive.

## Wrap up

Save the salary clip, combine it with the other dataset sections, and place the accessible final team video link in the final report.