# 7COM1079-0901-2026-Group_Project_G12

![Food price inflation by region, 2008-2023](assets/banner.png)

In this project, our group was given a selected dataset. From it, we developed a research question (RQ) and the matching hypotheses, then produced visualisations and a statistical analysis to test them. The research question states the specific claim or issue under investigation, and it is the starting point for building and testing a meaningful argument.

**Module:** 7COM1079 Team Research and Development Project, University of Hertfordshire
**Group:** G12
**Dataset:** ds243, World Bank Real-Time Food Prices (RTFP)

---

## Research question

> Is there a difference in mean food price inflation between Sub-Saharan Africa, the Middle East & North Africa (MENA), and Asia & the Caribbean, from January 2008 to October 2023?

The research question was simplified after feedback from our tutor: food price inflation is used directly as the dependent variable, with region as the independent variable, and the date range is stated at the end.

### Hypotheses

- **H0:** There is no difference in mean food price inflation between the three regions.
- **H1:** There is a difference in mean food price inflation between at least two of the regions.

The test is two-tailed at the 5% significance level (α = 0.05).

### Variables

| Variable | Type | Description |
|---|---|---|
| Region (independent) | Nominal, 3 groups | Sub-Saharan Africa (17 countries), MENA (4), Asia & Caribbean (4) |
| Food price inflation (dependent) | Continuous | The `Inflation` column: year-on-year food price inflation (%), one value per country per month |

The unit of analysis is one country-month. The 364 rows with no inflation value (all in 2007, the first year, which has no earlier year to compare with) are removed, leaving 4,434 rows: Sub-Saharan Africa 3,143, MENA 568, Asia & Caribbean 723.

---

## Dataset

- **File:** `data/raw/WLD_RTFP_country_2023-10-02.csv`
- **Source:** World Bank Real-Time Food Prices, version 2 October 2023 (Andrée, 2021; doi:10.48529/5hgz-q149)
- **Size:** 4,798 monthly observations for 25 fragile and conflict-affected countries, January 2007 – October 2023
- **Columns:** `Open`, `High`, `Low`, `Close` (food price index, local currency), `Inflation` (year-on-year food inflation, %), `country`, `ISO3`, `date`

The raw file is never edited. All processing is done in `Analysis.R`.

---

## Repository structure

```text
7COM1079-0901-2026-Group_Project_G12/
├── 7COM1079-0901-2026-Group_Project_G12.Rproj   # open this in RStudio
├── Analysis.R                                   # all code, one section per member
├── README.md
├── .gitignore
├── assets/
│   └── banner.png                               # README banner image
├── data/
│   ├── raw/WLD_RTFP_country_2023-10-02.csv      # original dataset
│   └── processed/inflation_by_region.csv        # cleaned data with region (made by Analysis.R)
└── figures/
    ├── fig1_histogram.png                       # Figure 1
    ├── fig2_boxplot_by_region.png               # Figure 2
    └── table1_summary_by_region.csv             # summary table for the report
```

---

## How to run

1. Open `7COM1079-0901-2026-Group_Project_G12.Rproj` in RStudio.
2. Open `Analysis.R` and click **Source**.
3. The figures and tables are saved in the `figures/` folder.

To save the full output log (for the report appendix), run this in the R Console:

```r
system2(file.path(R.home("bin"), "Rscript"), "Analysis.R",
        stdout = "Rscript.log", stderr = "Rscript.log")
```

No extra packages are needed. The code uses base R only.

---

## What `Analysis.R` does

| Section | Owner | What it does | Output |
|---|---|---|---|
| 1. Prepare the data | Alif | Labels each country's region from its ISO3 code and removes rows with no inflation value | `data/processed/inflation_by_region.csv` |
| 2. Descriptive statistics | Hisam | Summary, standard deviation, and median, mean and standard deviation of inflation by region | Console output |
| 3. Figure 1 – histogram | Latifi | Distribution of inflation across all 4,434 months, with a normal curve | `figures/fig1_histogram.png` |
| 4. Figure 2 – boxplot by region | Muiz | Compares inflation between the three regions (main plot), outliers included | `figures/fig2_boxplot_by_region.png` |
| 5. Summary table | Marvin | Median and mean inflation and number of months, per region | `figures/table1_summary_by_region.csv` |
| 6. Statistical tests | Alif | Shapiro–Wilk normality test, pairwise Wilcoxon tests (Holm-adjusted), Kruskal–Wallis test | Console output / `Rscript.log` |

### Why these methods

- **Histogram + boxplot:** the module's recommended visualisations for comparing a continuous variable across groups.
- **Shapiro–Wilk test:** checks whether inflation is normally distributed. It is not (p < 0.001), and the histogram does not follow the normal curve.
- **Pairwise Wilcoxon test (`pairwise.wilcox.test()`):** following the module's decision tree, data that is not normal with more than two groups is tested with pairwise Wilcoxon tests, with Holm adjustment for running three comparisons.
- **Kruskal–Wallis test:** a supporting check across all three regions at once.

---

## Results

| Region | Months | Median inflation | Mean inflation |
|---|---|---|---|
| Sub-Saharan Africa | 3,143 | 4.9% | 13.3% |
| MENA | 568 | 9.5% | 27.7% |
| Asia & Caribbean | 723 | 5.0% | 10.7% |

| Comparison (pairwise Wilcoxon, Holm) | p-value |
|---|---|
| Sub-Saharan Africa vs MENA | < 0.001 |
| MENA vs Asia & Caribbean | < 0.001 |
| Sub-Saharan Africa vs Asia & Caribbean | 0.16 |

Kruskal–Wallis: χ² = 50.2, df = 2, p < 0.001.

**Conclusion:** we reject H0. Between January 2008 and October 2023, MENA had significantly higher food price inflation than both Sub-Saharan Africa and Asia & the Caribbean; those two regions did not differ significantly.

**Limitations:** MENA's higher inflation comes mainly from Lebanon and Syria during their economic crises, and monthly values from the same country are not fully independent.

---

## Team

| Member | Role |
|---|---|
| Alif | Data preparation (Section 1) |
| Hisam | Descriptive statistics (Section 2) |
| Latifi | Histogram, Figure 1 (Section 3) |
| Muiz | Boxplot, Figure 2 (Section 4) |
| Marvin | Summary table and README (Section 5) |

Alif also wrote the statistical tests (Section 6).

All members also reviewed one section written by another member.

---

## Working with Git

- Commits are made from RStudio's Git tab, using each member's University of Hertfordshire email.
- Before starting any work: **Pull**. After finishing: **Commit**, then **Push**.
- Members work on `Analysis.R` one at a time, to avoid merge conflicts.

---

## Reference

Andrée, B.P.J. (2021) *Monthly food price estimates by product and market* (Version 2023-10-02). World Bank Microdata Library. doi:10.48529/5hgz-q149.
