---
type: week
title: "WK1 — Data Understanding"
tags: [week, wk1]
created: 2026-12-08
updated: 2026-12-10
status: complete
---

## Where this week fits
The opening week, CRISP-DM step 2. Nothing in the data is changed yet: the goal is to learn what is there, what is missing, where it is skewed and which columns relate to the label. The issue list at the end is WK2's input. CRISP-DM step: 2.

## Reading order
| # | Page | Content |
|---|---|---|
| 1 | [[wk1-data-understanding]] | Theory lecture: definitions, mechanism, why it is needed, code examples |
| 2 | [[wk1-notebook]] | Her original notebook (UCI Adult): structure, code, numbers, bugs in the code |
| 3 | [[wk1-practice]] | Practice on UCI Bank Marketing: what was done, what went wrong, the improved edition |
| 4 | [[wk1-quiz]] | End-of-week self-test |
| + | [[point-biserial-correlation]] · [[network-graph-categorical-eda]] · [[crisp-dm]] | This week's concepts |

## What each step does
The steps follow the notebook headings, identical in the lecture and the practice.

| Step | What and why | Result |
|---|---|---|
| Setup and Installation | install and import libraries, declare constants, define reusable helpers | a working environment |
| 1. Collect Initial Data | load the data from UCI with `fetch_ucirepo` | X, y and the variable table |
| 2. Describe Data | dtypes, missing counts, distinct values, the meaning of each column | a description table; special codes |
| 3. Explore Data | distributions, label rate per level, correlations (point-biserial, Cramér's V), a network between two text columns | strong and weak columns |
| 4. Verify Data Quality | clean the label, missing values, outliers, leakage columns, feature ideas | the to-do list for WK2 |

## Key numbers: lecture and practice

| | Lecture (UCI Adult) | Practice (Bank Marketing) |
|---|---|---|
| Rows × columns | 48,842 × 14 | 45,211 × 16 |
| Positive share | >50K: 23.9% | yes: 11.7% |
| Biggest issue | label spelled 4 ways, `?` means missing | `duration` leaks, `pdays = -1`, misnamed `day_of_week` |
| Age | — | U-shaped: 24.0% (18–25), ~10% (30–60), 40–45% (over 60) |
| Result | the to-do list for WK2 | 92/100 in her informal review (not for credit) |

## Pitfalls to remember
- Building the 0/1 label before merging `>50K.` and `>50K` skews every later correlation.
- Relying on `isnull()` and missing disguised gaps such as `?` or `-1`.
- Trusting a column name without checking min/max (`day_of_week` is really day 1–31).

## This week's files
- Lecture: `raw/Lectures/honeyg_ai_practitioner_wk1_Data_Understanding.ipynb`; a copy that runs on this machine (patched like the combined notebook, original cell numbers, with outputs): `lectures/wk1.ipynb`; in the combined `lectures/Lectures.ipynb`, heading **WK1**.
- Practice: `practice/wk1.ipynb` (the improved edition of `raw/Assignments/wk1.ipynb`); in the combined `practice/Practices.ipynb`, heading **WK1**.
- Line-by-line walkthrough: tabs L1 and A1 of the "AI Solutions Mastery" artifact (link on [[overview|the home page]]).

[[overview|Home]] · [[2-WK2-chuan-bi-du-lieu/index|WK2 →]]
