---
type: assignment
title: "WK3 Practice — Modelling II: 9 Models, XGBoost, Imbalance (Bank Marketing, self-study)"
tags: [assignment, self-study, xgboost, imbalanced-data, bank-marketing, wk3]
created: 2026-08-16
updated: 2026-08-16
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

## Wiki Links

[[wk2-practice]] · [[wk3-modelling-imbalance-deep-learning]] · [[wk3-notebook]] · [[auprc]] ·
[[xgboost]] · [[imbalanced-data-resampling]] · [[hyperopt-tpe]] · [[ctgan]] · [[wk4-practice]]
