---
type: guide
title: "The A–Z study path — Start here"
tags: [guide]
created: 2026-12-09
updated: 2026-12-09
status: complete
source_file: "artifact/content/00-start.txt"
---

One single path, from Step 1 to Step 41: study her lectures and the practice side by side, one section at a time, then review all 4 weeks and send it to her for review. Everything to study is in this artifact and the 4 practice notebooks on your machine; nothing else needs to be opened.

## How to follow this path

Go in order from Step 1 down. Each step says three things: **Open** (which tab, which section), **Do** (what to read, what to run), **Done when** (which numbers you see, which question you can answer). If "Done when" is not met, redo that step before moving on.

**→** A. Chuẩn bị · Set up (1–3) → B. WK1 (4–10) → C. WK2 (11–17) → D. WK3 (18–25) → E. WK4 (26–35) → F. Ôn và gửi Cô · Review and submit (36–41)

| Part | Steps | Suggested time | Part done when |
|---|---|---|---|
| A. Set up | 1–3 | 1 session | `wk1.ipynb` runs cleanly and you can use the artifact's buttons |
| B. WK1 Data Understanding | 4–10 | 2 sessions | you can say why `duration` must go |
| C. WK2 Preparation, Pipeline | 11–17 | 2 sessions | you rewrite the Pipeline and get 37 columns |
| D. WK3 Model comparison, imbalance | 18–25 | 3 sessions | you can explain 0.978 vs 0.379 |
| E. WK4 Selection, explainability, fairness, deployment | 26–35 | 4 sessions | the app predicts for a client |
| F. Review all 4 weeks and submit | 36–41 | 2–3 sessions | the email is sent |

> [!note]
> A session is about 2–3 hours, only a suggestion. Stuck for more than 20 minutes on one spot: note it and move on, or ask me; do not lose a whole session to one code cell.

### The artifact's screen

- **Top bar, row 1:** WK1, WK2, WK3, WK4 pick the week; WK1–4 is the two combined files; ∑ Synthesis, ? Self-test and ▶ Start from scratch are for Part F.
- **Top bar, row 2:** the **Lecture** button (her UCI Adult data) and the **Practice** button (your Bank Marketing data). Whatever section you are in, pressing the other button jumps to the section of the same name on the other side.
- **Contents on the left:** the tab's sections, with the one you are reading highlighted. On a phone, press "☰ Contents" to open it.
- **Each week tab has two layers.** The top layer: summary sections under the notebook's own headings (main idea, key code, results, warnings). The bottom layer, the last section **"Line-by-line code walkthrough"**: every code cell of the notebook, each line explained, with "Output when run" to show the real output.

### One step is 4 things

1. **Lecture:** open the week's tab, press "Lecture", read the step's summary section. Then in Contents, go down to "Line-by-line code walkthrough" → the heading of the same name, and read each code cell with its output.
2. **Practice:** press "Practice" and read the same section on Bank Marketing. Watch the warning boxes and the word "(added)": that is where the practice differs from or corrects the lecture.
3. **Run:** in Jupyter, run the cells under the same heading in `practice/wk{n}.ipynb` with Shift+Enter, one at a time. Compare the numbers on screen with those in the "Done when" line.
4. **Note:** one line in your notes: what you understood today, what is still unclear.

> [!note]
> Her lectures only need READING in the artifact: the code and outputs are all in the tabs, so there is no need to open or run `Lectures.ipynb`. Only the 4 practice notebooks need running.

## A. Set up

### Step 1 — The problem and the 6 phases

**Do:** read the table below. The whole course is ONE project going through 6 phases (called CRISP-DM); each week does one or two phases and hands its output to the next. The lecture works on UCI Adult (predicting income above $50K a year); the practice runs the very same steps on Bank Marketing (predicting whether a client takes a term deposit).

| Phase | Week | What | Hands over |
|---|---|---|---|
| 1. Business understanding | before WK1 | what to predict, for whom, measured how | a one-line problem statement |
| 2. Data understanding | WK1 | see what the data holds, lacks, skews | a to-do list of fixes |
| 3. Data preparation | WK2 | fix each issue, build features, wrap in a Pipeline | a reusable Pipeline |
| 4. Modelling | WK2–WK3 | baselines, many models, imbalance handling | a few candidate models |
| 5. Evaluation | WK4 | pick the model, explain it, check fairness | one model checked on test |
| 6. Deployment | WK4 | save the Pipeline, write an app | a model file + an app |

> [!tip]
> Three principles throughout, which are also the three most common mistakes: (1) never let test data leak into training; (2) with imbalanced data, do not trust accuracy, use AUPRC; (3) always compare with a "naive guess" baseline. The path comes back to these three many times.

**Done when:** you can say which week does which phase, and what the practice predicts.

### Step 2 — Install the environment and test-run

**Do:** type the commands below in Terminal. Only needed once.

**The Python environment**
```bash
conda activate AIDS_Maryam_Miradi      # pandas 3, scikit-learn, xgboost, imbalanced-learn,
                                       # hyperopt, tensorflow, shap, fairlearn, streamlit
# CTGAN (WK3-WK4) needs PyTorch and pandas < 3: a side env that reuses
# everything else from the main env, registered as its own Jupyter kernel
python -m venv --system-site-packages ~/venvs/ctgan
~/venvs/ctgan/bin/pip install ctgan "pandas<3"
~/venvs/ctgan/bin/python -m ipykernel install --user --name aids-ctgan \
    --display-name "Python (AIDS + CTGAN)"

cd "practice" && jupyter lab           # open wk1.ipynb -> kernel "Python (AIDS + CTGAN)"
                                       # -> Kernel -> Restart & Run All
```

- In JupyterLab open `wk1.ipynb`, pick the kernel **"Python (AIDS + CTGAN)"** (top right), then Kernel → Restart & Run All. All 4 practice notebooks use this kernel.

> [!warning]
> Do not install `ctgan` into the main environment: it downgrades pandas to 2.x for everything else.

**Done when:** `wk1.ipynb` runs to the last cell with no red error.

### Step 3 — Get to know the artifact

1. Press **WK1** in the top bar, then **Lecture**. In Contents press "2. Describe Data".
2. Press **Practice**: the screen jumps to "2. Describe Data" of the practice. Press **Lecture** to go back.
3. In Contents, go down to the last section, "Line-by-line code walkthrough", open a cell and press "Output when run".
4. Start a notes file (paper or a file).
**Done when:** you can switch Lecture ↔ Practice at the same section and find the line-by-line walkthrough.

## B. WK1 — Data Understanding

This week changes nothing in the data, it only investigates: what is there, what is missing, where it skews, which columns relate to the label. The output is the to-do list for WK2. Notebook to run: `practice/wk1.ipynb`.

### Step 4 — WK1 overview

- **Open:** tab WK1 → Lecture → "Overview"; then Practice → "Overview".
- **Do:** read the "What each step does" table on both sides: it maps the 4 sections ahead. On the practice side also read "What the practice piece did well, and her comments" (your WK1 piece scored 92/100).
- **Done when:** you can describe both datasets: UCI Adult, 48,842 people, 23.9% earn over $50K; Bank Marketing, 45,211 clients, 11.7% subscribe.

### Step 5 — Setup and Installation

- **Open:** WK1 → Lecture → "Setup and Installation"; then Practice, same section.
- **Do:** understand the 4 blocks every one of her notebooks has: Install Libraries, Load Libraries, Load Constants (constants such as the dataset id and the label name), Load All Functions (reusable helpers). Run the Setup cells in `wk1.ipynb`.
- **Done when:** you can say why `duration` is put in a "column to drop" constant from the start (it is only known after the call).

### Step 6 — 1. Collect Initial Data

- **Open:** WK1 → Lecture → "1. Collect Initial Data"; then Practice.
- **Do:** see how data is loaded from UCI with `fetch_ucirepo` (lecture `id=2`, practice `id=222`). Run this section's cells.
- **Done when:** your machine prints 45,211 rows × 16 columns.

### Step 7 — 2. Describe Data

- **Open:** WK1 → Lecture → "2. Describe Data"; then Practice.
- **Do (lecture):** each column's type and missing count. Watch the disguised missing values: besides NaN there is `?` (1,836 workclass rows), which `isnull()` cannot count.
- **Do (practice):** the column UCI calls `day_of_week` is really the day of the month, 1–31; `pdays = -1` means "never contacted". Run the cells.
- **Done when:** you can name three kinds of disguised missing values: `?`, `unknown`, `-1`.

### Step 8 — 3.1 General Exploration

- **Open:** WK1 → Lecture → "3.1 General Exploration" and "3.1.1 Speed up Your Exploration"; then Practice.
- **Do:** look at each column's distribution and the positive rate per group. Lecture: capital-gain is heavily right-skewed, so it needs `log1p`. Practice: clients who said yes in the previous campaign subscribe at 64.7% (5.5 times the overall rate); May has the most calls but the worst rate. Run the cells.
- **Done when:** you can point to the 3 columns most related to subscribing (poutcome, contact, month).

### Step 9 — 3.2 Correlations and 3.3 Network Analysis

- **Open:** WK1 → Lecture → "3.2 Correlations", "3.3 Advance exploration"; then Practice.
- **Do:** learn to pick the association measure by variable type: point-biserial (numeric column vs 0/1 label), Cramér's V (two text columns). Lecture: education-num relates most, fnlwgt hardly at all, so WK2 drops fnlwgt. Read the warning: the original code builds the numeric label before cleaning it. Practice: dropping -1 flips pdays' correlation (+0.10 to -0.15). Run the cells.
- **Done when:** you can explain how a special value like -1 can reverse a conclusion.

### Step 10 — 4. Verify Data Quality, then the WK1 self-check

- **Open:** WK1 → Lecture → "4. Verify Data Quality"; then Practice.
- **Do:** the lecture merges 4 label spellings into 2, turns `?` into missing, imputes (read why mode imputation is risky), notes feature ideas. Practice: range rules, informative missingness, `duration` as a leakage column; the to-do list for WK2. Run the rest of `wk1.ipynb`.
- **Then:** read "Common mistakes" and "Self-check" on both sides; answer before opening the answers. Then the **? Self-test** tab → section WK1.
- **Small exercise:** blank notebook, no peeking: positive rate, `unknown` count per column, point-biserial of every numeric column with the label, and 5 to-dos for WK2.

> [!tip]
> WK1 is done when you can say why `duration` must go, why `pdays = -1` is disguised missing data, and why `day_of_week` is really the day of the month.

## C. WK2 — Preparation, Pipeline, baselines

This week fixes each issue on WK1's list and wraps every transformation in one Pipeline. That Pipeline is reused unchanged in WK3 and WK4, so this is the week to understand most thoroughly. Notebook to run: `practice/wk2.ipynb`.

### Step 11 — WK2 overview

- **Open:** tab WK2 → Lecture → "Overview"; then Practice → "Overview" and "What was changed and why".
- **Do:** read the "What each step does" table on both sides.
- **Done when:** you can state the week's output: a Pipeline that takes raw data and returns a numeric matrix for the model.

### Step 12 — Setup and Data Understanding in Short

- **Open:** WK2 → Lecture → "Setup", "Data Understanding in Short"; then Practice.
- **Do:** lecture: Load All Functions adds load/split helpers and `CustomFeatureCreator`; practice: helpers to load data, summarise columns, assess models. "Findings about Data" recaps WK1's to-do list. Run the matching cells in `wk2.ipynb`.
- **Done when:** the Setup cells run cleanly and you can recall 3 big items from WK1's list.

### Step 13 — Data Preparation 1–2: split off the test set first

- **Open:** WK2 → Lecture → "Data Preparation" → items 1 and 2; then Practice.
- **Do:** give each row an ID, then split train/test with `stratify=y` BEFORE any deeper analysis. From here the test set stays locked. The practice drops `duration` at this step. Run the cells.
- **Done when:** your machine prints 36,168 train and 9,043 test rows, both at 11.7% yes; and you can say why looking at the test set while deciding is data leakage.

### Step 14 — Data Preparation 3–4: a decision per column

- **Open:** WK2 → Lecture → "3. Format & Clean Data", "4. Construct Data"; then Practice.
- **Do:** one analysis cell and one decision per column: merge rare levels, group jobs with a dendrogram (computed on train), log skewed columns, build 0/1 flags. The practice uses a signed log for `balance` because it has negatives. Run the cells.
- **Done when:** you can explain why the dendrogram must be computed on train, not on all the data.

### Step 15 — Feature Engineering: build the Pipeline

- **Open:** WK2 → Lecture → "Feature Engineering"; then Practice.
- **Do:** study the line-by-line walkthrough of `CustomFeatureCreator` and `build_feature_pipeline()`: the feature step + `ColumnTransformer` (scale numeric, one-hot text) wrapped in one Pipeline. The lecture uses `remainder='passthrough'` (silently keeps any forgotten column); the practice uses `remainder='drop'` and lists every column. Run the cells.
- **Done when:** the matrix has 37 columns (lecture: 19), and you can say why the Pipeline may only be `fit` on train.

### Step 16 — Modelling: baselines

- **Open:** WK2 → Lecture → "Modelling" (items 1–5); then Practice, including "3.3 The decision threshold (added)".
- **Do:** Random Forest and Logistic Regression, classification reports, cross-validation (CV), feature importance. Lecture: 83–84% accuracy sounds good but catches only about 60% of the >50K people. The practice adds an "always no" model (Dummy) as the floor, and picks the threshold on train's out-of-fold predictions, not on test. Run the cells.
- **Done when:** your machine prints: Dummy accuracy 0.883 but AUPRC 0.117; Random Forest AUPRC about 0.42.

### Step 17 — WK2 self-check

- **Do:** read "Next Week", "Common mistakes", "Self-check" on both sides; then the **? Self-test** tab → section WK2.
- **Small exercise:** in a blank notebook, rewrite `CustomFeatureCreator` and `build_feature_pipeline()` and check the matrix has exactly 37 columns.

> [!tip]
> WK2 is done when you can explain why always guessing "no" scores 88% accuracy yet only 0.117 AUPRC, and why the Pipeline may only be `fit` on train.

## D. WK3 — Model comparison, XGBoost, imbalance

This week switches the metric to AUPRC, compares 9 models on the same folds, studies XGBoost and tries ways to handle imbalance. The biggest lesson of the course is in Step 22. Notebook to run: `practice/wk3.ipynb` (the CTGAN and Hyperopt cells take longer; let them run).

### Step 18 — WK3 overview and Setup

- **Open:** tab WK3 → Lecture → "Overview", "Setup"; then Practice → "Overview", "What was changed and why", "Setup".
- **Do:** the new libraries this week: xgboost, imbalanced-learn, Hyperopt, Keras, CTGAN. The practice's Load All Functions carries WK2's feature code unchanged, so the notebook runs on its own. Run the Setup cells.
- **Done when:** Setup runs cleanly on the "Python (AIDS + CTGAN)" kernel.

### Step 19 — Feature Engineering and Modelling Part I: the AUPRC metric

- **Open:** WK3 → Lecture → "Feature Engineering", "Modelling Part I"; then Practice.
- **Do:** WK2's Pipeline reruns unchanged; what is new is AUPRC (the area under the precision–recall curve). A random guess scores AUPRC equal to the positive rate: 0.24 in the lecture, 0.117 in the practice. Run the cells.
- **Done when:** you can explain why AUPRC suits a rare positive class better than accuracy and ROC-AUC.

### Step 20 — Modelling Part II: comparing 9 models

- **Open:** WK3 → Lecture → "Comparison of 9 Different Models"; then Practice.
- **Do:** 9 algorithms scored on the same folds with the same AUPRC. Read "Reading the table" for why Decision Tree is lowest and AdaBoost weak. The practice wraps each model in `Pipeline(prep → model)`. Run the cells.
- **Done when:** you can say which model leads (lecture: XGBoost 0.7976; the two boosting models on top).

### Step 21 — XGBoost 1–2

- **Open:** WK3 → Lecture → "XGBoost — 1." and "XGBoost — 2."; then Practice.
- **Do:** `xgb.train` with early stopping: stop when validation AUPRC stops improving. The lecture warning: monitoring the training data itself means early stopping never stops. Run the cells.
- **Done when:** your machine prints about 167 rounds and a test AUPRC of 0.4337.

### Step 22 — Imbalanced Data 1: the course's biggest lesson

- **Open:** WK3 → Lecture → "XGBoost for Imbalanced Data — 1."; then Practice.
- **Do:** SMOTE, ADASYN, undersampling, CTGAN. The lecture resamples ALL of train before CV, so its 0.95+ scores are illusory. The practice measures the same model two ways: SMOTE 0.978 (leaky) vs 0.379 (correct, sampler inside the Pipeline); CTGAN 0.931 vs 0.312. Run the cells.

> [!tip]
> Resampling must happen INSIDE each fold: done beforehand, the validation fold holds synthetic points interpolated from training-fold points and a 50/50 class ratio, so the score inflates by itself.

- **Done when:** you can explain in words why the same model scores 0.978 and 0.379.

### Step 23 — Imbalanced Data 2–3: Hyperopt

- **Open:** WK3 → Lecture → "XGBoost for Imbalanced Data — 2." and "— 3."; then Practice.
- **Do:** Hyperopt searches good parameters. Lecture: 50 trials, 37 minutes, AUPRC 0.959 to 0.9635, but tuned on leaky SMOTE data, so it optimises the measurement error itself. The practice tunes on correct CV. Run the cells.
- **Done when:** your machine prints CV about 0.425 and test 0.4337.

### Step 24 — Deep Learning 1–2 and the test summary

- **Open:** WK3 → Lecture → "Deep Learning — 1." and "— 2."; then Practice, plus "Summary on the test set (added)".
- **Do:** a Keras neural network. Lecture: a `tanh` output with `categorical_crossentropy` gives `loss: nan` and the network predicts one class only. The practice uses one sigmoid neuron. CTGAN generates 27,706 fake yes clients but loses the strongest signal (previous campaign success: 3.2% vs 18.4% real). Run the cells.
- **Done when:** your machine prints MLP test 0.4251 and the 9-model test table within 0.318–0.434.

### Step 25 — WK3 self-check

- **Do:** "Common mistakes" and "Self-check" on both sides; the **? Self-test** tab → section WK3.
- **Small exercise:** on Bank Marketing, measure SMOTE's AUPRC both ways (resample before CV, and inside an `imblearn` Pipeline) and write 3 sentences on why the numbers differ.

> [!tip]
> WK3 is done when you can explain in words why resampling must happen INSIDE each fold.

## E. WK4 — Selection, explainability, fairness, deployment

The longest week. Its questions: is the best number real, what does the model rely on, is it fair, and how is it used. Notebook to run: `practice/wk4.ipynb`. At the start of Step 26 press Kernel → Restart & Run All for the whole notebook (the model grid takes a few minutes) and read while it runs.

### Step 26 — Overview, Setup, Part I–II

- **Open:** tab WK4 → Lecture → "Overview", "Setup", "Feature Engineering", "Modelling Part I", "Modelling Part II"; then Practice, plus "What was changed and why".
- **Do:** mostly a recap of WK3. New: XGBoost + CTGAN. Lecture: CV 0.9639 but test only 0.7951, even lower than 0.8024 without resampling.
- **Done when:** you can say why high CV with low test is exactly Step 22's lesson.

### Step 27 — Modelling Part III: the model × strategy grid

- **Open:** WK4 → Lecture → "Modelling Part III"; then Practice.
- **Do:** try every model × imbalance-strategy combination (lecture 54; practice 61, taking 7.4 minutes). The practice uses correct CV, with leaky CV for SMOTE and CTGAN alongside, to show that picking by leaky CV picks the worst combinations.
- **Done when:** your run shows the winner Extra Trees + ORIGINAL (no resampling) at 0.4230, and you can state the conclusion: on this data the best imbalance treatment is to keep real data and tune the threshold.

### Step 28 — Modelling Part IV: unsupervised learning

- **Open:** WK4 → Lecture → "Modelling Part IV" (PCA, t-SNE, K-Means · DBSCAN, anomaly detection); then Practice.
- **Do:** see what structure the data has without the label: reduce dimensions to plot, cluster, find outliers. Read the lecture warning about k=3 vs k=10.
- **Done when:** you can say why anomaly detection loses to the supervised model (practice 0.219 vs 0.434): clients who subscribe are not "abnormal", only different.

### Step 29 — AI Explainability: SHAP

- **Open:** WK4 → Lecture → "AI Explainability"; then Practice.
- **Do:** global SHAP (which features matter to the whole model) and local SHAP (why the model scores one client the way it does). The lecture computes SHAP on CTGAN data; the practice on the test set.
- **Done when:** you can read the practice's SHAP plot and say whether the top two features (contact_missing, has_housing_loan) make business sense.

### Step 30 — AI Fairness: FairLearn

- **Open:** WK4 → Lecture → "AI Fairness"; then Practice.
- **Do:** `MetricFrame` measures metrics per group (lecture: sex, race, marital status; practice: age group on the test set). The lecture measures on train and picks thresholds 0.3 / 0.7 by feel; the practice lets `ThresholdOptimizer` learn per-group thresholds on out-of-fold probabilities.
- **Done when:** your run shows the TPR gap across age groups falling 0.196 → 0.091, and you can name the cost (precision falls 0.668 → 0.306).

### Step 31 — Deployment 1–2: select and check on test

- **Open:** WK4 → Lecture → "Deployment Pipeline" → items 1 and 2; then Practice.
- **Do:** a rerun from scratch as a production notebook. Read the warning carefully: the original `max(results, key=lambda x: x[1])` on a dict picks by the second letter of the model name. The test set only checks CV's choice; it is not a second selection.
- **Done when:** you can explain why you do not switch to whichever model is highest on test.

### Step 32 — Deployment 3–5: tune, pick the threshold, save

- **Open:** WK4 → Lecture → "3. Hyperparameter Tunning", "4. Saving the Best Model", "Build SHAP", "Fairness with FairLearn"; then Practice, including "4. Choosing the Decision Threshold (added)".
- **Do:** tune the winner with RandomizedSearchCV, pick the threshold out-of-fold, then save the WHOLE Pipeline (feature step + model) with its threshold using `joblib`. The lecture saves the model only, so an app receiving raw data would not know how to build the features.
- **Done when:** your run prints test AUPRC 0.424 at threshold 0.18; `practice/models/` holds the Pipeline file; the deployed model's TPR gap falls 0.458 → 0.031.

### Step 33 — Run the app

- **Do:** in Terminal: `cd practice && streamlit run app.py` (needs `wk4.ipynb` already run, so `models/` exists). Enter a client and press Submit.
- **Done when:** the app shows the client's probability of subscribing and the advice "Call first" or "Lower priority", based on the 0.18 threshold.

### Step 34 — WK4 self-check

- **Do:** "Common mistakes" and "Self-check" on both sides; the **? Self-test** tab → section WK4.
- **Small exercise:** open a NEW notebook, load the saved Pipeline with `joblib` and predict for a client you type in; compute TPR by age group with `MetricFrame` on the test set.

### Step 35 — Close WK4

> [!tip]
> WK4 is done when you can say why the whole Pipeline (with the feature step) is saved, not just the model, and why the threshold is 0.18 rather than 0.5.

## F. Review all 4 weeks and submit

### Step 36 — See the 4 weeks as one workflow

- **Open:** the **∑ Synthesis** tab.
- **Do:** read the CRISP-DM map, the 4 threads (metric, leakage, imbalance, model families) and the side-by-side lecture and practice numbers.
- **Done when:** you redraw without looking: WK1 issue list → WK2 Pipeline → WK3 candidate models → WK4 deployed model.

### Step 37 — Read the file going to her

- **Open:** the **WK1–4** tab → Practice (the "combined notebook `Practices.ipynb`" tab), and `practice/Practices.ipynb` in Jupyter.
- **Do:** read "Structure for a reviewer", then read the file from Week 1 to Week 4 as one continuous piece. Write down what each week takes from the one before and hands to the next.
- **Done when:** you can restate the first cell (the contents) and the 4 "Grader's note" cells: she reads these first.

### Step 38 — The cumulative self-test

- **Open:** the **? Self-test** tab and do everything from WK1 to "Across the weeks" without opening the answers first.
- **Do:** for any wrong answer, go back to that question's step in this path.
- **Done when:** you can answer without looking: "why is CV 0.97 but test only 0.38?", "why save the whole Pipeline, not just the model?", "when is accuracy a bad metric?".

### Step 39 — Rerun the file for her

- **Do:** open `practice/Practices.ipynb`, kernel "Python (AIDS + CTGAN)", Kernel → Restart & Run All (about 22 minutes; keep the machine plugged in so it does not sleep).
- **Then:** pick 5 code cells at random and explain what each does and why; for any you cannot, go back to its step.
- **Done when:** no cell fails, and all 5 random cells are explained.

### Step 40 — Send it for her review

1. Files: just `Practices.ipynb`; add `app.py` if you want her to try the app.
2. Email: say the file combines the 4 weeks (duplicate Setup left out, as each "Grader's note" says), the separate `wk1–wk4.ipynb` files are available if she wants them, and the notebooks were revised with AI assistance.

> [!warning]
> Stating the AI assistance keeps things transparent and lets her comment on what you actually need to learn. That makes Step 39 the most important: whatever cell she asks about, you must answer from your own understanding.

### Step 41 — After submitting (optional): redo it yourself

- **Open:** the **▶ Start from scratch** tab.
- **Do:** pick a new dataset and write 4 notebooks following the tab's skeleton, each running on its own. Only look at the worked example when stuck for more than 20 minutes.
- **Done when:** every item of the "Final checklist" at the end of that tab is ticked.

## When stuck

| Problem | Where to look |
|---|---|
| An idea is unclear | the step's summary section in the Lecture tab, then "Common mistakes" at the end of the tab |
| A line of code is unclear | that tab's "Line-by-line code walkthrough", under the same heading |
| A library-version error | the ∑ Synthesis tab → "Library-version pitfalls" |
| Your numbers differ from the step | check the "Python (AIDS + CTGAN)" kernel, then Restart & Run All from the top |
| CV suspiciously high (above 0.9) | almost certainly leakage: revisit Step 22 |
| Stuck for over 20 minutes | note it and move on, or ask me |

[[overview|Home]] · [[1-WK1-hieu-du-lieu/index|WK1 →]]
