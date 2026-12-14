# 732 Final Project: Google Diversity Report Hiring Year-to-Year Hiring Trends

## Product
[Google Data Studio Dashboard](https://datastudio.google.com/s/rjyv8Ll8xss)

### Audience
The Dashboard is intended for internal HR at Google to analyze trends among hired employees sliced many different ways, with the goal of uncovering any biases that may be occurring in the hiring process leading to extreme year-to-year changes among different self-identified demographic groups.

At it's core, this dashboard shows self-reported demographic information about those who have been hired at Google between 2016 and 2022.

### Value Trace
General Pipeline:
1. Stored Procedures in the [Ingest](https://github.com/svmurray/732_final_project/blob/main/sql/02_ingest.sql) step load data from the Public data to the Raw dataset.
2. Merge Statements in the [Curate](https://github.com/svmurray/732_final_project/blob/main/sql/03_curate.sql) step load data into the Curated Layer
3. Views as defined in [P3 DDL](https://github.com/svmurray/732_final_project/blob/main/sql/98_P3_DDL.sql) automatically serve data available in the Curated Layer through to the Serving Layer.

# Other Notes
## Definitions
| Term | Definition |
| -- | -- |
| Hiring Rate | Percentage of Hires that have the self reported demographic characteristic. Non-exclusive across races (a person can report more than one) |
| Year to Year Change | Calculated as New Statistic / Old Statistic. Minimum value is 0. Any number under 1 represents a decrease |
| EMEA Region | Europe, Middle East, and Asia Region |
| APAC Region | East, South, Southeast Asia, and Oceania Region |

## Miscellaneous 
All available data is all served, new data has not been published since 2022 - and some subgroups have less than that (Intersectional, Men, Tech workforce only available until 2021)
