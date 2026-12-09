---
type: week
title: "WK3 — Model Comparison, XGBoost and Imbalanced Data"
tags: [week, wk3]
created: 2026-12-08
updated: 2026-12-09
status: complete
---

## Where this week fits
Builds on WK2: the same feature Pipeline, but the metric becomes AUPRC; 9 models are compared, XGBoost is studied in depth, imbalance fixes are tried, Hyperopt tunes, and a neural network is tested. CRISP-DM step: 4–5.

## Reading order
| # | Page | Content |
|---|---|---|
| 1 | [[wk3-modelling-imbalance-deep-learning]] | Theory lecture: definitions, mechanism, why it is needed, code examples |
| 2 | [[wk3-notebook]] | Her original notebook (UCI Adult): structure, code, numbers, bugs in the code |
| 3 | [[wk3-practice]] | Practice on UCI Bank Marketing: what was done, what went wrong, the improved edition |
| 4 | [[wk3-quiz]] | End-of-week self-test |
| + | [[auprc]] · [[xgboost]] · [[imbalanced-data-resampling]] · [[hyperopt-tpe]] · [[ctgan]] | This week's concepts |

## What each step does
The steps follow the notebook headings, identical in the lecture and the practice.

| Step | What and why | Result |
|---|---|---|
| Setup | adds xgboost, imbalanced-learn, Hyperopt, Keras, CTGAN | new libraries |
| Feature Engineering · Part I | rerun WK2's Pipeline and baselines, adding AUPRC | the same data as WK2 |
| Part II: 9 models | compare 9 algorithms with the same folds and AUPRC | a ranking |
| XGBoost 1–2 | native `xgb.train`, AUPRC early stopping, final model | the best round count |
| Imbalanced Data 1–3 | SMOTE, ADASYN, undersampling, Hyperopt, final model | the best strategy |
| Deep Learning 1–2 | a Keras network; undersampling and CTGAN oversampling | compared with tree models |

## Key numbers: lecture and practice

| | Lecture (UCI Adult) | Practice (Bank Marketing) |
|---|---|---|
| Best model (CV) | XGBoost 0.7976 | Extra Trees 0.4229 (3 tree ensembles within 0.003) |
| SMOTE | 0.959 (leaky CV) | 0.978 leaky → 0.379 correct |
| CTGAN | 0.9639 (leaky CV, WK4) | 0.931 leaky → 0.312 correct (synthetic clients lose the `poutcome = success` signal) |
| Best on test | — | Gradient Boosting 0.4338, tuned / native XGBoost (167 rounds) 0.4337 |
| Neural network | 0.743 (5-fold) | 0.4251 (test); 5-fold: 0.417, + CTGAN 0.294 |

## Pitfalls to remember
- Resampling all of train before CV: validation folds hold synthetic rows and AUPRC is inflated.
- A `tanh` output with `categorical_crossentropy` gives NaN loss; a binary output is one sigmoid neuron.
- Monitoring the training set in `xgb.train`: early stopping never fires.

## This week's files
- Lecture: `raw/Lectures/honeyg_ai-practitioner-wk3-Modelling-9 Supervised Learning-Deep Learning - SMOTE - ADASync - CTGANs.ipynb`; in the combined `lectures/Lectures.ipynb`, heading **WK3**.
- Practice: `practice/wk3.ipynb`; in the combined `practice/Practices.ipynb`, heading **WK3**.
- Line-by-line walkthrough: tabs L3 and A3 of the "AI Solutions Mastery" artifact (link on [[overview|the home page]]).

[[2-WK2-chuan-bi-du-lieu/index|← WK2]] · [[overview|Home]] · [[4-WK4-danh-gia-trien-khai/index|WK4 →]]
