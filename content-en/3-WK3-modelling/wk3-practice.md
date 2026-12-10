---
type: assignment
title: "WK3 Practice — Modelling II: 9 Models, XGBoost, Imbalance (Bank Marketing, self-study)"
tags: [assignment, self-study, xgboost, imbalanced-data, bank-marketing, wk3]
created: 2026-08-16
updated: 2026-12-10
status: complete
source_file: "raw/Assignments/wk3.ipynb"
---

## Authorship Note

Same nature as [[wk2-practice]]: this notebook was written and ACTUALLY RUN
by Claude per Trực's self-study request, applying
[[wk3-modelling-imbalance-deep-learning]]'s techniques to Bank Marketing — not a submission, no
Dr. Maryam feedback.

## Self-Study Goal

Continues from [[wk2-practice]] (same feature-engineering pipeline, 14
columns after transform): switches to AUPRC, compares 9 models, deep-dives XGBoost, tries
SMOTE/ADASYN/Undersampling, tunes with Hyperopt, and runs Deep Learning — following
[[wk3-modelling-imbalance-deep-learning]]'s structure.

## Scope Reductions (Transparency)

Differs from the original lecture in 2 ways, noted explicitly so this isn't
mistaken for a verbatim copy: (1) **CTGAN skipped** — needs a heavy `torch` dependency, long
training time, and the lecture's own CTGAN result wasn't clearly better either (see [[ctgan]]);
(2) **Hyperopt runs only 20 trials** instead of the lecture's 50, for reasonable runtime on a
personal machine — identical TPE mechanism, just fewer search iterations.

## Notebook Contents

**9-model AUPRC comparison** — hit a REAL API bug while running:
`make_scorer(..., needs_proba=True)` raises a `TypeError` on the current scikit-learn version
(`needs_proba` was removed, replaced by `response_method="predict_proba"`) — different from the
original lecture (run on an older scikit-learn), fixed and noted in the notebook. Result:
Gradient Boosting leads (0.3837), XGBoost close behind (0.3539), Decision Tree weakest (0.1547)
— every AUPRC here is far LOWER than UCI Adult's (~0.5–0.8 in the lecture) since this problem is
more imbalanced (11.7% vs 23.9%) AND the actual strongest predictor (`duration`) was removed for
leakage.

**XGBoost deep-dive** — `gain` importance: `prev_campaign_success`
dominates (486.1), nearly 10x the 2nd column `contact_cellular` (49.9) — unlike UCI Adult, where
importance spreads more evenly across features.

## Imbalance-Handling Results — and a Deliberately Preserved Pitfall

| Strategy | AUPRC (CV) |
|---|---|
| SMOTE | 0.9689 |
| ADASYN | 0.9687 |
| Undersample | 0.7380 |
| ORIGINAL | 0.3539 |
| SMOTE + Hyperopt (20 trials) | 0.9729 |

The SMOTE (0.97) vs ORIGINAL (0.35) gap is NOT evidence SMOTE is 3x
better — this directly reproduces the pitfall [[wk3-modelling-imbalance-deep-learning]] warns
about: `sampler.fit_resample()` runs BEFORE `cross_val_score` splits folds, so a synthetic point
in a validation fold may be generated from a real point sitting in the train fold — leakage. The
notebook DELIBERATELY does not fix this (no `imblearn.pipeline.Pipeline`) so the effect is
visible directly on real data, not just described in the wiki.

## Deep Learning

Builds the lecture's already-CORRECTED architecture from the start
(`sigmoid` + `binary_crossentropy`, 1 output) — applying the lesson from
[[wk3-modelling-imbalance-deep-learning]]'s `tanh`+`categorical_crossentropy` bug rather than
repeating it. Test AUPRC (on the real, non-resampled test set) = **0.3835** — nearly identical to
Gradient Boosting's CV AUPRC (0.3837), a genuinely honest comparison point (both numbers measured
on comparable data) unlike the inflated ~0.97 figures above.

## Improved Edition in practice/ (2026-12-07)

`practice/wk3.ipynb` runs the leaky measurement (resample, then CV) and the correct one (sampler inside an `imblearn` Pipeline) side by side. The edition sent for Dr. Maryam's trial grading (2026-12-09) uses REAL CTGAN as in the lecture, but CTGAN learns the RAW columns and is a Pipeline step (`CTGANOversampler`, run inside each fold). Since 2026-12-10 every setting follows the lecture: 10-fold CV, the lecture's model parameters (class weights, fully grown trees), `xgb.train` for 100 rounds, Hyperopt with 50 trials over the lecture's search space, an MLP trained for 20 epochs; only CTGAN trains for 100 epochs (the lecture: 5). Nine models: Gradient Boosting 0.4218, Logistic Regression 0.4047, default XGBoost 0.3861; Random Forest (0.3454) and Extra Trees (0.3081) overfit because their trees grow fully. Imbalance (leaky CV → correct CV): SMOTE 0.9778 → 0.3863, ADASYN 0.9768 → 0.3888, undersampling 0.7728 → 0.3694, CTGAN 0.9315 → 0.3064, while unweighted XGBoost reaches 0.3956 — measured correctly, no resampling strategy wins, and CTGAN is the worst. The check of the synthetic data explains why: only 3.2% of synthetic clients had a successful previous campaign (real yes clients: 18.4%), mean `pdays` 9.0 against 67.9 — the GAN lost the strongest signal. `xgb.train` records validation AUPRC after every round: the peak lies at rounds 9–46 (median 17), and after 100 rounds only 0.3861 is left (test 0.3982). Hyperopt tunes on correct CV: 0.3956 → 0.426 (learning rate 0.0148, `max_depth` 9, 110 trees). The MLP with `class_weight`: test 0.4286; 5-fold CV 0.4165, + undersampling 0.4109, + CTGAN 0.2963. On test: Gradient Boosting 0.4338, tuned XGBoost 0.4307, MLP 0.4286, Logistic Regression 0.4122, default XGBoost 0.3982, SMOTE 0.3965, Random Forest 0.3512, CTGAN 0.3177. `imblearn` refuses nested Pipelines, hence `feature_steps()` in Load All Functions, where WK2's feature code is copied so the notebook runs on its own. On macOS `xgboost` must be imported before `ctgan`/`torch` (otherwise "OMP: Error #179").

Details: tab A3 of the artifact (see [[overview]]).

## Wiki Links

[[wk2-practice]] · [[wk3-modelling-imbalance-deep-learning]] · [[wk3-notebook]] · [[auprc]] ·
[[xgboost]] · [[imbalanced-data-resampling]] · [[hyperopt-tpe]] · [[ctgan]] · [[wk4-practice]]
