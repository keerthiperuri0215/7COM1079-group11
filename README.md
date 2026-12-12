# 7COM1079 Group 11: IPL batting averages and scoring speed

Group project for 7COM1079 Team Research and Development Project, University of Hertfordshire (2026).

## Team

| Name | Student ID |
|---|---|
| Peruri Keerthi Priya (submitting student) | 25044771 |
| Abinaya Ambigapathy | 25037691 |
| AnnieNishita Irudhaya Maran | 24176699 |
| ShanjayKhanna Venkatmurthi | 24174436 |
| Udaysai Suryadevara | 25011208 |

## About the project

In Twenty20 cricket, people often say batsmen have to choose between scoring fast and staying in. We wanted to check whether that holds for the best batsmen in IPL history.

**Research question:** Is the proportion of batsmen with a batting average of 30 or more different between faster-scoring and slower-scoring IPL batsmen?

**Data:** dataset ds099 (All-Time Best Batsman), the career IPL records of the 135 leading run-scorers. We split the players at the median strike rate (130.64) into faster and slower scorers, and counted how many in each group average 30 or more.

**Result:** 31 of 68 faster scorers (45.6%) average 30 or more, against 15 of 67 slower scorers (22.4%). A chi-squared test gives X-squared = 7.09, df = 1, p = 0.0078, so we reject the null hypothesis. Among these batsmen, scoring fast and scoring consistently went together more often than the trade-off idea suggests.

## Who did what

| Member | Work in this repository |
|---|---|
| Peruri Keerthi Priya | Set up the repository and added the dataset; coordinated the report and submission |
| Abinaya Ambigapathy | Read in the data and fixed the misspelt team code; wrote the chi-squared test |
| AnnieNishita Irudhaya Maran | Built the strike rate groups and the 30+ average outcome; ran the script and added the results and figures |
| ShanjayKhanna Venkatmurthi | Built the contingency table and group summary; wrote the project summary |
| Udaysai Suryadevara | Made the bar chart and scatter plot; wrote the instructions for running the analysis |

All five members wrote and reviewed sections of the final report.

## Files

| File | What it is |
|---|---|
| `All-Time-Best-Batsman.csv` | The dataset (ds099) |
| `analysis.R` | All the R code: cleaning, groups, table, figures and test |
| `Rscript.log` | The output from running the script |
| `fig1_bar_proportions.png` | Figure 1: share of each group averaging 30 or more |
| `fig2_average_vs_strike_rate.png` | Figure 2: every batsman by strike rate and average |
| `gitlog.txt` | Git log used in Appendix B of the report |
| `7COM1079 Final report Group 11.docx` | The final report |

## How to run

Keep `analysis.R` and `All-Time-Best-Batsman.csv` in the same folder, then run:

```
Rscript analysis.R > Rscript.log 2>&1
```

The script uses tidyverse and base R only.
