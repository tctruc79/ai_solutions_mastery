---
type: synthesis
title: "Unified Pipeline — The 4 Weeks Merged into One CRISP-DM Notebook"
tags: [synthesis, crisp-dm, pipeline, end-to-end]
created: 2026-12-07
updated: 2026-12-07
status: complete
source_file: "wiki/5-tong-hop/unified-pipeline.ipynb"
---

## What This Page Is

Companion page for the attached file `wiki/5-tong-hop/unified-pipeline.ipynb`:
one notebook (120 cells, 51 code cells) that Claude assembled on 2026-08-13 from the 4 original
lecture notebooks ([[wk1-notebook]] → [[wk4-notebook]]), merged into ONE CRISP-DM pipeline in the
order a real project would follow it.

Merging rule: every step that recurs across weeks (data loading, `clean_y`,
train/test split, `CustomFeatureCreator`) keeps only its **final, most refined version**;
duplicated or rewritten code across weeks is merged.

## Honesty Note

The notebook **has not been executed** (no code cell has an
`execution_count`, no stored outputs). The figures written in its markdown (F1 ~0.64, AUPRC ≈
0.96 under CV, ~0.80 on the real test set, AUPRC ~0.58–0.62 for anomaly detection) are **quoted
from the outputs of the 4 original notebooks**, not fresh results. To get its own numbers it must
be rerun from the top; the CTGAN section (Part 5.5) compares on a single fold only to save time,
unlike the full 5-fold run in [[wk3-notebook]].

## 12-Part Structure

| Part | Content | Week | Wiki page |
|---|---|---|---|
| 0 | Setup: install libraries, imports, constants, core utility functions | 1–4 | [[wk1-notebook]] |
| 1 | Data Understanding: Collect → Describe → Explore → Verify | 1 | [[wk1-data-understanding]] |
| 2 | Data Preparation: Integrate → Select → Format & Clean → Construct | 2 | [[wk2-data-preparation-feature-engineering]] |
| 3 | Feature Engineering: `CustomFeatureCreator` + `ColumnTransformer` | 2→4 | [[sklearn-column-transformer-pipeline]] |
| 4 | Baseline: Logistic Regression + Random Forest, CV, feature importance | 2 | [[random-forest]] |
| 5 | 9 models by AUPRC, XGBoost, SMOTE/ADASYN, Hyperopt, Keras + CTGAN | 3 | [[wk3-modelling-imbalance-deep-learning]] |
| 6 | 9 models × 6 strategies grid (54 combinations) | 4 | [[wk4-model-selection-explainability-fairness-deployment]] |
| 7 | PCA, t-SNE, K-Means, DBSCAN, anomaly detection | 4 | [[pca-tsne-dimensionality-reduction]] |
| 8 | Real test-set check → final tuning → save model | 4 | [[auprc]] |
| 9 | SHAP global + local | 4 | [[shap]] |
| 10 | FairLearn: measurement, in-processing, post-processing | 4 | [[fairlearn]] |
| 11 | Deployment: `joblib` + Streamlit scaffold | 4 | [[wk4-notebook]] |

## The Throughline

All 4 weeks run on the SAME dataset (UCI Adult) through the SAME chain of
functions `load_data_from_uci` → `clean_y` → `generate_train_test_data` → `build_features`, so
every improvement (better models, imbalance handling, tuning, explainability, fairness) builds on
a fixed foundation instead of starting over each week. Reading this notebook is the fastest way to
see the course's full [[crisp-dm]] picture in one file.

The central lesson is kept in Part 8: AUPRC measured by CV on resampled data
(~0.96) is far higher than AUPRC on the real, never-resampled test set (~0.80), so the only
trustworthy metric for reporting or deployment decisions is one computed on an untouched holdout
set (see [[auprc]], [[imbalanced-data-resampling]]).

## Differences from the Original Notebooks

- Data scope is filtered to `native-country == 'United-States'` inside
`generate_train_test_data` (Part 3.1), following [[wk2-notebook]]'s decision.
- Part 8 trains on the **original** (non-resampled) data +
`scale_pos_weight`, since both options score about the same on the real test set and the
original one is simpler.
- Part 10 uses a single sensitive feature, `is_married` (the original
[[wk4-notebook]] examines more groups: `is_male`, `is_married`, `race_*`), and measures on the
training set (`best_X_train`); for real use it should be re-measured on the test set.

## Wiki Links

[[overview]] · [[crisp-dm]] · [[wk1-notebook]] · [[wk2-notebook]] · [[wk3-notebook]] ·
[[wk4-notebook]] · [[cumulative-quiz]]
