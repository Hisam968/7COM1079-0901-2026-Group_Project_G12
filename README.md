# 7COM1079-0901-2026-Group_Project_G12

![Food price inflation across fragile regions, 2008–2023](assets/banner.png)

![R](https://img.shields.io/badge/R-base%20only-276DC3?logo=r&logoColor=white)
![Dataset](https://img.shields.io/badge/dataset-ds243%20World%20Bank%20RTFP-0f1b2d)
![Module](https://img.shields.io/badge/module-7COM1079-6f819b)
![Result](https://img.shields.io/badge/H0-rejected-f26b5b)

In this project, our group was given a selected dataset. From it, we developed a research question (RQ) and the matching hypotheses, then produced visualisations and a statistical analysis to test them.

> **Result in one line:** between January 2008 and October 2023, food price inflation in the Middle East & North Africa (median 9.5%) was significantly higher than in Sub-Saharan Africa (4.9%) and Asia & the Caribbean (5.0%) (pairwise Wilcoxon, p < 0.001). Those two regions did not differ (p = 0.16).

**Module:** 7COM1079 Team Research and Development Project, University of Hertfordshire · **Group:** G12 · **Dataset:** ds243, World Bank Real-Time Food Prices (RTFP)

---

## Contents

1. [Research question](#research-question)
2. [Data](#data)
3. [Method](#method)
4. [Results](#results)
5. [Run it yourself](#run-it-yourself)
6. [Repository structure](#repository-structure)
7. [Team](#team)
8. [Limitations](#limitations)
9. [References](#references)

---

## Research question

> **Is there a difference in mean food price inflation between Sub-Saharan Africa, the Middle East & North Africa (MENA), and Asia & the Caribbean, from January 2008 to October 2023?**

| | |
|---|---|
| **H0** | There is no difference in mean food price inflation between the three regions. |
| **H1** | Mean food price inflation differs between at least two of the regions. |
| **Significance level** | α = 0.05, two-tailed |
| **Dependent variable** | `Inflation`: year-on-year food price inflation (%) |
| **Independent variable** | `region`: three groups, made from each country's `ISO3` code |

The question was simplified after feedback from our tutor (commit `4900ba5`, 8 Dec 2026). Our first version compared the *change* in inflation before and after Russia's invasion of Ukraine; it stays in the Git history.

---

## Data

| | |
|---|---|
| **File** | `data/raw/WLD_RTFP_country_2023-10-02.csv` (release of 2 October 2023) |
| **Source** | World Bank Microdata Library, *Monthly food price inflation estimates by country* (Andrée, 2021) |
| **Size** | 4,798 monthly rows, 25 fragile and conflict-affected countries, Jan 2007 – Oct 2023 |
| **Used** | 4,434 rows: the 364 rows from 2007 have no inflation value (no earlier year to compare with) |
| **Columns** | `Open`, `High`, `Low`, `Close` (food price index), `Inflation` (%), `country`, `ISO3`, `date` |

| Region | Countries | Monthly rows |
|---|---|---|
| Sub-Saharan Africa | 17: Burkina Faso, Burundi, Cameroon, Central African Republic, Chad, DR Congo, Rep. Congo, The Gambia, Guinea-Bissau, Liberia, Mali, Mozambique, Niger, Nigeria, Somalia, South Sudan, Sudan | 3,143 |
| MENA | 4: Iraq, Lebanon, Syria, Yemen | 568 |
| Asia & Caribbean | 4: Afghanistan, Lao PDR, Myanmar, Haiti | 723 |

The raw file is never edited. All processing happens in `Analysis.R`.

---

## Method

```mermaid
flowchart LR
    A[Raw data<br/>4,798 rows] --> B[Add region<br/>remove 364 empty rows]
    B --> C[Histogram +<br/>Shapiro–Wilk]
    C -->|not normal<br/>W = 0.570, p < 0.001| D[pairwise.wilcox.test<br/>Holm-adjusted]
    D --> E[Kruskal–Wallis<br/>supporting check]
```

The test follows the module's decision tree: a comparison of means, data that is not normal, and more than two groups leads to `pairwise.wilcox.test()`.

---

## Results

| Region | Median inflation | Mean inflation | Months |
|---|---|---|---|
| Sub-Saharan Africa | 4.9% | 13.3% | 3,143 |
| **MENA** | **9.5%** | **27.7%** | 568 |
| Asia & Caribbean | 5.0% | 10.7% | 723 |

| Pairwise Wilcoxon (Holm) | p-value | Significant? |
|---|---|---|
| Sub-Saharan Africa vs MENA | 5.5 × 10⁻¹² | ✅ |
| MENA vs Asia & Caribbean | 2.3 × 10⁻⁶ | ✅ |
| Sub-Saharan Africa vs Asia & Caribbean | 0.16 | ❌ |

Kruskal–Wallis: χ² = 50.16, df = 2, p = 1.3 × 10⁻¹¹. **We reject H0.**

<p align="center">
  <img src="figures/fig2_boxplot_by_region.png" width="48%" alt="Figure 2: boxplot of food price inflation by region">
  <img src="figures/fig1_histogram.png" width="48%" alt="Figure 1: histogram of food price inflation with normal curve">
</p>

*Left: Figure 2, inflation by region (main plot). Right: Figure 1, all months with a normal curve, showing the data is strongly right-skewed.*

---

## Run it yourself

1. Open `7COM1079-0901-2026-Group_Project_G12.Rproj` in RStudio.
2. Open `Analysis.R` and click **Source**.
3. Figures and the summary table are saved in `figures/`; the cleaned data in `data/processed/`.

To save the full output log (report Appendix A), run in the R Console:

```r
system2(file.path(R.home("bin"), "Rscript"), "Analysis.R",
        stdout = "Rscript.log", stderr = "Rscript.log")
```

No packages to install: the code uses base R only.

---

## Repository structure

```text
7COM1079-0901-2026-Group_Project_G12/
├── 7COM1079-0901-2026-Group_Project_G12.Rproj   # open this in RStudio
├── Analysis.R                                   # all code, one section per member
├── Rscript.log                                  # full output of Analysis.R
├── github_log.txt                               # Git log for the report appendix
├── README.md
├── .gitignore
├── assets/
│   └── banner.png
├── data/
│   ├── raw/WLD_RTFP_country_2023-10-02.csv      # original dataset
│   └── processed/inflation_by_region.csv        # cleaned data with region
└── figures/
    ├── fig1_histogram.png                       # Figure 1
    ├── fig2_boxplot_by_region.png               # Figure 2 (main plot)
    └── table1_summary_by_region.csv             # Table 1
```

---

## Team

Every row below comes from the Git log ([`github_log.txt`](github_log.txt), 47 commits, 24 Nov – 12 Dec 2026).

| Member | Commits | Original question (24 Nov – 1 Dec) | New question (8 – 12 Dec) |
|---|---|---|---|
| **Murshed Jamil Alif** | 20 | Data preparation, Section 1 (`4ff42fa`, `55ef4d1`, `3bb8055`, `5c6e213`) · README banner and overview (`e9f0209`, `d0745be`) · first hypothesis tests (`891b908`) | Research-question change (`38e67c3`, `4900ba5`) · README update (`e78f527`) · hypothesis tests (`af75f19`) · final R log and Git log (`ec782c0`) |
| **MD Hisam Bin Hyee** | 9 | Created the repository (`acd2ff6`) · descriptive statistics, Section 2 (`46a43d7`, `e75a0e7`, `9cba52e`, `4c196d7`) · first histogram (`87b1ffa`) | Descriptive statistics for Inflation (`b7b524a`, `30d3bbe`) |
| **Abdulmuiz Olakunle Busari** | 8 | Boxplot, Figure 2: base plot, colours, zero line, legend (`4e762ce`, `dfcee49`, `7ff388c`, `4070df6`, `94166e7`) | Histogram with normal curve, Figure 1 (`a871f45`, `5881ca9`) |
| **Omer Bin Wahid Latifi** | 5 | Histogram, Figure 1: zero and median lines, legend (`3ae0abe`, `b9f534b`, `a0eafd8`) · median labels on the boxplot (`0720625`) | Boxplot by region, Figure 2 (`1ba19a4`) |
| **Marvin Ayisi** | 5 | Summary table, Section 5 (`d7a59eb`, `64cad1e`, `d3018fb`) · README run steps and team roles (`5986e12`) | Summary table for Inflation (`3d4a49a`) |

**Timeline**

| Date | Milestone | Key commit |
|---|---|---|
| 24 Nov | Repository created; data loaded and prepared | `acd2ff6`, `4ff42fa` |
| 25 Nov | Descriptive statistics, histogram and boxplot | `46a43d7`, `3ae0abe`, `4e762ce` |
| 28 Nov – 1 Dec | Summary table, first tests, median labels | `d3018fb`, `891b908`, `0720625` |
| 3 Dec | Tutor feedback: simplify the research question | — |
| 8 Dec | New research question in `Analysis.R` and README | `4900ba5`, `e78f527` |
| 9 – 10 Dec | Statistics, figures and table updated | `b7b524a`, `5881ca9`, `1ba19a4`, `3d4a49a` |
| 11 Dec | Final tests, R log and Git log | `af75f19`, `ec782c0` |

**Notes on the log:** most commits use university emails. Hisam's first two commits were made on the GitHub website, so they show a GitHub no-reply address. Five of Alif's commits (11–12 Dec) show his personal Gmail because a local Git setting overrode his university email; this is explained in `f49628d` and `c48c0ac`. The message of `bb1962e` is a note pasted in by mistake.

---

## Limitations

- **MENA rests on two crisis countries.** Lebanon and Syria drive MENA's high inflation; without them, no pair of regions differs significantly.
- **Months are not independent.** Values from the same country follow on from each other, so the tests overstate the strength of the evidence.
- **Small regions.** MENA and Asia & the Caribbean have four countries each.
- **No causes tested.** The analysis shows *that* regions differ, not *why*. Exchange rates, import shares and time-series models are next steps.

---

## References

Andrée, B.P.J. (2021) *Monthly food price inflation estimates by country* (Version 2023-10-02) [Dataset]. Ref. WLD_2021_RTFP-CTRY_v02_M. Washington, DC: World Bank Microdata Library. Available at: https://microdata.worldbank.org/index.php/catalog/4509 (Accessed: 14 December 2026).

R Core Team (2024) *R: a language and environment for statistical computing* (Version 4.3.3). Vienna: R Foundation for Statistical Computing. Available at: https://www.R-project.org/ (Accessed: 14 December 2026).

The full reference list is in the final report.
