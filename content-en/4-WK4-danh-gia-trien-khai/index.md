---
type: week
title: "WK4 — Model Selection, Explainability, Fairness and Deployment"
tags: [week, wk4]
created: 2026-12-08
updated: 2026-12-10
status: complete
---

## Where this week fits
The final week: is the best number real, what drives the model, is it fair, and how is it used. This is where the course's turning point shows: CV on resampled data does not reflect real performance. CRISP-DM step: 5–6.

## Reading order
| # | Page | Content |
|---|---|---|
| 1 | [[wk4-model-selection-explainability-fairness-deployment]] | Theory lecture: definitions, mechanism, why it is needed, code examples |
| 2 | [[wk4-notebook]] | Her original notebook (UCI Adult): structure, code, numbers, bugs in the code |
| 3 | [[wk4-practice]] | Practice on UCI Bank Marketing: what was done, what went wrong, the improved edition |
| 4 | [[wk4-quiz]] | End-of-week self-test |
| + | [[pca-tsne-dimensionality-reduction]] · [[kmeans-dbscan-clustering]] · [[anomaly-detection]] · [[shap]] · [[fairlearn]] | This week's concepts |

## What each step does
The steps follow the notebook headings, identical in the lecture and the practice.

| Step | What and why | Result |
|---|---|---|
| Setup · Part I–II | recap WK3, adding XGBoost with CTGAN | as WK3 |
| Part III | a model × imbalance-strategy grid | the best combination |
| Part IV | PCA, t-SNE, K-Means, DBSCAN, anomaly detection | structure without the label |
| AI Explainability | global and per-person SHAP | the top features |
| AI Fairness | FairLearn `MetricFrame` by group, then mitigation | group gaps |
| Deployment Pipeline | select, test, tune, save with joblib, a Streamlit app | the deployed model |

## Key numbers: lecture and practice

| | Lecture (UCI Adult) | Practice (Bank Marketing) |
|---|---|---|
| Grid | 54 combinations | 9 models × 6 strategies = 54 combinations as in the lecture, correct CV; winner: Gradient Boosting + ORIGINAL 0.4200 |
| Leakage exposed | XGBoost + CTGAN: CV 0.9639, test 0.7951 < 0.8024 without resampling | CTGAN: leaky CV 0.70–0.93, correct 0.16–0.33; SMOTE: leaky 0.76–0.98, correct 0.16–0.40 |
| Deployed model | XGBoost (.pkl, model only) | Gradient Boosting (CV winner), tuned with Hyperopt, whole Pipeline + threshold 0.2: test 0.4312 |
| Fairness | measured on train | measured on test; TPR gap 0.498 → 0.068 (ThresholdOptimizer learned out-of-fold) |

## Pitfalls to remember
- `max(results, key=lambda x: x[1])` on a dict picks by the model name's second character.
- Measuring SHAP and fairness on (resampled) training data.
- Saving the model without the feature step: the app cannot turn raw input into features.

## This week's files
- Lecture: `raw/Lectures/honeyg_ai-practitioner-wk4-model selection-ai explainability-Deployment-updatedv2.ipynb`; a copy that runs on this machine (patched like the combined notebook, original cell numbers, with outputs): `lectures/wk4.ipynb`; in the combined `lectures/Lectures.ipynb`, heading **WK4**.
- Practice: `practice/wk4.ipynb`, `practice/app.py`, `practice/models/`; in the combined `practice/Practices.ipynb`, heading **WK4**.
- Line-by-line walkthrough: tabs L4 and A4 of the "AI Solutions Mastery" artifact (link on [[overview|the home page]]).

[[3-WK3-modelling/index|← WK3]] · [[overview|Home]] · [[5-tong-hop/index|Synthesis →]]
