---
type: guide
title: "Start from scratch — A 4-week skeleton for a new dataset"
tags: [guide]
created: 2026-12-10
updated: 2026-12-10
status: complete
source_file: "artifact/content/11-guide.txt"
---

Steps for redoing WK1–WK4 on another dataset: each week lists the tasks, skeleton code to fill in, the deliverable to have at the end, and the mistakes seen in the original lectures. Headings follow the lecture notebooks' order, so the matching L or A tab can sit alongside.

## Overview

How to use this tab: work through one week at a time in its own notebook (`wk1.ipynb` … `wk4.ipynb`), each self-contained like her lectures, so each `.ipynb` can be submitted alone. Each section has a task list, skeleton code and a **Deliverable** box. Move on only once the previous week's deliverable exists. When stuck, open the same week's L tab (lecture, UCI Adult) or A tab (practice, Bank Marketing): the headings are identical, and the "Line-by-line code walkthrough" at the end of each tab explains every matching line.

**→** Chọn dataset · Pick a dataset → WK1 Hiểu dữ liệu · Understand → WK2 Chuẩn bị + baseline · Prepare + baseline → WK3 So sánh model + mất cân bằng · Compare + imbalance → WK4 Chọn, giải thích, công bằng, triển khai · Select, explain, fairness, deploy

| | |
|---|---|
| **4** | notebooks, one per week |
| **1** | Load All Functions block written in WK2, copied into WK3–WK4 |
| **1** | test set, scored only at the end |
| **AUPRC** | main metric for imbalanced data |

### Choosing a dataset

Pick a binary classification problem on tabular data, so every technique of the 4 weeks applies. Criteria:

- 5,000 to 100,000 rows: enough for cross-validation, small enough to run quickly on a laptop.
- Both numeric and text columns (to practise scaling, one-hot and hand-made flags).
- The positive class at 5–30%: imbalanced enough to practise AUPRC, class weights and SMOTE.
- At least one sensitive attribute (age, sex…) for the fairness part.
- Read the variable descriptions and ask "which column is only known AFTER the outcome?" — that is a leakage column, like Bank Marketing's `duration`.
| UCI suggestions | Label | Notes |
|---|---|---|
| Default of Credit Card Clients | default next month | 30,000 rows, ~22% positive, has sex/age/education |
| Online Shoppers Purchasing Intention | made a purchase | 12,330 rows, ~15% positive, many numeric columns |
| A churn / health / credit dataset you care about | your choice | data tied to real work is learned faster |

> [!note]
> Every notebook has her Setup frame: Install Libraries → Load Libraries → Build Constants → Load All Functions. Code reused across weeks (loading, features) is copied into each week's Load All Functions, not split into a `.py` file.

> [!note]
> Check the dataset's `id` on its UCI page (the "Import in Python" button) before calling `fetch_ucirepo(id=...)`.

### Folder layout

**A suggested project folder**
```text
my-project/
├── data/              # raw files, never edited (kept read-only)
├── wk1.ipynb          # Data Understanding
├── wk2.ipynb          # Data Preparation, Feature Engineering, baselines
├── wk3.ipynb          # 9 models, XGBoost, imbalance, Hyperopt, MLP
├── wk4.ipynb          # model selection, unsupervised, SHAP, fairness, deployment
├── Practices.ipynb    # optional: the 4 weeks joined into one notebook, for review
├── models/            # saved .joblib pipeline + model_meta.json (written by wk4)
└── app.py             # Streamlit app (optional extra, not submitted)
```

## Setup

Every notebook starts the same: install, import, constants, functions. Keeping every constant in one place means switching datasets touches one cell.

**The constants cell — the only one to edit when switching datasets**
```python
DATASET_ID   = 350            # UCI id of YOUR dataset
TARGET_COL   = "Y"            # label column name
POSITIVE     = 1              # value that means the positive class
LEAKAGE_COLS = []             # columns only known after the outcome
SENSITIVE    = ["X2", "X5"]   # e.g. sex, age — for the fairness part
TEST_PORTION = 0.2
RANDOM_STATE = 42
NR_FOLDS     = 10           # as in the lecture (WK2–WK3); WK4's grid uses 5
```

- Print library versions (`sklearn.__version__`, `xgb.__version__`) at the top: results can differ between versions.
- Every model, splitter and sampler gets `random_state=RANDOM_STATE`.

## WK1 — Data Understanding

Goal: understand the data well enough to write down every issue and its treatment, WITHOUT changing anything yet. Compare: tabs L1 and A1.

### 1. Collect Initial Data

- Load with `fetch_ucirepo` or `pd.read_csv`; keep X, y and the variable table.
- Print X and y `shape`; the row counts must match.

**Loading**
```python
from ucimlrepo import fetch_ucirepo

def load_data_from_uci(uci_id=DATASET_ID):
    data = fetch_ucirepo(id=uci_id)
    return data.data.features.copy(), data.data.targets.copy(), data.variables

X, y, meta = load_data_from_uci()
print(X.shape, y.shape)
Xy = pd.concat([X, y], axis=1)
```

### 2. Describe Data

- A summary table: dtype, missing count, missing %, distinct values per column.
- Read `meta` (variable descriptions): what each column means, its unit, any special codes (like `pdays = -1`).
- Check names match values (the `day_of_week` that was really day 1–31).
- Label shares: `y.value_counts(normalize=True)`. Note the accuracy of an "always the majority class" model.

**Column summary**
```python
def understand_data(df):
    return pd.DataFrame({"dtype": df.dtypes.astype(str),
                         "missing": df.isna().sum(),
                         "missing_%": (df.isna().mean() * 100).round(2),
                         "n_unique": df.nunique()})
understand_data(X)
```

### 3. Explore Data

- Numeric columns: `describe()`, histograms; look for long tails, negatives, spikes at 0.
- Text columns: share per level (`value_counts(dropna=False)`), tiny levels.
- The positive rate per level of each text column (A1's `target_rate`) — the week's key question.
- Correlation: point-biserial (numeric vs label), Cramér's V (text vs label), a Pearson heatmap between numeric columns.
- One advanced view: a network between two text columns, or violins/boxes by label.

**Positive rate per level**
```python
def target_rate(df, col):
    t = (df.assign(_pos=(df[TARGET_COL] == POSITIVE).astype(int))
           .groupby(col, dropna=False)["_pos"].agg(n="size", rate="mean")
           .sort_values("rate", ascending=False))
    t["rate"] = (t["rate"] * 100).round(1)
    return t
```

> [!warning]
> L1's bug: the 0/1 label was built BEFORE cleaning (">50K." and ">50K" were different values), skewing every correlation. Always `value_counts()` the label right after building it.

### 4. Verify Data Quality

- Missing values: is missingness informative? (the positive rate among missing rows vs overall).
- Duplicates, special codes, value ranges (a rule → True/False dict as in A1).
- Outliers: valid values get transformed (log); delete only certain entry errors.
- Leakage columns and imbalance.

> [!tip]
> WK1 deliverable: a "data quality report" — each row is (issue, column, row count, decision). This table is WK2's input.

## WK2 — Data Preparation, Features and Baselines

Goal: turn WK1's decisions into a Pipeline fitted on train and applied to test, then build two baselines. Compare: tabs L2 and A2.

### 1. Integrate and Select Data

- Drop leakage columns and uninformative identifiers.
- Create a unique, stable ID (`np.arange`), checking `nunique() == len()`.
- Decide the scope (L2 kept only US-born people) BEFORE splitting.

### 2. Create a Test Set

**A stratified split with an ID-overlap check**
```python
from sklearn.model_selection import train_test_split
Train_Xy, Test_Xy = train_test_split(Xy, test_size=TEST_PORTION,
                                     stratify=Xy[TARGET_COL], random_state=RANDOM_STATE)
print(Train_Xy[TARGET_COL].value_counts(normalize=True).round(4))
print(Test_Xy[TARGET_COL].value_counts(normalize=True).round(4))
print("ids in both:", len(set(Train_Xy["row_id"]) & set(Test_Xy["row_id"])))   # must be 0
```

> [!warning]
> From here every analysis and every `fit` uses `Train_Xy` only. The test set stays "locked" until the final results table.

### 3. Format and Clean Each Column

- For each column: one analysis cell (positive rate per level or distribution) and one line recording the decision: keep / drop / flag / one-hot / log.
- Merge small levels with a dendrogram on the positive rate (as occupations in L2/A2).
- Columns with negatives and long tails: signed log `sign(x)·log1p(|x|)`.

### 4. Construct Data (new features)

**A custom transformer — fill in your dataset's flags**
```python
from sklearn.base import BaseEstimator, TransformerMixin

class CustomFeatureCreator(BaseEstimator, TransformerMixin):
    def fit(self, X, y=None):
        return self                                   # fixed rules: nothing to learn

    def transform(self, X):
        X = X.copy()                                  # never edit the caller's table
        X["flag_a"] = (X["col_a"] == "some_level").astype(int)
        X["group_b"] = X["col_b"].isin(["lvl1", "lvl2"]).astype(int)
        X["signed_log_c"] = np.sign(X["col_c"]) * np.log1p(X["col_c"].abs())
        for col in ["col_d", "col_e"]:                # to be one-hot encoded
            X[col] = X[col].astype(object).where(X[col].notna(), "missing")
        return X
```

### 5. Feature Pipeline — the block reused in WK3–WK4

**ColumnTransformer + Pipeline — at the end of the week, copy it with `CustomFeatureCreator` and `load_split` into WK3's and WK4's Load All Functions**
```python
from sklearn.compose import ColumnTransformer
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler, OneHotEncoder

CONTINUOUS = ["age", "signed_log_c"]
BINARY     = ["flag_a", "group_b"]
ONEHOT     = ["col_d", "col_e"]

def feature_steps():
    ct = ColumnTransformer([
        ("num", StandardScaler(), CONTINUOUS),
        ("binary", "passthrough", BINARY),
        ("onehot", OneHotEncoder(handle_unknown="ignore", sparse_output=False), ONEHOT),
    ], remainder="drop")
    return [("feature_creation", CustomFeatureCreator()), ("feature_transform", ct)]

def build_feature_pipeline():
    return Pipeline(feature_steps())
```

> [!note]
> `feature_steps()` returns a list so WK3 can append a sampler in an `imblearn.pipeline.Pipeline` (imblearn rejects nested Pipelines).

### 6. Baselines and Assessment

- Three models: `DummyClassifier` (the floor), Logistic Regression, Random Forest — each a `Pipeline(prep + model)`.
- Report: classification report, confusion matrix, AUPRC.
- A threshold table on out-of-fold training predictions (`cross_val_predict`): precision, recall, F1 at thresholds 0.5 → 0.1; choose the threshold there, check it once on test.
- Cross-validation `cross_validate` with `["accuracy", "f1", "average_precision"]`.
- The Random Forest's feature importance.

> [!tip]
> WK2 deliverable: four working functions `load_split`, `CustomFeatureCreator`, `build_feature_pipeline`, `feature_steps` + a CV table of the 3 models. Check: Dummy's AUPRC equals the positive rate, and real models must clearly beat it.

## WK3 — Model Comparison, XGBoost and Imbalanced Data

Goal: find the best model with LEAK-FREE cross-validation, then score once on test. Compare: tab L3 (has the leak) and A3 (fixed).

### 1. Compare 9 Models

**WK3's Load All Functions = WK2's 4 feature functions (copied as is) + two new helpers used all week**
```python
# ... load_split, CustomFeatureCreator, build_feature_pipeline, feature_steps: copied from WK2 ...

from imblearn.pipeline import Pipeline as ImbPipeline
from sklearn.model_selection import StratifiedKFold, cross_val_score
skf = StratifiedKFold(n_splits=NR_FOLDS, shuffle=True, random_state=RANDOM_STATE)

def pipe_with(model, sampler=None):
    if sampler is None:
        return Pipeline([("prep", build_feature_pipeline()), ("model", model)])
    return ImbPipeline(feature_steps() + [("sampler", sampler), ("model", model)])

def cv_auprc(pipe):
    return cross_val_score(pipe, Train_X, Train_y, cv=skf, scoring="average_precision").mean()
```

- 9 models: Naive Bayes, Logistic Regression, Decision Tree, Random Forest, Gradient Boosting, XGBoost, Extra Trees, AdaBoost, Bagging; use `class_weight="balanced"` / `scale_pos_weight` where available.
- A table: CV AUPRC, its std, run time.

### 2. XGBoost: Watching Every Round and the Final Model

- Per fold: fit `prep` on the fold's training part, `xgb.train` for the lecture's 100 rounds, keeping the validation AUPRC after every round with `evals_result`.
- Record each fold's best round: if most fall in the first few dozen rounds, 100 rounds is too many (overfitting); if they sit near 100, add rounds. The final model trains 100 rounds on all of train.
- Plot one fold's train/validation AUPRC to see where overfitting starts.

### 3. Handling Imbalance — the Right Way

**The sampler sits INSIDE the pipeline; the leaky version is only for comparison**
```python
from imblearn.over_sampling import SMOTE, ADASYN
from imblearn.under_sampling import RandomUnderSampler

samplers = {"SMOTE": SMOTE(random_state=RANDOM_STATE),
            "ADASYN": ADASYN(random_state=RANDOM_STATE),
            "Undersample": RandomUnderSampler(random_state=RANDOM_STATE)}
rows = [{"strategy": "ORIGINAL", "correct_cv": cv_auprc(pipe_with(XGBClassifier()))}]
for name, s in samplers.items():
    rows.append({"strategy": name, "correct_cv": cv_auprc(pipe_with(XGBClassifier(), s))})
pd.DataFrame(rows)
```

> [!warning]
> The biggest L3–L4 bug: `fit_resample` on ALL of train before CV. Validation folds contain synthetic rows and are 50% positive, so 0.96–0.98 AUPRC is fake. On Bank Marketing the same SMOTE gives 0.978 (leaky) versus 0.386 (correct), CTGAN 0.93 versus 0.306.

### 4. Tuning with Hyperopt

**The objective returns −AUPRC from proper CV**
```python
from hyperopt import fmin, tpe, hp, Trials, STATUS_OK

def objective(p):
    model = XGBClassifier(n_estimators=int(p["n_estimators"]), max_depth=int(p["max_depth"]),
                          learning_rate=p["learning_rate"], subsample=p["subsample"],
                          colsample_bytree=p["colsample_bytree"], random_state=RANDOM_STATE)
    return {"loss": -cv_auprc(pipe_with(model)), "status": STATUS_OK}

space = {"n_estimators": hp.quniform("n_estimators", 50, 300, 10),       # the lecture's space
         "max_depth": hp.quniform("max_depth", 3, 15, 1),
         "learning_rate": hp.uniform("learning_rate", 0.01, 0.3),
         "subsample": hp.uniform("subsample", 0.7, 1.0),
         "colsample_bytree": hp.uniform("colsample_bytree", 0.7, 1.0)}
trials = Trials()
best = fmin(objective, space, algo=tpe.suggest, max_evals=50, trials=trials,
            rstate=np.random.default_rng(RANDOM_STATE))
```

### 5. Deep Learning (MLP)

- The lecture's architecture: Input → Dense 64 ReLU → Dropout 0.5 → Dense 32 ReLU → Dropout 0.5 → Dense 1 sigmoid; `binary_crossentropy` loss; 20 epochs, batch 32. The 5-fold resampling comparison uses Dropout 0.3, 10 epochs, batch 64, as in the lecture.
- Validation comes from train (`validation_split=0.15`), NOT the test set; watch `val_auprc` every epoch; `class_weight` instead of resampling.

> [!warning]
> L3 used `tanh` outputs with `categorical_crossentropy` → NaN loss, predicting only the majority class. A binary output is always one sigmoid neuron.

### 6. The Test Results Table

> [!tip]
> WK3 deliverable: a TEST-set AUPRC table for about 8 final models (each trained on all of train, scored on test exactly once), plus one conclusion: which model, which imbalance strategy, by how much.

## WK4 — Selection, Unsupervised, Explainability, Fairness, Deployment

Goal: choose and save ONE final pipeline, understand what drives it, check it for bias, and serve it in an app. Compare: tabs L4 and A4.

### 1. The Model × Strategy Grid

- The lecture's 9 models × 6 strategies (ORIGINAL, SMOTE, ADASYN, UNDERSAMPLE, PCA FEATURES, CTGAN), each cell an imblearn Pipeline scored by proper 5-fold CV; as in the lecture, every model with a class-weight parameter has it on (`class_weight="balanced"`, `scale_pos_weight`). CTGAN is the pipeline's first step because it works on raw columns.
- `grid.pivot(index="model", columns="strategy", values="cv_auprc")` for a quick read.
- The deployed model = the top combination by CV. Score the top 3 on test only as a check, never re-select on test.

> [!warning]
> L4's bug: `max(results, key=lambda x: x[1])` on a dict takes the NAME's second character, not the score. Use `max(results, key=results.get)` or `df["score"].idxmax()`.

### 2. Unsupervised Learning

- PCA: components for 95% variance, the loadings table; try models on PCA (with PCA INSIDE the pipeline).
- t-SNE on ~3,000 rows, coloured by label: do the classes separate or overlap?
- K-Means: choose k by elbow + silhouette, profile each cluster on raw data (size, positive rate, a few means).
- DBSCAN: choose `eps` from a k-distance plot, a table of clusters and noise % by eps.
- Anomaly detection: train Isolation Forest / LOF / Autoencoder on the negative class, score AUPRC on CONTINUOUS scores of the test set, compared with the supervised model.

### 3. Explaining the Model with SHAP

**Split the pipeline so SHAP gets the model and transformed data**
```python
import shap
transformer = Pipeline(final_pipe.steps[:-1])
model = final_pipe.steps[-1][1]
names = transformer[-1].get_feature_names_out()
sample = pd.DataFrame(transformer.transform(Test_X), columns=names).sample(1000, random_state=RANDOM_STATE)
sv = shap.TreeExplainer(model)(sample)
shap.plots.beeswarm(sv, max_display=12)          # global
shap.plots.waterfall(sv[0], max_display=10)      # local: one client
```

- Global: top features by mean |SHAP| and their direction (correlation between value and SHAP).
- Local: waterfalls for the highest- and lowest-probability rows; write one plain-language sentence for each.

### 4. Fairness with FairLearn

- Build groups from the sensitive attribute (e.g. `pd.cut` age into 3 groups).
- `MetricFrame` on the TEST SET: accuracy, precision, TPR, FPR, selection rate per group; `difference()` for the largest gap.
- Mitigate: `ThresholdOptimizer` (post-training, fit on out-of-fold training probabilities) and `ExponentiatedGradient` (in-training); compare TPR gap, recall and precision before and after. Name the constraint correctly: `true_positive_rate_parity` is equal opportunity, `EqualizedOdds` means equal TPR and FPR.

> [!warning]
> L4 measured fairness on the training data and selected columns by name from a NumPy array (an error). Measure on test, and keep a DataFrame when names are needed.

### 5. Deployment Pipeline and App

**Save the WHOLE pipeline, reload it and try a new row**
```python
import joblib, json
from pathlib import Path
MODEL_DIR = Path("models"); MODEL_DIR.mkdir(exist_ok=True)
joblib.dump(final_pipe, MODEL_DIR / "pipeline.joblib")
(MODEL_DIR / "model_meta.json").write_text(json.dumps(
    {"test_auprc": round(final_test_auprc, 4), "threshold": threshold,   # chosen out-of-fold
     "raw_columns": list(Train_X.columns)}, indent=2))

loaded = joblib.load(MODEL_DIR / "pipeline.joblib")
new_row = pd.DataFrame([{col: Train_X[col].iloc[0] for col in Train_X.columns}])
print(loaded.predict_proba(new_row)[0, 1])
```

**A minimal `app.py` skeleton (run: `streamlit run app.py`)**
```python
import __main__, joblib, json
import numpy as np
import pandas as pd
import streamlit as st
from sklearn.base import BaseEstimator, TransformerMixin

class CustomFeatureCreator(BaseEstimator, TransformerMixin):
    ...                                   # paste the exact class from wk4's Load All Functions

__main__.CustomFeatureCreator = CustomFeatureCreator   # joblib saved it as __main__.<name>

pipe = joblib.load("models/pipeline.joblib")
meta = json.load(open("models/model_meta.json"))
st.title("Positive-class probability")
row = {}
for col in meta["raw_columns"]:
    row[col] = st.text_input(col)        # replace with number_input / selectbox per column
if st.button("Predict"):
    X = pd.DataFrame([row])
    st.metric("probability", f"{pipe.predict_proba(X)[0, 1]:.3f}")
```

> [!tip]
> WK4 deliverable: `models/pipeline.joblib` + `model_meta.json` + a working `app.py`, with a short paragraph: which model, its test AUPRC, the top 3 features, and the fairness gap before/after mitigation.

## Joining the 4 weeks into one notebook (for review)

Once the 4 notebooks are done, join them into one continuous file like `lectures/Lectures.ipynb` and `practice/Practices.ipynb`. The joined file is for review; submissions stay as 4 separate files.

1. Start with one markdown cell: a 4-week table (content, key result).
2. One H1 per week (`# WK2 — …`), original headings one level down, and a few lines on how it builds on the previous week.
3. WK2–WK4 Setup keeps only what is new: new imports, new constants, new or changed functions.
4. Restart & Run All once, top to bottom: running without errors means the weeks connect correctly.

> [!note]
> The script `practice/src/combine.py` automates these steps (`python practice/src/combine.py practices --run`); change the file list at its top to reuse it for a new dataset.

## Final checklist

- The test set is used only in the final results tables of WK3 and WK4.
- Every resampler, PCA and scaler sits inside a pipeline (refitted per fold).
- Every leakage column is dropped; no CV score is suspiciously high (> 0.9 while test is ~0.4 signals leakage).
- There is a baseline: Dummy / the positive rate for AUPRC.
- `random_state` everywhere; "Restart & Run All" reproduces the numbers.
- Every plot has a title, axis labels and a one-sentence observation below it.
- No warning is ignored unread (FutureWarnings usually announce removed parameters).

## Self-assessment

**Q:** If CV AUPRC is 0.95 but test is only 0.42, what is the first suspect?

> [!example]- Answer
> Leakage in CV: a resampler, scaler or PCA was `fit` on all of train before splitting folds, or a leakage column remains. Check by putting every step into an ImbPipeline and rerunning CV.

**Q:** Why save the whole Pipeline instead of just the model?

> [!example]- Answer
> The model only understands the 37 transformed columns; the app receives 15 raw ones. The Pipeline carries every flag, scaling and one-hot step learned on train, so new data is processed exactly as in training.

**Q:** When is accuracy a bad metric?

> [!example]- Answer
> When classes are imbalanced: always predicting the majority scores its share (88% on Bank Marketing) without finding a single positive. AUPRC's random baseline equals the positive rate, so it reflects the ability to find positives.

**Q:** How does ThresholdOptimizer reduce the TPR gap, and at what cost?

> [!example]- Answer
> It keeps the model and picks a per-group probability threshold so TPRs roughly match. The cost is usually lower precision (more people flagged) and needing each person's group at prediction time.

[[5-tong-hop/index|← Synthesis]] · [[overview|Home]]
