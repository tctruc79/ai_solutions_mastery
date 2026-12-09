---
type: guide
title: "The A–Z study path — Start here"
tags: [guide]
created: 2026-12-09
updated: 2026-12-09
status: complete
source_file: "artifact/content/00-start.txt"
---

Work through the 4 weeks in a fixed order: understand her lectures, understand the practice, review across weeks, then redo all 4 weeks on a new dataset. Each step names the tab, file and wiki page to open, and what "done" looks like.

## Three goals

This path leads to three things you can do at the end:

1. **Understand the lectures:** explain what each of her weeks does and why, and read every code cell of the 4 original notebooks, including where the original code is wrong.
2. **Understand the practice:** explain where the Bank Marketing practice differs from the lecture, and why its numbers differ.
3. **Redo it yourself:** write 4 notebooks for a new dataset, each running on its own and submittable alone.

**→** Chuẩn bị · Set up → Học từng tuần, WK1 tới WK4 · Study each week, WK1 to WK4 → Ôn xuyên tuần · Review across weeks → Tự làm lại · Redo on a new dataset

| | |
|---|---|
| **4** | weeks, one 5-step loop each |
| **3** | places holding the same material: artifact, wiki, notebooks |
| **8** | notebooks to understand: 4 lectures + 4 practices |
| **1** | new dataset to redo at the end |

> [!note]
> For what to study today: the **Session plan** tab splits this path into 15 concrete sessions, from set-up to sending her `Practices.ipynb` for review.

## The big picture of a project

Before studying each week in detail, see the whole data science project from A to Z. It has the 6 CRISP-DM phases, and her course follows them in order. Each phase leaves a concrete product the next one builds on. When results miss the goal, loop back to phase 1 or 3.

**→** 1. Hiểu bài toán · Business → 2. Hiểu dữ liệu · Data (WK1) → 3. Chuẩn bị dữ liệu · Prepare (WK2) → 4. Xây model · Model (WK2–3) → 5. Đánh giá, chọn · Evaluate (WK4) → 6. Triển khai · Deploy (WK4)

| Phase | Week | What it leaves behind |
|---|---|---|
| 1. Business understanding | before WK1 | a short brief: target, metric, the "good enough" bar |
| 2. Data understanding | WK1 | a list of data issues, each with a decision |
| 3. Data preparation | WK2 | one Pipeline turning raw data into a numeric matrix |
| 4. Modelling | WK2–WK3 | a model × strategy table, 1–2 candidate models |
| 5. Evaluation | WK4 | the final model, a threshold, a report with explanations and fairness |
| 6. Deployment | WK4 | a model file and a working app |

### 1. Business understanding — before WK1

1. Write the problem as one sentence: predict what, for whom, to do what. For example: "predict which clients will open a term deposit, so the bank only calls the likely ones".
2. Fix the target, the unit of prediction (is a row a client or a call?) and the moment of prediction: what is known at that point.
3. Choose the metric from the cost of mistakes: is missing a client or a wasted call more expensive?
4. Set the "good enough" bar: at least better than a naive guess.

### 2. Data understanding — WK1

1. **Collect:** load the data, record its source, rows and columns.
2. **Describe:** each column's type, missing values, distributions, the target's class balance. Bank Marketing has only 11.7% subscribers: imbalanced data.
3. **Explore:** plot each feature against the target and against each other.
4. **Verify Data Quality:** find odd values (`pdays = -1`), redundant columns and leaking columns (`duration` is only known after the call).

### 3. Data preparation — WK2

1. Split train/test first, stratified on the target. From here the test set is locked away.
2. Work through the issue list: drop leaking columns, fill missing values, merge rare levels.
3. Feature engineering: build new features with business meaning.
4. Wrap every transformation in one Pipeline (`ColumnTransformer`: scale numbers, one-hot categories); it learns from train only.

### 4. Modelling — WK2–WK3

1. Baselines: always guess the majority class, then Logistic Regression. This is the bar to beat.
2. Compare several model families with cross-validation on train: Random Forest, XGBoost…
3. Handle imbalance (`class_weight`, SMOTE, undersampling) and resample INSIDE each fold. Resampling before the split gives a fake CV score: 0.978 against a true 0.379 in WK3.
4. Tune the hyperparameters of the best 1–2 models (Hyperopt).

### 5. Evaluation — WK4

1. Pick the final model on CV, then measure it on the test set exactly once.
2. Choose the decision threshold from the cost of mistakes, not the default 0.5.
3. Explain the model with SHAP: which features matter, and do they make business sense?
4. Check fairness with FairLearn: is the model skewed by age group or sex? Fix it if needed.
5. Compare with the bar from phase 1; if it falls short, go back to phase 3.

### 6. Deployment — WK4

1. Join the Pipeline and model into one object from raw columns to probability; save it with `joblib`.
2. Write an app (Streamlit) or API that takes raw data and returns a prediction.
3. Monitor it in use: does new data drift from the training data, and is retraining needed?

### Three rules across every phase

> [!tip]
> These are also the three most common mistakes in the course.

1. **No test or future information may leak into training:** split first; the Pipeline and resampling learn from train only.
2. **The metric must fit the problem:** on imbalanced data accuracy misleads; use AUPRC or F1.
3. **Always compare with a baseline:** 88% accuracy is worthless when always guessing "no" also scores 88%.

> [!note]
> Going into detail: the stages below give the study order; the Start-from-scratch tab gives the code for each step on a new dataset; the WK1–4 · Practice tab shows all 6 phases run on Bank Marketing in one file.

## Stage 1 — Set up

Goal: every resource opens and the notebooks run on your machine before you start studying.

| Resource | Where | When to use it |
|---|---|---|
| This artifact (15 tabs) | the shared link | study on phone or computer; tabs L/A explain the code line by line |
| The wiki (Quartz site) | the wiki home page [[overview]] | longer theory, concepts, weekly quizzes |
| Combined lecture notebook | `lectures/Lectures.ipynb` | her code and outputs, 4 weeks in one file |
| 4 practice notebooks | `practice/wk1.ipynb` … `wk4.ipynb` | run, change, experiment |
| Combined practice notebook | `practice/Practices.ipynb` | review the 4 practice weeks in one pass |
| 2 reference books | `raw/Free Materials/` | extra reading when a concept is unclear (chapter table below) |

**The Python environment**
```bash
conda activate AIDS_Maryam_Miradi      # pandas 3, scikit-learn, xgboost, imbalanced-learn,
                                       # hyperopt, tensorflow, shap, fairlearn, streamlit
# CTGAN (WK3-WK4 lectures AND practice) needs PyTorch and pandas < 3: a side env that
# reuses everything else from the main env, registered as its own Jupyter kernel
python -m venv --system-site-packages ~/venvs/ctgan
~/venvs/ctgan/bin/pip install ctgan "pandas<3"
~/venvs/ctgan/bin/python -m ipykernel install --user --name aids-ctgan \
    --display-name "Python (AIDS + CTGAN)"

cd "practice" && jupyter lab           # open wk1.ipynb -> kernel "Python (AIDS + CTGAN)"
                                       # -> Kernel -> Restart & Run All
```

The four practice notebooks and `Practices.ipynb` all run on the "Python (AIDS + CTGAN)" kernel (WK3–WK4 use real CTGAN, as in the lecture). In the code `xgboost` is imported BEFORE `ctgan`/`torch`, followed by `torch.set_num_threads(1)`: on macOS both libraries bring their own OpenMP, and the other order kills the kernel ("OMP: Error #179").

> [!tip]
> Stage 1 is done when `practice/wk1.ipynb` runs "Restart & Run All" without errors, and the wiki home page and tab L1 of this artifact both open.

> [!warning]
> Do not install `ctgan` into the main environment: it downgrades pandas to 2.x for everything else too. The side env keeps the downgrade there.

## Stage 2 — One 5-step loop per week

Study WK1 → WK2 → WK3 → WK4 in order, because each week uses the previous week's output. Each week goes through the 5 steps below; move on only when step 5 passes.

| Step | What to do | Where | Done when |
|---|---|---|---|
| 1. Get the frame | read "Where this week fits" and the "What each step does" table | the week page on the wiki | you can say what the week does in 3 sentences |
| 2. Learn the theory | read lecture L: definition, mechanism, why it is needed, then the code | the lecture page + the week's concepts | you can explain each concept in words, without code |
| 3. Read her code | read tab L top to bottom with the matching week in `Lectures.ipynb` open alongside | tab L + `lectures/Lectures.ipynb` | you know what each cell does and can point out the bugs in the original code |
| 4. Study the practice | run `practice/wk{n}.ipynb`, read tab A, compare each step with L | tab A + `practice/wk{n}.ipynb` + the practice page | you can explain why A's numbers differ from L's |
| 5. Self-test | answer the week's quiz without opening the answers, then do the small exercise below | the week quiz + the Self-test tab | about 4 in 5 correct and the small exercise runs |

> [!note]
> Steps 3 and 4 run side by side: tabs L and A share their headings, so after a section in L, press "Practice" in the top bar to jump to the same section in A.

### WK1 — Data Understanding

Open: [[1-WK1-hieu-du-lieu/index|the WK1 week page]] → [[wk1-data-understanding]] → tab L1 → tab A1 → [[wk1-quiz]].

- **Key idea:** nothing in the data is changed yet; you learn what is there, what is missing, where it is skewed and which columns relate to the label. The output is WK2's to-do list.
- **Numbers to remember:** UCI Adult 48,842 rows, 23.9% positive; Bank Marketing 45,211 rows, 11.7% positive.
- **Pitfalls:** merge `>50K.` and `>50K` before building the 0/1 column; disguised missing values such as `?`, `unknown`, `-1`; a column name can mislead (`day_of_week` is really day 1–31).
- **Small exercise:** without looking at the solution, rewrite on Bank Marketing: the positive rate, the `unknown` count per column, the point-biserial correlation of every numeric column with the label, and a 5-item to-do list for WK2.
- **Further reading:** Géron chapter 2 (End-to-End ML Project), the "Get the Data" and "Discover and Visualize" parts.

### WK2 — Data Preparation, Features, Baselines

Open: [[2-WK2-chuan-bi-du-lieu/index|the WK2 week page]] → [[wk2-data-preparation-feature-engineering]] → [[sklearn-column-transformer-pipeline]] → tab L2 → tab A2 → [[wk2-quiz]].

- **Key idea:** split off the test set BEFORE close analysis, then wrap every transformation in one Pipeline fitted on train only. WK3–WK4 reuse this Pipeline unchanged.
- **Numbers to remember:** Bank Marketing: always guessing "no" already scores 88% accuracy, AUPRC 0.117; Random Forest AUPRC 0.422. High accuracy means little on imbalanced data.
- **Pitfalls:** fitting a scaler or grouping levels on all data before the split; `remainder="passthrough"` silently keeps forgotten columns; reporting accuracy without an "always the majority class" baseline.
- **Small exercise:** in a blank notebook, rewrite `CustomFeatureCreator` and `build_feature_pipeline()` from the description in tab A2, then check that the matrix has the same 37 columns as the solution.
- **Further reading:** Géron chapter 2, "Prepare the Data" (ColumnTransformer, Pipeline); chapter 3 (precision, recall, PR curve); StatQuest chapters 6 (Logistic Regression) and 10 (Decision Trees).

### WK3 — Model Comparison, XGBoost, Imbalance

Open: [[3-WK3-modelling/index|the WK3 week page]] → [[wk3-modelling-imbalance-deep-learning]] → [[auprc]], [[xgboost]], [[imbalanced-data-resampling]], [[hyperopt-tpe]], [[ctgan]] → tab L3 → tab A3 → [[wk3-quiz]].

- **Key idea:** switch the metric to AUPRC, compare 9 models on the same folds, study XGBoost in depth, try imbalance fixes. The biggest lesson: resampling must happen INSIDE each fold.
- **Numbers to remember:** SMOTE before CV gives AUPRC 0.978 (inflated); SMOTE inside the Pipeline gives 0.379 (real); CTGAN 0.931 → 0.312 because its synthetic clients lose the previous-campaign signal; tuned XGBoost scores 0.434 on test.
- **Pitfalls:** resampling all of train before CV; a `tanh` output with `categorical_crossentropy` gives NaN loss (binary tasks use one sigmoid neuron); monitoring the training set in `xgb.train`, so early stopping never fires.
- **Small exercise:** on Bank Marketing, measure SMOTE's AUPRC two ways (resample before CV, and inside an `imblearn` Pipeline), then write 3 sentences on why the two numbers differ.
- **Further reading:** Géron chapter 7 (Ensemble Learning, boosting), chapters 10–11 (Keras); StatQuest chapters 2 (Cross Validation), 8 (Assessing Model Performance), 12 (Neural Networks).

### WK4 — Selection, Explainability, Fairness, Deployment

Open: [[4-WK4-danh-gia-trien-khai/index|the WK4 week page]] → [[wk4-model-selection-explainability-fairness-deployment]] → [[pca-tsne-dimensionality-reduction]], [[kmeans-dbscan-clustering]], [[anomaly-detection]], [[shap]], [[fairlearn]] → tab L4 → tab A4 → [[wk4-quiz]].

- **Key idea:** is the best number real, what drives the model, is it fair, and how is it used. This is where WK3's lesson shows: CV on resampled data does not reflect real performance.
- **Numbers to remember:** lecture: XGBoost + CTGAN has CV 0.9639 but test 0.7951, below 0.8024 without resampling; practice: the CV winner of the 9 × 6 grid (Extra Trees), tuned, scores 0.424 on test at threshold 0.18; the TPR gap across age groups falls from 0.458 to 0.031.
- **Pitfalls:** `max(results, key=lambda x: x[1])` on a dict picks by the second character of the model name; measuring SHAP and fairness on resampled training data; saving the model without the feature step.
- **Small exercise:** save the Pipeline with `joblib`, open a NEW notebook, load it and predict for one customer you type in; then compute TPR by age group with `MetricFrame` on the test set.
- **Further reading:** Géron chapter 8 (Dimensionality Reduction), chapter 9 (Unsupervised Learning: K-Means, DBSCAN, anomaly detection).

## Stage 3 — Review across weeks

Goal: see the 4 weeks as ONE workflow, not 4 separate lessons.

1. Read the Synthesis tab: the CRISP-DM map and the 4 threads (metric, leakage, imbalance, model families).
2. Read `practice/Practices.ipynb` top to bottom as one piece (with the WK1–4 · Practice tab open, which explains every cell of the combined file in order); note on paper what each week receives from the previous one and hands to the next.
3. Do [[cumulative-quiz]] and the whole Self-test tab without opening answers first.
4. Redraw the 4-week diagram (WK1 issue list → WK2 Pipeline → WK3 candidate models → WK4 deployed model) without looking.

> [!tip]
> Stage 3 is done when you can answer without looking: "why is CV 0.97 but test only 0.38?", "why save the whole Pipeline and not just the model?", "when is accuracy a bad metric?".

## Stage 4 — Redo on a new dataset

Open the "Start from scratch" tab and follow its order. It has the dataset criteria, her Setup frame, the tasks, skeleton code and the **Deliverable** for each week.

| Week | Deliverable | Check against |
|---|---|---|
| WK1 | `wk1.ipynb`: description, exploration, the to-do list for WK2 | tab A1 |
| WK2 | `wk2.ipynb`: the 4 functions in Load All Functions, the Pipeline, baselines with a Dummy floor | tab A2 |
| WK3 | `wk3.ipynb`: model comparison by AUPRC, resampling inside the Pipeline, the test results table | tab A3 |
| WK4 | `wk4.ipynb`: model grid, SHAP, fairness on test, the saved Pipeline; `app.py` optionally | tab A4 |

- One notebook per week, each running on its own ("Restart & Run All") and submittable alone.
- Write the code first; open the solution (tab A) only after being stuck for 20 minutes, and note where you got stuck.
- Before calling it done, go through the "Final checklist" at the end of the "Start from scratch" tab.

## Where to look when stuck

| Problem | Where to look |
|---|---|
| A concept is unclear | the concept page on the wiki (linked from the week page), then the matching book chapter |
| A line of code is unclear | tabs L/A, the line-by-line walkthrough at the end of the tab |
| Code fails because of a library version | the Synthesis tab, the library-version errors section |
| My numbers differ from the solution | check `random_state`, the train/test split, and whether resampling sits inside the Pipeline |
| CV is suspiciously high (> 0.9) | almost certainly leakage: see the "leakage" thread in the Synthesis tab |

## Companion reading

| Topic | Géron, Hands-On ML (2nd ed.) | StatQuest Illustrated Guide |
|---|---|---|
| An ML project end to end | ch. 2 | ch. 1 |
| Classification metrics, PR curve | ch. 3 | ch. 8 |
| Logistic Regression | ch. 4 | ch. 6 |
| Decision trees, Random Forest, boosting | ch. 6–7 | ch. 10 |
| Cross-validation | ch. 2 | ch. 2 |
| Neural networks with Keras | ch. 10–11 | ch. 12 |
| Dimensionality reduction, unsupervised learning | ch. 8–9 | — |

> [!note]
> The books are extra reading for when a concept is unclear; the lectures and practice stay the core.

Wiki links: [[overview]], [[5-tong-hop/index|Synthesis]], [[6-lam-lai-tu-dau/index|Start from scratch]].

[[overview|Home]] · [[1-WK1-hieu-du-lieu/index|WK1 →]]
