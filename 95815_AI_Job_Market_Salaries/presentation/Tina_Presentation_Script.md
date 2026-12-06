# Tina - Three-minute presentation script

## Slide 1 - Question 2, about 10 seconds

My part asks how AI pay differs across countries and U.S. cities. I used the salaries dataset to build location comparisons, with a separate check on how cleaning decisions affect the results.

## Slide 2 - Data and quality decisions, about 50 seconds

The source has fifteen hundred records covering January 2025 through March 2026. We kept all the original records and created separate typed tables and analysis views. A major issue was that 288 salaries fell outside the minimum and maximum listed beside them. We kept those source values, flagged the conflicts, and used the range-consistent subset for our main comparison. That leaves 1,212 records. Removing Global entries from that subset gives 1,155 records across thirteen countries, including 319 U.S. records. This decision matters: the U.S. median is 219 thousand dollars before the range filter and 184 thousand after it. The original values and both summaries remain available.

## Slide 3 - Countries, about 50 seconds

The United States has the highest median in our filtered sample, at 184 thousand dollars, based on 319 records. The UAE is close at 181 thousand, but has only 58 records. Australia is next at 174 thousand. China and India both have medians of 140 thousand. We show the count beside every country because the groups differ in size. These are nominal salaries already stated in U.S. dollars. They combine different roles and levels, so the chart describes this sample rather than measuring the effect of location for the same person and job.

## Slide 4 - U.S. cities and conclusion, about 60 seconds

Within the U.S., New York has the highest median at 207 thousand dollars, followed by San Francisco at 196 thousand. Los Angeles is lowest at 165 thousand five hundred. The difference between New York and Los Angeles is 41 thousand five hundred dollars, about twenty-five percent of the Los Angeles median. New York has 32 eligible records and Los Angeles has 42. The takeaway is that salaries vary across locations in this dataset. Job seekers should also compare role, level and living costs. Our source is a compiled sample with unverified individual postings, and the comparisons do not adjust for role mix, taxes or living costs. We use these results as descriptive evidence, with the cleaning choices visible.