# AI Job Market - Salaries

Tina Joshi, 95-815 Data Engineering, Team 2. Final salary contribution for Milestone 3.

This project preserves the original salary data, documents quality decisions, and compares pay across countries and U.S. cities using Python and PostgreSQL. The final analysis uses 1,155 range-consistent records with physical country labels, including 319 U.S. records.

## Main findings

- U.S. sample median: **$184,000**. UAE: **$181,000**.
- New York: **$207,000** (n=32). Los Angeles: **$165,500** (n=42).
- The city median gap is **$41,500**, or **25.1%** of the Los Angeles median.
- The salary-range rule changes the U.S. median from **$219,000** across all 515 U.S. records to **$184,000** across 319 range-consistent records. The source values remain available.

These are unadjusted descriptive results from a compiled January 2025-March 2026 sample. Individual posting provenance is not independently verified. They do not establish causal salary effects or representative market rankings.

## Record the salary video

Open [RECORD_SALARY_HERE.md](RECORD_SALARY_HERE.md). All six actual database screenshots and the simpler 3-4 minute narration are on one page. For a side-by-side view, download [Salary_Recording_One_File.html](Salary_Recording_One_File.html) and open it locally; it works offline.

## Final deliverables

- [Full instructions and methodology](95815_AI_Job_Market_Salaries/README.md)
- [Final salary report PDF](95815_AI_Job_Market_Salaries/report/Tina_Salary_Report_Section.pdf) and [editable Word section](95815_AI_Job_Market_Salaries/report/Tina_Salary_Report_Section.docx)
- [Salary slides PDF](95815_AI_Job_Market_Salaries/presentation/Tina_Salary_Slides.pdf) and [speaking script](95815_AI_Job_Market_Salaries/presentation/Tina_Presentation_Script.pdf)
- [Teammate video script and screenshot sequence](95815_AI_Job_Market_Salaries/video/Teammate_Salary_Video_Script.md)
- [Detailed pgAdmin and screenshot steps](95815_AI_Job_Market_Salaries/docs/Tina_PgAdmin_Screenshot_Steps.md)
- [SQL scripts](95815_AI_Job_Market_Salaries/sql/) and [Python scripts](95815_AI_Job_Market_Salaries/scripts/)
- [Executed M3 notebook](95815_AI_Job_Market_Salaries/notebooks/AI_Jobs_Salaries_M3_Executed.ipynb)
- [Charts](95815_AI_Job_Market_Salaries/charts/) and [analysis outputs](95815_AI_Job_Market_Salaries/analysis/)
- [Original data](95815_AI_Job_Market_Salaries/raw/), [cleaned data](95815_AI_Job_Market_Salaries/cleaned/), [quality logs](95815_AI_Job_Market_Salaries/quality/) and [execution evidence](95815_AI_Job_Market_Salaries/evidence/)

## Reproduce

```bash
cd 95815_AI_Job_Market_Salaries
python -m pip install -r requirements.txt
python scripts/analyze_salaries.py
```

The original source is checksum-pinned. All 1,500 raw and cleaned records remain preserved. New M3 SQL matches the Python outputs in local PostgreSQL 16.2. Earlier AWS ingestion evidence and Tina’s six supplied M3 pgAdmin captures are retained separately from the local PostgreSQL validation log. The teammate narrates the actual query outputs using the single-page recording guide.

![Country salary medians](95815_AI_Job_Market_Salaries/charts/01_country_salary_medians.png)

![U.S. city salary medians](95815_AI_Job_Market_Salaries/charts/02_us_city_salary_medians.png)
