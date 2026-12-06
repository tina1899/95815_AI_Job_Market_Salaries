# Salary video walkthrough - read and scroll

**Length: about 3-4 minutes.** Salary segment only; this is separate from the class presentation.

## Before recording - one page only

1. Stay on this page. Every screenshot and its narration are below, in recording order.
2. Record the actual database screenshot in each section. Read only the paragraph under **READ ALOUD**; do not read the headings or pointer instructions.
3. After each paragraph, pause briefly and scroll to the next screenshot. There are six sections. No other files or charts need to be opened, and no code needs to be run for this recording.
4. For an easier side-by-side view, download `Salary_Recording_One_File.html` from the repository root and open it in Chrome or Edge. It contains all six screenshots and the same narration, works offline and has a Next button. Record the screenshot area while reading the narration panel.

The images below are Tina's captured PostgreSQL query outputs. The narration covers the source, raw and cleaned layers, quality handling, serving results and limitations. Approximate timestamps are guides, not hard cutoffs. The uploaded image filenames currently end in `.png.png`; these links intentionally match those files.

---

## 1. Original data (0:00-0:35)

**SHOW:** Keep this screenshot visible. Point to the role, salary, range and location columns.

![1. Original data](../../95815_AI_Job_Market_Salaries/evidence/m3_screenshots/01_raw_salary_sample.png.png)

**READ ALOUD:**

> Our salary question is how pay varies across countries and U.S. cities. We used the AI Jobs Market Salaries dataset from Kaggle: fifteen hundred records and twenty-five columns, covering January twenty twenty-five to March twenty twenty-six. These five original PostgreSQL records show the job title, annual salary, salary range and location. The raw source fields are stored as text to preserve the original values.

**NEXT:** Pause briefly, then move to the next screenshot.

---

## 2. Raw, clean and ready to compare (0:35-1:15)

**SHOW:** Keep this screenshot visible. Follow the five count columns from left to right.

![2. Raw, clean and ready to compare](../../95815_AI_Job_Market_Salaries/evidence/m3_screenshots/02_raw_to_serve_counts.png.png)

**READ ALOUD:**

> These counts check each pipeline stage. Both raw and cleaned tables contain fifteen hundred rows. Cleaning converts data types, standardizes countries and adds quality flags. For the main comparison, we keep salaries that fall within their listed range, leaving twelve hundred and twelve records. We then remove records labelled Global, because they cannot represent a specific country. That leaves eleven hundred and fifty-five records across thirteen countries, including three hundred and nineteen U.S. records. These are filters in analysis views; the original rows are still retained.

**NEXT:** Pause briefly, then move to the next screenshot.

---

## 3. A quality issue and our decision (1:15-1:50)

**SHOW:** Keep this screenshot visible. Point to 360000, the 160000-300000 range, false, and NULL.

![3. A quality issue and our decision](../../95815_AI_Job_Market_Salaries/evidence/m3_screenshots/03_salary_conflict_example.png.png)

**READ ALOUD:**

> Here is a quality issue. The annual salary is three hundred and sixty thousand dollars, but the listed range ends at three hundred thousand. We do not guess a replacement. We keep the original salary, mark the range check as false and leave the separate validated salary field null. The cleaned table keeps this record, while the main comparison excludes it. We also keep an unfiltered comparison to check how this decision affects the results.

**NEXT:** Pause briefly, then move to the next screenshot.

---

## 4. Country results (1:50-2:20)

**SHOW:** Keep this screenshot visible. Point to the United States and UAE rows; n is the record count.

![4. Country results](../../95815_AI_Job_Market_Salaries/evidence/m3_screenshots/04_country_salary_summary.png.png)

**READ ALOUD:**

> The serving layer groups the eligible records by country. Each row shows the record count and median annual salary in U.S. dollars. The United States has the highest sample median at one hundred and eighty-four thousand dollars, based on three hundred and nineteen records. The UAE follows at one hundred and eighty-one thousand dollars, based on fifty-eight records. 

**NEXT:** Pause briefly, then move to the next screenshot.

---

## 5. U.S. city results (2:20-2:50)

**SHOW:** Keep this screenshot visible. Point to New York at the top and Los Angeles at the bottom.

![5. U.S. city results](../../95815_AI_Job_Market_Salaries/evidence/m3_screenshots/05_us_city_salary_summary.png.png)

**READ ALOUD:**

> The U.S. summary covers seven cities. New York has the highest median at two hundred and seven thousand dollars, based on thirty-two records. Los Angeles has the lowest at one hundred and sixty-five thousand five hundred dollars, based on forty-two records. The difference is forty-one thousand five hundred dollars, or about twenty-five percent of the Los Angeles median. These are sample-level comparisons.

**NEXT:** Pause briefly, then move to the next screenshot.

---

## 6. Check the filter and explain the limits (2:50-3:40)

**SHOW:** Keep this screenshot visible. Compare 515 / 219000 with 319 / 184000; then point to 196 excluded.

![6. Check the filter and explain the limits](../../95815_AI_Job_Market_Salaries/evidence/m3_screenshots/06_us_salary_sensitivity.png.png)

**READ ALOUD:**

> Finally, we checked the salary filter’s effect. Across all five hundred and fifteen U.S. records, the median is two hundred and nineteen thousand dollars. After excluding one hundred and ninety-six records with range conflicts, it becomes one hundred and eighty-four thousand. We show both results because the source ranges may be role benchmarks, rather than strict limits. The data is compiled, and individual posting provenance is not independently verified. We also do not adjust for job level, role mix, taxes or living costs. The findings describe this dataset; they do not prove that moving to a particular location will increase someone’s pay.

**NEXT:** Pause briefly, then move to the next screenshot.

---

**Finish:** Stop the salary clip and send it to the teammate assembling the final team video. No slides or extra chart files are needed for this segment.
