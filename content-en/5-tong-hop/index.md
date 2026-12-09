---
type: synthesis
title: "Cross-week synthesis — Four weeks as one workflow"
tags: [synthesis]
created: 2026-12-09
updated: 2026-12-09
status: complete
source_file: "artifact/content/09-all.txt"
---

## In this section

| Page | Content |
|---|---|
| [[crisp-dm]] | The 6-step CRISP-DM frame and which week covers which step |
| [[unified-pipeline]] | One unified pipeline from the 4 lecture weeks (attached notebook) |
| [[cumulative-quiz]] | The cross-week question set, 6 major comparisons |
| [[6-lam-lai-tu-dau/index\|Start from scratch]] | A 4-week skeleton to redo the course on another dataset |

Two combined notebooks: `lectures/Lectures.ipynb` (the 4 lecture weeks) and `practice/Practices.ipynb` (the 4 practice weeks) — see "The two combined notebooks" below.

The threads that run through the course: one Pipeline, one metric, one list of leaks to avoid, and a code skeleton to redo any classification project.

## The course on the CRISP-DM map

| Phase | Week | Question | Main tools |
|---|---|---|---|
| Data Understanding | WK1 | what is there, what is missing, where is it skewed? | `ucimlrepo`, `describe`, `value_counts`, point-biserial, Cramér's V, networkx |
| Data Preparation | WK2 | how do raw columns become repeatable features? | `train_test_split(stratify)`, transformer tự viết, `ColumnTransformer`, `Pipeline` |
| Modelling | WK2–WK3 | which model, which imbalance strategy? | 9 classifier, XGBoost, imbalanced-learn, Hyperopt, Keras |
| Evaluation | WK3–WK4 | is the number real, explainable, fair? | AUPRC, test set, SHAP, FairLearn |
| Deployment | WK4 | how does it get used? | `joblib`, Streamlit |

Two datasets run in parallel: the lectures use UCI Adult (48,842 people, 23.9% earn >50K), the practice uses UCI Bank Marketing (45,211 clients, 11.7% subscribe). Bank Marketing is more than twice as imbalanced, so every lesson about metrics and resampling shows more sharply.

## The two combined notebooks: lectures and practice

Besides the 4 separate notebooks on each side, two combined editions read all 4 weeks in one go: `lectures/Lectures.ipynb` (her 4 notebooks, UCI Adult) and `practice/Practices.ipynb` (the 4 practice notebooks, Bank Marketing). Both share one frame: one H1 per week, a few lines on what it builds on and adds, then the original headings.

**→** WK1 Hiểu dữ liệu · Understand → WK2 Chuẩn bị + Pipeline + model nền · Prepare + Pipeline + baselines → WK3 So sánh model + mất cân bằng · Compare + imbalance → WK4 Chọn, giải thích, công bằng, triển khai · Select, explain, fairness, deploy

|  | `lectures/Lectures.ipynb` | `practice/Practices.ipynb` |
|---|---|---|
| Source | the 4 originals in `raw/Lectures/` | `practice/wk1.ipynb` … `wk4.ipynb` |
| Setup WK2–WK4 | only new libraries, constants, functions | only what is new |
| Repeated parts | cells identical in code and output → ↺ notes | short recaps kept |
| For a reviewer | — | in English; a clickable contents table, a "Grader's note" opening each week listing exactly which Setup lines were left out, an "End of Week" line closing it; this is the file to submit |
| Output | re-run locally (about 70 min), 9 patches for newer libraries and original bugs, no failing cell; see the WK1–4 · Lectures tab | re-run top to bottom in one go (11 min, no errors), matching the 4 separate notebooks |
| Size | 460 cells (279 code), 6.3 MB | 367 cells (125 code), 2.2 MB |

Reading them side by side: open the week's L tab for the theory and the original code's bugs, then the matching A tab for the corrected version on Bank Marketing; the headings match, so the corresponding section is easy to find. The script that builds both: `practice/src/combine.py`.

## Thread 1: the metric

| Week | Metric | Why it changed |
|---|---|---|
| WK2 | accuracy, `f1_weighted` | 83–84% (Adult) and 89% (Bank) look good, but "always predict the majority" already reaches 76% / 88% |
| fixed) | positive-class F1, threshold | `f1_weighted` is dominated by the majority |
| WK3–WK4 | AUPRC (`average_precision`) | threshold-free, positive class only, floor = positive rate |

> [!tip]
> Always report the floor alongside: the "always majority" model (`DummyClassifier`) for accuracy, and the positive rate for AUPRC. A number with no floor to compare against cannot be read.

## Thread 2: data leakage

Almost every "too good" number in the course comes from some form of leakage: information from the evaluation data slipping into training. Here are the forms met so far.

| Leak | Seen in | Effect | Prevention |
|---|---|---|---|
| post-event variable | `duration` (A1) | useless in real use | drop before modelling |
| resample before CV | old A3 | vs a real 0.30–0.80 | sampler inside an `imblearn` Pipeline |
| tuning on leaky scores | L3 Hyperopt (`max_depth=14`) | optimises the measurement error | tune on leak-free CV |
| fitting preprocessing on all data | a WK2 risk | scaler/groups learn from test | split first; `Pipeline` |
| evaluating on train | old L4/A4 SHAP/fairness | always looks good | separate validation, test set |
| uncleaned label | L1 point-biserial | coefficients 20–25% too small | clean the label first |

> [!tip]
> The general rule: every step that LEARNS from data (scaler, encoder, grouping, SMOTE, CTGAN, PCA, threshold choice, tuning) belongs inside the Pipeline and sees only each fold's training part. The test set is used once, at the end.

## Thread 3: handling imbalance

| Technique | Mechanism | lecture) | practice, leak-free) |
|---|---|---|---|
| nothing | — | 0.7976 (XGBoost CV) | grid top) |
| `scale_pos_weight` / `class_weight` | heavier penalty on positive errors | in the grid by default | 0.3804 (XGB), 0.4205 (RF) |
| SMOTE | interpolate between positive neighbours | leaky | leaky 0.978 |
| ADASYN | like SMOTE, focused on hard spots | leaky | 0.3826 (XGB), 0.3896 (RF) |
| undersampling | drop negatives | leaky | 0.3747 (XGB), 0.4151 (RF) |
| CTGAN | a GAN learns the table's distribution | 0.9639 CV rò rỉ → 0.7951 test | except the Decision Tree); rò rỉ |
| lower the threshold | move the cut-off, keep the model | — | threshold 0.18 chosen out-of-fold: recall 0.207 → 0.526 (deployed model) |

Both datasets agree: measured correctly, resampling does not beat the original model. The cheapest, most effective path is to keep the real data, pick the model with a threshold-free metric (AUPRC), then choose the threshold by the problem's costs.

## Thread 4: choosing a model family

| Family | Examples | Strengths | Weaknesses |
|---|---|---|---|
| linear | Logistic Regression | fast, stable probabilities, interpretable | needs hand-made interactions and scaling |
| single tree | Decision Tree | easy to draw and read | overfits, 0/1 probabilities (0.16 AUPRC in A3) |
| bagging | Random Forest, Extra Trees | stable, little tuning | large files, slower prediction |
| boosting | Gradient Boosting, XGBoost, AdaBoost | usually strongest on tabular data | needs tuning; defaults can be too complex (A3) |
| probabilistic | Naive Bayes | very fast | independence assumption |
| neural net | Keras MLP | flexible | on mid-size tabular data no better than trees |

## Lecture and practice numbers side by side

| Milestone | UCI Adult (L) | Bank Marketing (A) |
|---|---|---|
| positive rate | 23.9% | 11.7% |
| "always majority" accuracy | ~76% | 88.3% |
| baseline WK2 | F1 >50K 0.64 | F1 yes 0.28–0.30, AUPRC 0.40–0.42 |
| best WK3 model | XGBoost 0.798 CV | Gradient Boosting and tuned XGBoost 0.434 test |
| highest leaky CV | 0.9653 (XGB + CTGAN, tuned) | 0.9778 (XGB + SMOTE) |
| final test | original) | CV winner of the grid), ngưỡng |
| PCA for 95% variance | 10 / 19 | 18 / 37 |
| best anomaly detector | Isolation Forest 0.616 | Isolation Forest 0.219 |

> [!note]
> AUPRC cannot be compared directly across the two datasets because the floors differ (0.24 vs 0.117). Compare "how many times the floor": Adult 0.80/0.24 ≈ 3.3×, Bank 0.43/0.117 ≈ 3.7×.

## A code skeleton to redo any project

**From raw data to a saved model, leak-free**
```python
# 1. Load and split FIRST
X, y = load_raw()                                   # drop post-event columns here
Train_X, Test_X, Train_y, Test_y = train_test_split(X, y, test_size=0.2,
                                                    stratify=y, random_state=42)

# 2. Features as fit/transform steps (custom class kept in Load All Functions)
prep_steps = [("features", CustomFeatureCreator()),
              ("columns", ColumnTransformer([...], remainder="drop"))]

# 3. Candidates: every learning step inside the pipeline
candidates = {
    "LR": ImbPipeline(prep_steps + [("model", LogisticRegression(max_iter=1000))]),
    "RF": ImbPipeline(prep_steps + [("model", RandomForestClassifier(class_weight="balanced"))]),
    "XGB+SMOTE": ImbPipeline(prep_steps + [("smote", SMOTE()), ("model", XGBClassifier())]),
}
skf = StratifiedKFold(5, shuffle=True, random_state=42)
cv = {k: cross_val_score(p, Train_X, Train_y, cv=skf, scoring="average_precision").mean()
      for k, p in candidates.items()}
print("floor:", Train_y.mean(), cv)

# 4. Tune the winner on the whole pipeline, score ONCE on test
search = RandomizedSearchCV(candidates[max(cv, key=cv.get)], param_dists, n_iter=20,
                            scoring="average_precision", cv=skf, random_state=42)
final = search.fit(Train_X, Train_y).best_estimator_
proba = final.predict_proba(Test_X)[:, 1]
print("test AUPRC:", average_precision_score(Test_y, proba))

# 5. Threshold by cost, explain, audit, save
#    threshold table -> SHAP on test -> MetricFrame on test -> joblib.dump(final, ...)
```

The full, runnable version on UCI Adult: [[unified-pipeline]].

## Library-version pitfalls

| Error / warning | Cause | Fix |
|---|---|---|
| `make_scorer(..., needs_proba=True)` | removed in recent scikit-learn | `scoring="average_precision"` |
| `AdaBoostClassifier(base_estimator=...)` | renamed in 1.2 | `estimator=...` |
| `use_label_encoder=False` | XGBoost ignores it | delete |
| `All intermediate steps of the chain should not be Pipelines` | imblearn refuses nested Pipelines | flatten the steps |
| `Duplicate column names are not supported` | two features share a name | add a prefix |
| `Invalid value ... for dtype 'float32'` | fairlearn + pandas 3 + XGBoost float32 probabilities | cast to float64 |
| `ConvergenceWarning` (LR saga) | 200 iterations not enough | `lbfgs`, `max_iter=1000` |
| in Keras | `tanh` + `categorical_crossentropy` | `sigmoid` + `binary_crossentropy` |

Background wiki pages: [[crisp-dm]], [[auprc]], [[imbalanced-data-resampling]], [[sklearn-column-transformer-pipeline]], [[cumulative-quiz]].

[[4-WK4-danh-gia-trien-khai/index|← WK4]] · [[overview|Home]] · [[6-lam-lai-tu-dau/index|Start from scratch →]]
