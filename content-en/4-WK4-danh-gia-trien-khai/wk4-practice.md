---
type: assignment
title: "WK4 Practice — Model Selection, Explainability, Fairness (Bank Marketing, self-study)"
tags: [assignment, self-study, shap, fairlearn, bank-marketing, wk4]
created: 2026-08-16
updated: 2026-12-09
status: complete
source_file: "raw/Assignments/wk4.ipynb"
---

## Authorship Note

Same nature as [[wk2-practice]]/[[wk3-practice]]: written and ACTUALLY RUN
by Claude per Trực's self-study request, applying
[[wk4-model-selection-explainability-fairness-deployment]]'s techniques to Bank Marketing — not
a submission, no Dr. Maryam feedback.

## Self-Study Goal

Continues from [[wk3-practice]]: a comparison grid + real test-set
confirmation, PCA/t-SNE, K-Means/DBSCAN, anomaly detection, SHAP, FairLearn, and a deployment
scaffold — following [[wk4-model-selection-explainability-fairness-deployment]]'s structure.

## Scope Reductions (Transparency)

The original lecture runs a **54-combination** grid (9 models × 6
strategies); this notebook uses a smaller **3-model × 2-strategy** grid (Logistic
Regression/Gradient Boosting/XGBoost × ORIGINAL/SMOTE) — enough to reproduce WK4's central
lesson (CV vs real test set) without a long runtime. Bank Marketing has NO gender/race column
(unlike UCI Adult) — the FairLearn section uses `age` (bucketed) and `marital` instead, the
sensitive attributes this dataset actually has.

## Central Result: High CV ≠ Real Performance (Reproduced on a Second Dataset)

| Strategy | AUPRC (CV) | AUPRC (real test set) |
|---|---|---|
| XGBoost + ORIGINAL | 0.3539 | **0.3501** |
| XGBoost + SMOTE | 0.9670 | **0.3402** |

XGBoost + SMOTE dominates on CV (0.9670 vs 0.3539) — but on the REAL test
set (never resampled), it actually LOSES narrowly to the non-resampled version (0.3402 vs
0.3501). This is NOT a coincidence: the same mechanism as [[wk4-notebook]] (CV 0.9639 vs test
0.7951, losing to the original's 0.8024 on UCI Adult) — the "CV score on resampled data isn't
trustworthy" lesson confirmed a second time, on an entirely different dataset.

## Unsupervised Learning

**PCA**: 9/14 components suffice for 95% variance (vs UCI Adult's 10/19) —
moderate redundancy in the engineered feature set. **K-Means**: no sharp elbow (like the
original lecture), `k=5` chosen, giving a subscription-rate range from 4.5% to 26.5% across
clusters — useful for segmentation despite no crisp "elbow" point. **DBSCAN**: `eps=1.2` (found
via a parameter sweep — smaller `eps` values classified over 80% of points as noise) gives 5
clusters, 23.3% of points flagged as noise on a 2,000-row sample.

**Anomaly detection** (trained ONLY on `y=no`): Isolation Forest
(AUPRC-like 0.2353) edges out LOF (0.1354) — both far below the supervised models, as expected
since this is an alternative for when labels are UNAVAILABLE, not meant to compete with a
labelled model.

## SHAP & FairLearn

Global SHAP matches [[wk3-practice]]'s `gain` importance
(`prev_campaign_success` dominates); local SHAP (waterfall) for one specific row illustrates the
"additive" property correctly — sum of feature contributions + baseline = the prediction
value.

| Age group | Accuracy | TPR |
|---|---|---|
| 30–60 | 0.828 | 0.687 |
| Over 60 | 0.622 | **1.000** |
| Under 30 | 0.724 | 0.866 |

**A real fairness finding** — FairLearn by age group shows a notable gap:
the model predicts "yes" for almost EVERY genuine over-60 subscriber (TPR = 1.0) but at the cost
of much lower overall accuracy for that group (62.2%) — the model is far more "generous" toward
older customers than the 30–60 group (TPR only 0.687). This is exactly the kind of gap
[[fairlearn]] is designed to catch — if this model drove real call decisions, genuinely
interested younger customers would be more likely to get missed than older ones.

## Deployment Scaffold

Saves the model + SHAP explainer + test data to the session's scratch
directory (`/tmp/wk4_practice_artifacts`, NOT saved into the repo) — only illustrates the
`joblib.dump` mechanism for a hypothetical Streamlit app, not a real deployment artifact.

## Improved Edition in practice/ (2026-12-07)

`practice/wk4.ipynb` fixes this notebook's 3 major issues: the grid uses leak-free CV; the final model is ONE Pipeline from raw columns to probability, saved with joblib and served by `practice/app.py` (Streamlit, tested with `streamlit.testing`); fairness is measured on test by age group. WK2's feature code sits in Load All Functions so the notebook runs on its own; `app.py` redefines `CustomFeatureCreator` to load the Pipeline (joblib stores only the class name). The edition sent for Dr. Maryam's trial grading (2026-12-09) adds: the lecture's FULL grid of 9 models × 6 strategies (ORIGINAL, SMOTE, ADASYN, UNDERSAMPLE, PCA FEATURES, real CTGAN) + class weighting = 61 combinations, 7.4 minutes. The top is a tie: Extra Trees + ORIGINAL 0.4230, Extra Trees + class weight 0.4229, Random Forest + ORIGINAL 0.4228; leaky SMOTE 0.76–0.98 and leaky CTGAN 0.71–0.93, but measured correctly CTGAN is only 0.29–0.33. The deployed model is the CV winner (Extra Trees + ORIGINAL), tuned with `RandomizedSearchCV` (CV 0.4242, test 0.4237); honest caveat: the XGBoost tuned in Part II reaches 0.4337 on test, because the grid compares models at default settings. The 0.18 threshold is chosen on out-of-fold predictions (test: recall 0.526, precision 0.420, 14.7% of clients called) and saved in `model_meta.json` for the app. At that threshold the model selects 89.5% of over-60 clients (TPR gap 0.458) although precision is almost equal across groups (0.415–0.439); `ThresholdOptimizer` (equal opportunity, learned on out-of-fold probabilities through `ProbaPassthrough`) brings the gap to 0.031 (precision 0.420 → 0.283). Part II model: gap 0.196 → 0.091; `ExponentiatedGradient` + LR (equalized odds) 0.107. Other results: PCA needs 18/37 components for 95% variance but lowers every model's AUPRC by 0.004–0.043; K-Means k=2 by silhouette; DBSCAN finds no structure; anomaly: Isolation Forest 0.219, Autoencoder 0.193, LOF 0.139; SHAP: missing `contact`, housing loan and past success lead. The model file is 62 MB (587 trees up to depth 16).

Details: tab A4 of the artifact (see [[overview]]).

## Wiki Links

[[wk3-practice]] · [[wk4-model-selection-explainability-fairness-deployment]] · [[wk4-notebook]]
· [[pca-tsne-dimensionality-reduction]] · [[kmeans-dbscan-clustering]] · [[anomaly-detection]] ·
[[shap]] · [[fairlearn]]
