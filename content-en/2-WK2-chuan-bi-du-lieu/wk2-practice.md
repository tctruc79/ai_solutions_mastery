---
type: assignment
title: "WK2 Practice — Data Preparation & Feature Engineering (Bank Marketing, self-study)"
tags: [assignment, self-study, feature-engineering, bank-marketing, wk2]
created: 2026-08-16
updated: 2026-12-10
status: complete
source_file: "raw/Assignments/wk2.ipynb"
---

## Authorship Note

**Unlike [[wk1-practice]]**: this notebook was NOT written by Trực. Per
Trực's explicit request (2026-08-16 — "this is self-study material... write wk2-wk4 for me based
on the sample code in the lecture notes"), Claude wrote all the code, ACTUALLY RAN IT (a dedicated
Python venv + `jupyter nbconvert --execute`, no fabricated numbers), applying
[[wk2-data-preparation-feature-engineering]]'s techniques to the SAME UCI Bank Marketing dataset
Trực used in [[wk1-practice]] — for self-study, NOT a graded submission. There is no Dr. Maryam
feedback for this notebook.

## Self-Study Goal

Continues from [[wk1-practice]] (same dataset, same
`fetch_ucirepo(id=222)` schema, 45,211 rows, target `y`): applies
[[wk2-data-preparation-feature-engineering]]'s 4 Data Preparation steps + Feature Engineering +
baseline modelling to Bank Marketing instead of UCI Adult — testing whether the lecture's
technique generalises to a different problem, in the same spirit as the original WK1
assignment.

## Notebook Contents

**Format & Clean** — carries forward exactly the 3 findings from
[[wk1-practice]]: `duration` dropped as a data-leakage variable (post-call); `poutcome` (81.8%
NaN) and `pdays == -1` (81.8%) confirmed as the SAME event ("never contacted before") — not
imputed, encoded as a binary flag instead; `ucimlrepo` auto-standardises `'unknown'` → real NaN
(unlike the raw CSVs Trực hand-parsed in WK1, which needed a manual standardisation step).

**Construct** — `CustomFeatureCreator` (10 binary flags: loans, marriage,
contact channel, `prev_campaign_success`, 3 `job` groups) + a **SIGNED log** transform for
`balance` (`sign(balance) * log1p(|balance|)`) — different from the lecture's `log_capital_gain`
(UCI Adult's `capital-gain` is non-negative) since `balance` here CAN be negative (overdraft),
requiring a genuine adaptation rather than copying the formula. Hierarchical clustering on `job`
(instead of `occupation`) by `y=yes` rate — finds `student`/`retired` subscribe FAR MORE
(28.9%/23.0%) than `blue-collar`/`housemaid` (7.3%/8.4%), the OPPOSITE direction from
`occupation` ↔ income in UCI Adult (retirees/students usually earn less) — makes sense for a
savings product, not a labour-income prediction.

## Comparison with the Lecture

Follows [[wk2-data-preparation-feature-engineering]]'s
`ColumnTransformer`+`Pipeline` framework and 2 baseline models (Logistic Regression + Random
Forest) exactly, but the "high accuracy is an illusion" lesson shows up EVEN MORE STRONGLY here:
both models reach 88-89% accuracy but F1 on the `yes` class is only **0.27 (LR)** / **0.30
(RF)** — lower than UCI Adult's 0.64 F1 in the lecture, since `y=yes` is only 11.7% (vs `>50K`'s
23.9%) AND the single strongest predictor (`duration`) was removed for leakage.

## Results & Lessons

| Model | Accuracy | F1 (yes) | CV f1_weighted |
|---|---|---|---|
| Logistic Regression | 89% | 0.27 | 0.8630 |
| Random Forest | 88% | 0.30 | 0.8563 |

Top features by Random Forest: `signed_log_balance` (0.455), `age`
(0.258), `campaign` (0.073), `prev_campaign_success` (0.069) — a SELF-ENGINEERED feature
(`prev_campaign_success`) makes the top 4, outranking most raw categorical flags, matching
[[wk2-data-preparation-feature-engineering]]'s lesson that one well-designed feature can matter
more than many raw columns combined.

## Scope & Limitations

Self-contained notebook (functions not split into a reusable module like
[[wk1-practice]]'s function library) since the goal is a quick study file, not a reusable
product. No separate data-quality verification step — relies entirely on the findings already
documented in [[wk1-practice]] section 4.6.

## Improved Edition in practice/ (2026-12-07)

The review found 3 points that make results easy to misread: `remainder="passthrough"` (forgotten columns silently enter the model), no `DummyClassifier` floor, and CV scored with `f1_weighted` (dominated by the 88% "no" class). `practice/wk2.ipynb` fixes all three, adds a one-hot feature set (month, poutcome, contact, education) and a decision- threshold table; the final feature functions (`CustomFeatureCreator`, `make_pipeline`) are copied unchanged into WK3/WK4's Load All Functions, so each notebook runs and can be submitted on its own. The edition sent for Dr. Maryam's trial grading (2026-12-09) fixes two more points: the 3 job groups are now EXACTLY the 3-cluster cut of the dendrogram (`fcluster`) — low: blue-collar, entrepreneur, housemaid, services (8.3%); middle: admin., management, self-employed, technician, unemployed (12.8%); high: retired, student (25.9%) — stored as a `JOB_GROUPS` constant checked by an `assert`; and the threshold table uses out-of-fold training predictions (`cross_val_predict`) instead of the test set. Since 2026-12-10 the settings follow the lecture: 10-fold CV (her `cv=10`) and a default Random Forest (100 fully grown trees). 10-fold CV: Dummy acc 0.883 / AUPRC 0.117; LR 0.3680 → 0.4071 and RF 0.2981 → 0.3634 with one-hot — the default Random Forest overfits this weak signal and loses to Logistic Regression (test: RF 0.375, LR 0.413). The best out-of-fold F1 threshold is 0.2 (precision 0.450, recall 0.440, 11.4% of clients called); checked once on test: 0.463 / 0.452.

Details: tab A2 of the artifact (see [[overview]]).

## Wiki Links

[[wk1-practice]] · [[wk2-data-preparation-feature-engineering]] · [[wk2-notebook]] ·
[[sklearn-column-transformer-pipeline]] · [[hierarchical-clustering-categorical-grouping]] ·
[[random-forest]] · [[logistic-regression]] · [[wk3-practice]]
