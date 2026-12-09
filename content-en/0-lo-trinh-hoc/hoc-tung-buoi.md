---
type: guide
title: "Session plan — 15 sessions up to sending it for her review"
tags: [guide]
created: 2026-12-09
updated: 2026-12-09
status: complete
source_file: "artifact/content/00b-plan.txt"
---

A concrete schedule from the set-up session to sending her `Practices.ipynb` for an informal review: what to open each session, which sections to read, which file to run, and what "done" looks like. The A–Z tab gives the frame and the reasons; this tab gives the work, in order.

## How to use this tab

Fifteen sessions, taken in order from the top. A session is about 2–3 hours (a suggestion; go at your own pace); if a session's "Done when" line is not met, repeat it before moving on.

| | |
|---|---|
| **15** | sessions, from set-up to submission |
| **4** | weeks, lecture and practice studied side by side |
| **1** | file for her: `practice/Practices.ipynb` |

**→** Buổi 0 Chuẩn bị · Set up → Buổi 1–2 WK1 → Buổi 3–4 WK2 → Buổi 5–7 WK3 → Buổi 8–11 WK4 → Buổi 12–13 Ôn · Review → Buổi 14 Gửi Cô · Submit

| Session | Content | Done when |
|---|---|---|
| 0 | Set up the machine and materials | `wk1.ipynb` runs without errors |
| 1–2 | WK1 Data Understanding | WK1 quiz about 4 in 5, the small exercise runs |
| 3–4 | WK2 Preparation, Pipeline, baselines | you rewrite the Pipeline and get 37 columns |
| 5–7 | WK3 Model comparison, imbalance | you can explain 0.978 vs 0.379 |
| 8–11 | WK4 Selection, explainability, fairness, deployment | you reload the saved Pipeline in a new notebook and predict |
| 12–13 | Review all 4 weeks on `Practices.ipynb` | you answer the 3 check questions without looking |
| 14 | Final check and send it to her | every checklist item is ticked |

## What one session looks like

1. Read the session's theory on the wiki first, in words, before any code.
2. Open the week's Lecture tab and read **one section** (the "What each step does" table at the top says what it does), with the same stretch of `lectures/Lectures.ipynb` open alongside.
3. Press "Practice" in the top bar: the tab jumps to the same section of the practice. Read it, run the matching cells in `practice/wk{n}.ipynb`, and compare what the two sides do alike and differently.
4. Press "Lecture" to go back and move to the next section. Repeat until the session's sections are done.
5. End the session with 3 lines in your notes (see the last section of this tab).

> [!note]
> `lectures/Lectures.ipynb` is for READING: the outputs are already there, and a rerun takes over an hour and needs a side environment for CTGAN. The practice notebooks `practice/wk{n}.ipynb` are worth running: a few minutes per week.

## Session 0 — Set up

1. Read "The big picture of a project" in the A–Z tab (about 15 minutes): the 6 phases of a project and which week does which.
2. Open [[overview]] (the wiki home page) and this artifact's WK1 tab.
3. `conda activate AIDS_Maryam_Miradi`, start JupyterLab in `practice/`, open `wk1.ipynb`, then Kernel → Restart & Run All.
4. Open `lectures/Lectures.ipynb` and its first cell: the 4-week contents and the list of patched spots.
5. Start an empty notes file (paper or a file).

> [!tip]
> Done when: `wk1.ipynb` runs to the end without errors, and the wiki home page, the WK1 tab and `Lectures.ipynb` all open.

## WK1 — Sessions 1–2: Data Understanding

In `Lectures.ipynb`: cells 2–98. In `Practices.ipynb`: cells 4–62.

### Session 1 — Setup, collect, describe

1. Theory: [[1-WK1-hieu-du-lieu/index|the WK1 week page]] (frame and step table) → [[wk1-data-understanding]] → [[crisp-dm]].
2. Lecture ↔ practice, section by section: Setup and Installation → 1. Collect Initial Data → 2. Describe Data.
3. Watch for: labels `>50K.` and `>50K` must be merged before the 0/1 column; UCI Adult has 48,842 rows, 23.9% positive; Bank Marketing 45,211 rows, 11.7% positive.

### Session 2 — Explore, verify quality, self-test

1. Theory: [[point-biserial-correlation]], [[network-graph-categorical-eda]].
2. Lecture ↔ practice: 3. Explore Data → 4. Verify Data Quality.
3. Open [[wk1-practice]] and reread her feedback on WK1 (92/100): data-quality verification lost the most (82%) for 2 rename bugs that overwrote data. Find where `wk1.ipynb` now does it right.
4. Read "Common mistakes" in both tabs, then do [[wk1-quiz]] without opening the answers.
5. Small exercise (blank notebook, no peeking): positive rate, `unknown` count per column, point-biserial of every numeric column with the label, and 5 to-dos for WK2.

> [!tip]
> WK1 is done when you can say why `duration` must go, why `pdays = -1` is disguised missing data, and why `day_of_week` is really the day of the month.

## WK2 — Sessions 3–4: Preparation, Pipeline, baselines

In `Lectures.ipynb`: cells 100–247. In `Practices.ipynb`: cells 64–159.

### Session 3 — Data preparation

1. Theory: [[2-WK2-chuan-bi-du-lieu/index|the WK2 week page]] → [[wk2-data-preparation-feature-engineering]] → [[hierarchical-clustering-categorical-grouping]].
2. Lecture ↔ practice: Setup → Data Understanding in Short → Data Preparation.
3. Watch for: split train/test BEFORE any deeper analysis; every per-column decision comes from WK1's to-do list.

### Session 4 — Feature engineering, modelling, self-test

1. Theory: [[sklearn-column-transformer-pipeline]], [[random-forest]], [[logistic-regression]].
2. Lecture ↔ practice: Feature Engineering → Modelling → Next week.
3. Study `CustomFeatureCreator` and `build_feature_pipeline()` in the WK2 Practice tab: both are reused unchanged in WK3–WK4.
4. "Common mistakes" in both tabs → [[wk2-quiz]].
5. Small exercise: in a blank notebook, rewrite `CustomFeatureCreator` and `build_feature_pipeline()` and check the matrix has exactly 37 columns.

> [!tip]
> WK2 is done when you can explain why always guessing "no" scores 88% accuracy yet only 0.117 AUPRC, and why the Pipeline may only be `fit` on train.

## WK3 — Sessions 5–7: Model comparison, imbalance

In `Lectures.ipynb`: cells 249–301. In `Practices.ipynb`: cells 161–235.

### Session 5 — A new metric, 9 models

1. Theory: [[3-WK3-modelling/index|the WK3 week page]] → [[wk3-modelling-imbalance-deep-learning]] → [[auprc]].
2. Lecture ↔ practice: Setup → Feature Engineering → Modelling Part I.
3. Watch for: why the metric moves from accuracy to AUPRC when positives are rare.

### Session 6 — XGBoost and imbalance handling

1. Theory: [[xgboost]], [[imbalanced-data-resampling]].
2. Lecture ↔ practice: the first half of Modelling Part II (9 models, native XGBoost with early stopping, SMOTE/ADASYN/undersampling).
3. The key lesson of the course: SMOTE before CV gives AUPRC 0.978 (illusory); inside the Pipeline it is 0.379 (real).

### Session 7 — Hyperopt, Keras, CTGAN, self-test

1. Theory: [[hyperopt-tpe]], [[ctgan]].
2. Lecture ↔ practice: the second half of Modelling Part II (Hyperopt, a Keras MLP, CTGAN); her CTGAN and Hyperopt parts run for a long time, so read the outputs only.
3. Watch for: a `tanh` output with `categorical_crossentropy` gives a NaN loss in the lecture; a binary task uses one sigmoid neuron.
4. "Common mistakes" → [[wk3-quiz]].
5. Small exercise: on Bank Marketing, measure SMOTE's AUPRC both ways (resample before CV, and inside an `imblearn` Pipeline) and write 3 sentences on why the numbers differ.

> [!tip]
> WK3 is done when you can explain in words why resampling must happen INSIDE each fold.

## WK4 — Sessions 8–11: Selection, explainability, fairness, deployment

The longest week. In `Lectures.ipynb`: cells 303–459. In `Practices.ipynb`: cells 237–376.

### Session 8 — WK3 recap and the model × strategy grid

1. Theory: [[4-WK4-danh-gia-trien-khai/index|the WK4 week page]] → [[wk4-model-selection-explainability-fairness-deployment]].
2. Lecture ↔ practice: Setup → Feature Engineering → Modelling Part I–II (quick recap) → Modelling Part III.
3. Watch for: CV on resampled data does not reflect real performance; always re-check on the test set.

### Session 9 — Unsupervised learning

1. Theory: [[pca-tsne-dimensionality-reduction]], [[kmeans-dbscan-clustering]], [[anomaly-detection]].
2. Lecture ↔ practice: Modelling Part IV.

### Session 10 — Explainability and fairness

1. Theory: [[shap]], [[fairlearn]].
2. Lecture ↔ practice: AI Explainability → AI Fairness.
3. Watch for: measure SHAP and fairness on the TEST set, not on resampled train; the practice cuts the deployed model's TPR gap across age groups from 0.458 to 0.031 with ThresholdOptimizer (learned on out-of-fold probabilities).

### Session 11 — Deployment, self-test

1. Lecture ↔ practice: Deployment Pipeline. The deployed model is the CV winner of the 9 × 6 grid (Extra Trees + ORIGINAL); tuned, it scores AUPRC 0.424 on test with a 0.18 threshold chosen on out-of-fold predictions.
2. Try the app: `cd practice && streamlit run app.py` (run `wk4.ipynb` first so `models/` exists).
3. "Common mistakes" → [[wk4-quiz]].
4. Small exercise: save the Pipeline with `joblib`, open a NEW notebook, reload it and predict for a customer you type in; compute TPR by age group with `MetricFrame` on the test set.

> [!tip]
> WK4 is done when you can say why the whole Pipeline (with the feature step) is saved, not just the model.

## Sessions 12–13 — Review all 4 weeks on the combined file

### Session 12 — Weeks 1–2 in `Practices.ipynb`

1. Read the Synthesis tab: the CRISP-DM map and the 4 threads (metric, leakage, imbalance, model families).
2. Open `practice/Practices.ipynb` with the WK1–4 · Practice tab alongside; read cell 0 (the contents), then Week 1 and Week 2 as one continuous piece. This is the file going to her, so know it best.
3. Write down: what WK1 hands to WK2, and what WK2 hands to WK3.

### Session 13 — Weeks 3–4 and the cumulative self-test

1. Read on through Week 3 and Week 4 of `Practices.ipynb`.
2. Do [[cumulative-quiz]] and the whole Self-test tab without opening the answers first.
3. Redraw the 4-week map (WK1 issue list → WK2 Pipeline → WK3 candidate models → WK4 deployed model) without looking.

> [!tip]
> Done when you can answer without looking: "why is CV 0.97 but test only 0.38?", "why save the whole Pipeline, not just the model?", "when is accuracy a bad metric?".

## Session 14 — Before sending it for her review

1. Run `practice/Practices.ipynb` with Kernel → Restart & Run All with the "Python (AIDS + CTGAN)" kernel on your machine (about 22 minutes; keep it plugged in so it does not sleep); no cell may fail.
2. Read cell 0 and the 4 "Grader's note" cells: she reads these first, so you should be able to restate each one.
3. Pick 5 code cells at random and explain what each does and why; for any you cannot, go back to that week's tab.
4. Decide whether to keep the Vietnamese half of the bilingual comment cells (she reads English).
5. Prepare the files: just `Practices.ipynb`; add `app.py` if you want her to try the app.
6. The email to her: say the file combines the 4 weeks, only duplicate Setup was left out (noted in each "Grader's note"), the separate `wk1–wk4.ipynb` files are available if she wants them, and the notebooks were revised with AI assistance.

> [!warning]
> Stating the AI assistance keeps things transparent and lets her comment on what you actually need to learn. That makes step 3 the most important: whatever cell she asks about, you must answer from your own understanding.

## Notes for each session

End each session with exactly 3 lines; reread them all in sessions 12–13.

1. **Understood today:** one sentence, in your own words.
2. **Still stuck on:** which cell or section, and why.
3. **Question:** to ask me, or to save for her when you submit.

> [!note]
> Stuck for more than 20 minutes on one spot: note it and move on, or ask me right away; do not lose a whole session to one cell.

[[0-lo-trinh-hoc/index|← The A–Z study path]] · [[overview|Home]] · [[1-WK1-hieu-du-lieu/index|WK1 →]]
