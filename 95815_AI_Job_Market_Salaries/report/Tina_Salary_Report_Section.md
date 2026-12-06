# Dataset 1: AI Jobs Market Salaries

Tina Joshi - Question 2: How does pay for AI-related roles vary across countries and U.S. cities?

## Source, structure and relevance

We use version 1 of AI Jobs Market 2025-2026 | Salaries, published by Syed Ali Taqi on Kaggle and downloaded on November 22, 2026. The original CSV has 1,500 records and 25 columns (383,900 bytes). It covers January 2025-March 2026, 25 role titles and 13 physical countries plus Global. The publisher reports CC0 licensing and describes a compilation of salary reports and market research.

The fields include role, experience, education, annual salary and range in USD, city/country, work mode and pipe-separated skills. This source supports location comparisons. It has no employer names or original posting URLs, so company matching uses the other datasets.

## Pipeline and storage

Stage / object | Grain and purpose | Rows

m2_ai_salaries.raw_jobs | Original record, source fields as TEXT | 1,500

m2_ai_salaries.cleaned_jobs | Typed record, source values and quality flags | 1,500

m3_ai_salaries.salary_records | Range-consistent salary and physical country | 1,155

country_summary / us_city_summary | One row per country / U.S. city | 13 / 7

PostgreSQL suits the fixed schema, type checks and grouped comparisons. Original files remain unchanged. The M3 SQL adds rerunnable serving views in a separate schema and checks that group totals reconcile. Python exports the same summaries and charts; the new SQL is compared against those outputs in local PostgreSQL.

## Quality decisions and analysis method

All 1,500 records remain in the cleaned table. We found no missing source cells or duplicate IDs/rows. Cleaning removed 120 repeated skill tokens from 119 records. We retained and flagged 288 salary-range conflicts, 1,099 experience-label conflicts and 61 salary-tier boundary disagreements. No values were imputed or salaries clipped.

For the main pay comparison, we select salaries within their accompanying range: 1,212 records. We then exclude the 57 Global records still in that subset, leaving 1,155 records, including 319 U.S. records. Global occurs in 82 records before the salary filter. We report medians, counts, means and quartiles. Results pool roles and periods without adjustment.

# Country salary comparison

Figure 1. Median annual salary in USD, January 2025-March 2026. Range-consistent records with physical country labels, n = 1,155. Counts appear beside each country.

![Salary comparison](../charts/01_country_salary_medians.png)

The United States has the highest sample median at $184,000 (n = 319), followed closely by the United Arab Emirates at $181,000 (n = 58). Australia is $174,000 (n = 71). India and China both have medians of $140,000, with 57 and 87 records respectively. These are nominal USD comparisons within the compiled sample.

## Sensitivity to the salary-range check

Including all 515 U.S. records gives a median of $219,000. The conservative range check excludes 196 U.S. records (38.1%) and lowers the median to $184,000, a $35,000 difference. Exclusion rates differ across countries. We therefore provide summaries with and without the check in the code outputs.

The range conflict is an uncertainty, rather than proof that a source salary is wrong: the accompanying bounds may describe role benchmarks. The main chart follows a documented conservative rule, and the original values remain available for comparison.

# U.S. city comparison and interpretation

Figure 2. Median annual salary in USD for seven U.S. cities, January 2025-March 2026. Range-consistent records, n = 319. Counts appear beside each city.

![Salary comparison](../charts/02_us_city_salary_medians.png)

New York has the highest city median at $207,000 (n = 32), followed by San Francisco at $196,000 (n = 47). Los Angeles has the lowest at $165,500 (n = 42). The gap between New York and Los Angeles is $41,500, or 25.1% of the Los Angeles median. The other medians are Chicago $189,500, Seattle $188,000, Boston $186,000 and Austin $178,500.

## What the findings mean and their limits

Location is associated with different nominal salaries in this sample. A job seeker can use the comparisons to frame questions about compensation, then compare the same role and level. The results do not establish that moving cities or countries causes a pay increase.

The publisher's row-level provenance is not independently verified. Coverage is a compiled sample, and the recorded period ends in March 2026. Groups differ in role mix and size, and the range filter removes different proportions by location. We do not adjust for seniority, taxes, exchange-rate timing or living costs. Experience fields disagree in many records, so we avoid treating them as reliable controls. Reported differences are descriptive and do not establish statistical significance or population-wide rankings.

## Changes since Milestone 2

Added the salary serving views, country and U.S. city summaries, two charts with sample counts, sensitivity outputs and reproducible Python/SQL analysis. The M2 raw and cleaned records are retained. Final analysis code and outputs accompany this report section in the submission package.

Dataset: https://www.kaggle.com/datasets/alitaqishah/ai-jobs-market-2025-2026-salaries
M2 source, ingestion and cleaning: https://github.com/tina1899/95815_AI_Job_Market_Salaries