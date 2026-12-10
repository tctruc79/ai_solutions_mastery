---
type: week
title: "WK2 — Data Preparation, Features and Baselines"
tags: [week, wk2]
created: 2026-12-08
updated: 2026-12-10
status: complete
---

## Where this week fits
Builds on WK1: turns the issue list into a decision per column, wraps every step in one Pipeline fitted on train, then builds baselines. WK3 and WK4 reuse this Pipeline unchanged. CRISP-DM step: 3–4.

## Reading order
| # | Page | Content |
|---|---|---|
| 1 | [[wk2-data-preparation-feature-engineering]] | Theory lecture: definitions, mechanism, why it is needed, code examples |
| 2 | [[wk2-notebook]] | Her original notebook (UCI Adult): structure, code, numbers, bugs in the code |
| 3 | [[wk2-practice]] | Practice on UCI Bank Marketing: what was done, what went wrong, the improved edition |
| 4 | [[wk2-quiz]] | End-of-week self-test |
| + | [[sklearn-column-transformer-pipeline]] · [[hierarchical-clustering-categorical-grouping]] · [[logistic-regression]] · [[random-forest]] | This week's concepts |

## What each step does
The steps follow the notebook headings, identical in the lecture and the practice.

| Step | What and why | Result |
|---|---|---|
| Setup | adds the load/split helpers and `CustomFeatureCreator` | the Load All Functions block reused in WK3–WK4 |
| Data Understanding in Short | recap WK1's findings | the issue list |
| Data Preparation 1–2 | a unique ID, the scope, a stratified test split BEFORE close analysis | train / test |
| 3–4. Format & Clean · Construct | a decision per column: merge levels (dendrogram), log, 0/1 flags | the feature list |
| Feature Engineering | `CustomFeatureCreator` + `ColumnTransformer` in one Pipeline | the feature matrix |
| Modelling 1–5 | Logistic Regression, Random Forest, reports, CV, feature importance | baselines to compare against |

## Key numbers: lecture and practice

| | Lecture (UCI Adult) | Practice (Bank Marketing) |
|---|---|---|
| Train / test | 35,065 / 8,767 (US-born) | 36,168 / 9,043 |
| Columns after the Pipeline | 19 | 14 (flags only) → 37 (with one-hot) |
| Baselines | F1 on >50K 0.64 (RF and LR) | 10-fold CV AUPRC 0.117 (always "no") → 0.407 (LR); default RF 0.363 (overfitting) |
| Decision threshold | — | 0.2 (best F1 on out-of-fold predictions); test: precision 0.463, recall 0.452 |
| Lesson | 83–84% accuracy hides the minority class | 88% accuracy is what "always no" gets |

## Pitfalls to remember
- Fitting a scaler or grouping levels on all data before the train/test split.
- `remainder="passthrough"` silently keeps forgotten columns.
- Reporting accuracy without an "always the majority class" baseline.

## This week's files
- Lecture: `raw/Lectures/honeyg_ai-practitioner-wk2-Data_Preparation_FeatureEngineering_Modelling.ipynb`; a copy that runs on this machine (patched like the combined notebook, original cell numbers, with outputs): `lectures/wk2.ipynb`; in the combined `lectures/Lectures.ipynb`, heading **WK2**.
- Practice: `practice/wk2.ipynb`; in the combined `practice/Practices.ipynb`, heading **WK2**.
- Line-by-line walkthrough: tabs L2 and A2 of the "AI Solutions Mastery" artifact (link on [[overview|the home page]]).

[[1-WK1-hieu-du-lieu/index|← WK1]] · [[overview|Home]] · [[3-WK3-modelling/index|WK3 →]]
