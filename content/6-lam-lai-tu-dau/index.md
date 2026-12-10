---
type: guide
title: "Làm lại từ đầu — Sườn bài 4 tuần cho một dataset mới"
tags: [guide]
created: 2026-12-10
updated: 2026-12-10
status: complete
source_file: "artifact/content/11-guide.txt"
---

Các bước để tự làm lại WK1–WK4 trên một bộ dữ liệu khác: mỗi tuần gồm việc cần làm, đoạn code khung để điền vào, sản phẩm phải có khi xong và các lỗi đã gặp ở bài giảng gốc. Heading đi đúng thứ tự notebook bài giảng, nên anh mở tab L hoặc A cùng tuần để đối chiếu.
<br><span class="en">Steps for redoing WK1–WK4 on another dataset: each week lists the tasks, skeleton code to fill in, the deliverable to have at the end, and the mistakes seen in the original lectures. Headings follow the lecture notebooks' order, so the matching L or A tab can sit alongside.</span>

## Tổng quan - <span class="en">Overview</span>

Cách dùng tab này: làm lần lượt từng tuần trong một notebook riêng (`wk1.ipynb` … `wk4.ipynb`), mỗi notebook tự chạy được như bài của Cô, nên nộp riêng từng file `.ipynb`. Mỗi mục có danh sách việc, đoạn code khung và ô **Sản phẩm**. Chỉ sang tuần sau khi đã có sản phẩm của tuần trước. Khi bí, mở tab L (bài giảng, UCI Adult) hoặc A (thực hành, Bank Marketing) cùng tuần: heading giống hệt, và phần "Giải thích code từng dòng" ở cuối mỗi tab giải thích mọi dòng code tương ứng.
<br><span class="en">How to use this tab: work through one week at a time in its own notebook (`wk1.ipynb` … `wk4.ipynb`), each self-contained like her lectures, so each `.ipynb` can be submitted alone. Each section has a task list, skeleton code and a **Deliverable** box. Move on only once the previous week's deliverable exists. When stuck, open the same week's L tab (lecture, UCI Adult) or A tab (practice, Bank Marketing): the headings are identical, and the "Line-by-line code walkthrough" at the end of each tab explains every matching line.</span>

**→** Chọn dataset · Pick a dataset → WK1 Hiểu dữ liệu · Understand → WK2 Chuẩn bị + baseline · Prepare + baseline → WK3 So sánh model + mất cân bằng · Compare + imbalance → WK4 Chọn, giải thích, công bằng, triển khai · Select, explain, fairness, deploy

| | |
|---|---|
| **4** | notebook, mỗi tuần một<br><span class="en">notebooks, one per week</span> |
| **1** | khối Load All Functions viết ở WK2, chép sang WK3–WK4<br><span class="en">Load All Functions block written in WK2, copied into WK3–WK4</span> |
| **1** | tập test, chỉ chấm ở cuối<br><span class="en">test set, scored only at the end</span> |
| **AUPRC** | chỉ số chính khi dữ liệu mất cân bằng<br><span class="en">main metric for imbalanced data</span> |

### Chọn dataset - <span class="en">Choosing a dataset</span>

Chọn một bài toán phân loại nhị phân dạng bảng, để mọi kỹ thuật của 4 tuần đều áp dụng được. Tiêu chí:
<br><span class="en">Pick a binary classification problem on tabular data, so every technique of the 4 weeks applies. Criteria:</span>

- Từ 5,000 tới 100,000 dòng: đủ để kiểm định chéo, đủ nhỏ để chạy nhanh trên laptop.
   <br><span class="en">5,000 to 100,000 rows: enough for cross-validation, small enough to run quickly on a laptop.</span>
- Có cả cột số và cột chữ (để luyện scale, one-hot và tự tạo cờ).
   <br><span class="en">Both numeric and text columns (to practise scaling, one-hot and hand-made flags).</span>
- Lớp dương chiếm 5–30%: đủ mất cân bằng để luyện AUPRC, trọng số lớp, SMOTE.
   <br><span class="en">The positive class at 5–30%: imbalanced enough to practise AUPRC, class weights and SMOTE.</span>
- Có ít nhất một thuộc tính nhạy cảm (tuổi, giới tính…) cho phần fairness.
   <br><span class="en">At least one sensitive attribute (age, sex…) for the fairness part.</span>
- Đọc mô tả biến và tự hỏi "cột nào chỉ biết SAU khi có kết quả?" — đó là cột rò rỉ, như `duration` của Bank Marketing.
   <br><span class="en">Read the variable descriptions and ask "which column is only known AFTER the outcome?" — that is a leakage column, like Bank Marketing's `duration`.</span>
| Gợi ý trên UCI<br><span class="en">UCI suggestions</span> | Nhãn<br><span class="en">Label</span> | Ghi chú<br><span class="en">Notes</span> |
|---|---|---|
| Default of Credit Card Clients | vỡ nợ tháng sau<br><span class="en">default next month</span> | 30,000 dòng, ~22% dương, có giới tính/tuổi/học vấn<br><span class="en">30,000 rows, ~22% positive, has sex/age/education</span> |
| Online Shoppers Purchasing Intention | có mua hàng<br><span class="en">made a purchase</span> | 12,330 dòng, ~15% dương, nhiều cột số<br><span class="en">12,330 rows, ~15% positive, many numeric columns</span> |
| Một dataset churn / y tế / tín dụng anh quan tâm<br><span class="en">A churn / health / credit dataset you care about</span> | tự chọn<br><span class="en">your choice</span> | dataset gắn với công việc thật thì học nhanh hơn<br><span class="en">data tied to real work is learned faster</span> |

> [!note]
> Mỗi notebook có cùng khung Setup như Cô: Install Libraries → Load Libraries → Build Constants → Load All Functions. Code dùng lại giữa các tuần (tải dữ liệu, tạo feature) được chép vào Load All Functions của từng tuần, không tách ra file `.py`.
> <br><span class="en">Every notebook has her Setup frame: Install Libraries → Load Libraries → Build Constants → Load All Functions. Code reused across weeks (loading, features) is copied into each week's Load All Functions, not split into a `.py` file.</span>

> [!note]
> Kiểm tra `id` trên trang UCI của dataset (nút "Import in Python") trước khi gọi `fetch_ucirepo(id=...)`.
> <br><span class="en">Check the dataset's `id` on its UCI page (the "Import in Python" button) before calling `fetch_ucirepo(id=...)`.</span>

### Cấu trúc thư mục - <span class="en">Folder layout</span>

**Thư mục dự án gợi ý** · <span class="en">A suggested project folder</span>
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

Ô đầu tiên của mọi notebook giống nhau: cài thư viện, nạp thư viện, hằng số, hàm. Đặt mọi hằng số ở một chỗ để đổi dataset chỉ phải sửa một ô.
<br><span class="en">Every notebook starts the same: install, import, constants, functions. Keeping every constant in one place means switching datasets touches one cell.</span>

**Ô hằng số — chỉ cần sửa ô này khi đổi dataset** · <span class="en">The constants cell — the only one to edit when switching datasets</span>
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

- Ghi phiên bản thư viện (`sklearn.__version__`, `xgb.__version__`) ở đầu notebook: kết quả có thể khác giữa các phiên bản.
   <br><span class="en">Print library versions (`sklearn.__version__`, `xgb.__version__`) at the top: results can differ between versions.</span>
- Mọi model, bộ chia và sampler đều nhận `random_state=RANDOM_STATE`.
   <br><span class="en">Every model, splitter and sampler gets `random_state=RANDOM_STATE`.</span>

## WK1 — Hiểu dữ liệu - <span class="en">WK1 — Data Understanding</span>

Mục tiêu: hiểu dữ liệu đủ để viết ra danh sách vấn đề và quyết định xử lý, CHƯA sửa gì. Đối chiếu: tab L1 và A1.
<br><span class="en">Goal: understand the data well enough to write down every issue and its treatment, WITHOUT changing anything yet. Compare: tabs L1 and A1.</span>

### 1. Thu thập dữ liệu ban đầu - <span class="en">1. Collect Initial Data</span>

- Tải bằng `fetch_ucirepo` hoặc `pd.read_csv`; giữ X, y và bảng mô tả biến.
   <br><span class="en">Load with `fetch_ucirepo` or `pd.read_csv`; keep X, y and the variable table.</span>
- In `shape` của X và y; số dòng phải khớp.
   <br><span class="en">Print X and y `shape`; the row counts must match.</span>

**Tải dữ liệu** · <span class="en">Loading</span>
```python
from ucimlrepo import fetch_ucirepo

def load_data_from_uci(uci_id=DATASET_ID):
    data = fetch_ucirepo(id=uci_id)
    return data.data.features.copy(), data.data.targets.copy(), data.variables

X, y, meta = load_data_from_uci()
print(X.shape, y.shape)
Xy = pd.concat([X, y], axis=1)
```

### 2. Mô tả dữ liệu - <span class="en">2. Describe Data</span>

- Bảng tóm tắt: kiểu, số thiếu, % thiếu, số giá trị khác nhau của mỗi cột.
   <br><span class="en">A summary table: dtype, missing count, missing %, distinct values per column.</span>
- Đọc `meta` (mô tả biến): mỗi cột nghĩa là gì, đơn vị gì, mã đặc biệt nào (như `pdays = -1`).
   <br><span class="en">Read `meta` (variable descriptions): what each column means, its unit, any special codes (like `pdays = -1`).</span>
- Kiểm tra tên cột có đúng với giá trị không (bài học `day_of_week` thực ra là ngày 1–31).
   <br><span class="en">Check names match values (the `day_of_week` that was really day 1–31).</span>
- Tỉ lệ nhãn: `y.value_counts(normalize=True)`. Ghi lại accuracy của model "luôn đoán lớp đa số".
   <br><span class="en">Label shares: `y.value_counts(normalize=True)`. Note the accuracy of an "always the majority class" model.</span>

**Bảng tóm tắt cột** · <span class="en">Column summary</span>
```python
def understand_data(df):
    return pd.DataFrame({"dtype": df.dtypes.astype(str),
                         "missing": df.isna().sum(),
                         "missing_%": (df.isna().mean() * 100).round(2),
                         "n_unique": df.nunique()})
understand_data(X)
```

### 3. Khám phá dữ liệu - <span class="en">3. Explore Data</span>

- Cột số: `describe()`, histogram, tìm đuôi dài, giá trị âm, đỉnh nhọn ở 0.
   <br><span class="en">Numeric columns: `describe()`, histograms; look for long tails, negatives, spikes at 0.</span>
- Cột chữ: % mỗi nhóm (`value_counts(dropna=False)`), nhóm quá nhỏ.
   <br><span class="en">Text columns: share per level (`value_counts(dropna=False)`), tiny levels.</span>
- Tỉ lệ dương theo từng nhóm của mỗi cột chữ (hàm `target_rate` của A1) — câu hỏi quan trọng nhất của tuần.
   <br><span class="en">The positive rate per level of each text column (A1's `target_rate`) — the week's key question.</span>
- Tương quan: point-biserial (cột số với nhãn), Cramér's V (cột chữ với nhãn), heatmap Pearson giữa các cột số.
   <br><span class="en">Correlation: point-biserial (numeric vs label), Cramér's V (text vs label), a Pearson heatmap between numeric columns.</span>
- Một phân tích nâng cao: đồ thị mạng giữa hai cột chữ, hoặc violin/box theo nhãn.
   <br><span class="en">One advanced view: a network between two text columns, or violins/boxes by label.</span>

**Tỉ lệ dương theo nhóm** · <span class="en">Positive rate per level</span>
```python
def target_rate(df, col):
    t = (df.assign(_pos=(df[TARGET_COL] == POSITIVE).astype(int))
           .groupby(col, dropna=False)["_pos"].agg(n="size", rate="mean")
           .sort_values("rate", ascending=False))
    t["rate"] = (t["rate"] * 100).round(1)
    return t
```

> [!warning]
> Lỗi của L1: tạo nhãn 0/1 TRƯỚC khi làm sạch nhãn (">50K." và ">50K" là hai giá trị) nên mọi tương quan bị lệch. Luôn `value_counts()` nhãn ngay sau khi tạo.
> <br><span class="en">L1's bug: the 0/1 label was built BEFORE cleaning (">50K." and ">50K" were different values), skewing every correlation. Always `value_counts()` the label right after building it.</span>

### 4. Kiểm tra chất lượng dữ liệu - <span class="en">4. Verify Data Quality</span>

- Giá trị thiếu: thiếu có mang thông tin không? (tỉ lệ dương trong dòng bị thiếu so với mức chung).
   <br><span class="en">Missing values: is missingness informative? (the positive rate among missing rows vs overall).</span>
- Dòng trùng lặp, mã đặc biệt, miền giá trị (dùng một dict luật → True/False như A1).
   <br><span class="en">Duplicates, special codes, value ranges (a rule → True/False dict as in A1).</span>
- Ngoại lai: giá trị hợp lệ thì biến đổi (log), chỉ xóa khi chắc chắn là lỗi nhập.
   <br><span class="en">Outliers: valid values get transformed (log); delete only certain entry errors.</span>
- Cột rò rỉ và mất cân bằng.
   <br><span class="en">Leakage columns and imbalance.</span>

> [!tip]
> Sản phẩm WK1: một bảng "báo cáo chất lượng" — mỗi dòng là (vấn đề, cột, số dòng, quyết định xử lý). Bảng này là đầu vào của WK2.
> <br><span class="en">WK1 deliverable: a "data quality report" — each row is (issue, column, row count, decision). This table is WK2's input.</span>

## WK2 — Chuẩn bị dữ liệu, feature và model nền - <span class="en">WK2 — Data Preparation, Features and Baselines</span>

Mục tiêu: biến các quyết định của WK1 thành một Pipeline học trên train và áp lên test, rồi có hai model nền để so sánh. Đối chiếu: tab L2 và A2.
<br><span class="en">Goal: turn WK1's decisions into a Pipeline fitted on train and applied to test, then build two baselines. Compare: tabs L2 and A2.</span>

### 1. Tích hợp và chọn dữ liệu - <span class="en">1. Integrate and Select Data</span>

- Bỏ cột rò rỉ và cột định danh không mang thông tin.
   <br><span class="en">Drop leakage columns and uninformative identifiers.</span>
- Tạo ID duy nhất, ổn định (`np.arange`), kiểm tra `nunique() == len()`.
   <br><span class="en">Create a unique, stable ID (`np.arange`), checking `nunique() == len()`.</span>
- Quyết định phạm vi (L2 chỉ giữ người sinh ở Mỹ) TRƯỚC khi chia.
   <br><span class="en">Decide the scope (L2 kept only US-born people) BEFORE splitting.</span>

### 2. Tạo tập test - <span class="en">2. Create a Test Set</span>

**Chia phân tầng, kiểm tra không trùng ID** · <span class="en">A stratified split with an ID-overlap check</span>
```python
from sklearn.model_selection import train_test_split
Train_Xy, Test_Xy = train_test_split(Xy, test_size=TEST_PORTION,
                                     stratify=Xy[TARGET_COL], random_state=RANDOM_STATE)
print(Train_Xy[TARGET_COL].value_counts(normalize=True).round(4))
print(Test_Xy[TARGET_COL].value_counts(normalize=True).round(4))
print("ids in both:", len(set(Train_Xy["row_id"]) & set(Test_Xy["row_id"])))   # must be 0
```

> [!warning]
> Từ đây mọi phân tích, mọi `fit` chỉ dùng `Train_Xy`. Tập test bị "khóa" cho tới bảng kết quả cuối.
> <br><span class="en">From here every analysis and every `fit` uses `Train_Xy` only. The test set stays "locked" until the final results table.</span>

### 3. Định dạng và làm sạch từng cột - <span class="en">3. Format and Clean Each Column</span>

- Với mỗi cột: một ô phân tích (tỉ lệ dương theo nhóm hoặc phân bố) và một dòng ghi quyết định: giữ / bỏ / tạo cờ / one-hot / log.
   <br><span class="en">For each column: one analysis cell (positive rate per level or distribution) and one line recording the decision: keep / drop / flag / one-hot / log.</span>
- Gộp nhóm nhỏ bằng dendrogram theo tỉ lệ dương (như nghề ở L2/A2).
   <br><span class="en">Merge small levels with a dendrogram on the positive rate (as occupations in L2/A2).</span>
- Cột có giá trị âm và đuôi dài: signed log `sign(x)·log1p(|x|)`.
   <br><span class="en">Columns with negatives and long tails: signed log `sign(x)·log1p(|x|)`.</span>

### 4. Tạo dữ liệu (feature mới) - <span class="en">4. Construct Data (new features)</span>

**Transformer tự viết — điền các cờ của dataset anh** · <span class="en">A custom transformer — fill in your dataset's flags</span>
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

### 5. Feature pipeline — khối dùng lại cho WK3–WK4 - <span class="en">5. Feature Pipeline — the block reused in WK3–WK4</span>

**ColumnTransformer + Pipeline — cuối tuần chép cùng `CustomFeatureCreator` và `load_split` sang Load All Functions của WK3, WK4** · <span class="en">ColumnTransformer + Pipeline — at the end of the week, copy it with `CustomFeatureCreator` and `load_split` into WK3's and WK4's Load All Functions</span>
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
> `feature_steps()` trả về list để WK3 nối thêm sampler vào `imblearn.pipeline.Pipeline` (imblearn không nhận Pipeline lồng).
> <br><span class="en">`feature_steps()` returns a list so WK3 can append a sampler in an `imblearn.pipeline.Pipeline` (imblearn rejects nested Pipelines).</span>

### 6. Model nền và đánh giá - <span class="en">6. Baselines and Assessment</span>

- Ba model: `DummyClassifier` (mốc tối thiểu), Logistic Regression, Random Forest — mỗi cái là `Pipeline(prep + model)`.
   <br><span class="en">Three models: `DummyClassifier` (the floor), Logistic Regression, Random Forest — each a `Pipeline(prep + model)`.</span>
- Báo cáo: classification report, ma trận nhầm lẫn, AUPRC.
   <br><span class="en">Report: classification report, confusion matrix, AUPRC.</span>
- Bảng ngưỡng trên dự đoán out-of-fold của train (`cross_val_predict`): precision, recall, F1 ở các ngưỡng 0.5 → 0.1; chọn ngưỡng ở đó, kiểm tra một lần trên test.
   <br><span class="en">A threshold table on out-of-fold training predictions (`cross_val_predict`): precision, recall, F1 at thresholds 0.5 → 0.1; choose the threshold there, check it once on test.</span>
- Kiểm định chéo `cross_validate` với `["accuracy", "f1", "average_precision"]`.
   <br><span class="en">Cross-validation `cross_validate` with `["accuracy", "f1", "average_precision"]`.</span>
- Độ quan trọng feature của Random Forest.
   <br><span class="en">The Random Forest's feature importance.</span>

> [!tip]
> Sản phẩm WK2: bốn hàm `load_split`, `CustomFeatureCreator`, `build_feature_pipeline`, `feature_steps` chạy đúng + bảng CV của 3 model. Kiểm tra: AUPRC của Dummy đúng bằng tỉ lệ dương, và model thật phải vượt xa con số đó.
> <br><span class="en">WK2 deliverable: four working functions `load_split`, `CustomFeatureCreator`, `build_feature_pipeline`, `feature_steps` + a CV table of the 3 models. Check: Dummy's AUPRC equals the positive rate, and real models must clearly beat it.</span>

## WK3 — So sánh model, XGBoost và dữ liệu mất cân bằng - <span class="en">WK3 — Model Comparison, XGBoost and Imbalanced Data</span>

Mục tiêu: tìm model tốt nhất bằng kiểm định chéo KHÔNG rò rỉ, rồi chấm một lần trên test. Đối chiếu: tab L3 (có lỗi rò rỉ) và A3 (đã sửa).
<br><span class="en">Goal: find the best model with LEAK-FREE cross-validation, then score once on test. Compare: tab L3 (has the leak) and A3 (fixed).</span>

### 1. So sánh 9 model - <span class="en">1. Compare 9 Models</span>

**Load All Functions của WK3 = 4 hàm feature của WK2 (chép nguyên) + hai hàm mới dùng cả tuần** · <span class="en">WK3's Load All Functions = WK2's 4 feature functions (copied as is) + two new helpers used all week</span>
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

- 9 model: Naive Bayes, Logistic Regression, Decision Tree, Random Forest, Gradient Boosting, XGBoost, Extra Trees, AdaBoost, Bagging; dùng `class_weight="balanced"` / `scale_pos_weight` khi có.
   <br><span class="en">9 models: Naive Bayes, Logistic Regression, Decision Tree, Random Forest, Gradient Boosting, XGBoost, Extra Trees, AdaBoost, Bagging; use `class_weight="balanced"` / `scale_pos_weight` where available.</span>
- Bảng: CV AUPRC, độ lệch chuẩn, thời gian chạy.
   <br><span class="en">A table: CV AUPRC, its std, run time.</span>

### 2. XGBoost: theo dõi từng vòng và model cuối - <span class="en">2. XGBoost: Watching Every Round and the Final Model</span>

- Mỗi fold: học `prep` trên phần train của fold, `xgb.train` 100 vòng như bài giảng, lưu AUPRC validation sau từng vòng bằng `evals_result`.
   <br><span class="en">Per fold: fit `prep` on the fold's training part, `xgb.train` for the lecture's 100 rounds, keeping the validation AUPRC after every round with `evals_result`.</span>
- Ghi vòng tốt nhất của từng fold: nếu phần lớn rơi vào vài chục vòng đầu thì 100 vòng là thừa (overfitting), nếu sát 100 thì nên thêm vòng. Model cuối train 100 vòng trên toàn bộ train.
   <br><span class="en">Record each fold's best round: if most fall in the first few dozen rounds, 100 rounds is too many (overfitting); if they sit near 100, add rounds. The final model trains 100 rounds on all of train.</span>
- Vẽ đường AUPRC train/validation của một fold để thấy điểm overfitting.
   <br><span class="en">Plot one fold's train/validation AUPRC to see where overfitting starts.</span>

### 3. Xử lý mất cân bằng — đúng cách - <span class="en">3. Handling Imbalance — the Right Way</span>

**Sampler nằm TRONG pipeline; bản rò rỉ chỉ để so sánh** · <span class="en">The sampler sits INSIDE the pipeline; the leaky version is only for comparison</span>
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
> Lỗi lớn nhất của L3–L4: `fit_resample` trên TOÀN BỘ train rồi mới CV. Fold validation chứa mẫu giả và có 50% dương, nên AUPRC 0.96–0.98 là ảo. Trên Bank Marketing, cùng SMOTE cho 0.978 (rò rỉ) và 0.386 (đúng), CTGAN 0.93 và 0.306.
> <br><span class="en">The biggest L3–L4 bug: `fit_resample` on ALL of train before CV. Validation folds contain synthetic rows and are 50% positive, so 0.96–0.98 AUPRC is fake. On Bank Marketing the same SMOTE gives 0.978 (leaky) versus 0.386 (correct), CTGAN 0.93 versus 0.306.</span>

### 4. Tinh chỉnh bằng Hyperopt - <span class="en">4. Tuning with Hyperopt</span>

**Hàm mục tiêu trả về −AUPRC của CV đúng cách** · <span class="en">The objective returns −AUPRC from proper CV</span>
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

### 5. Deep learning (MLP) - <span class="en">5. Deep Learning (MLP)</span>

- Kiến trúc của bài giảng: Input → Dense 64 ReLU → Dropout 0.5 → Dense 32 ReLU → Dropout 0.5 → Dense 1 sigmoid; loss `binary_crossentropy`; 20 epoch, batch 32. Phần so sánh resample trong 5 fold dùng Dropout 0.3, 10 epoch, batch 64 như bài giảng.
   <br><span class="en">The lecture's architecture: Input → Dense 64 ReLU → Dropout 0.5 → Dense 32 ReLU → Dropout 0.5 → Dense 1 sigmoid; `binary_crossentropy` loss; 20 epochs, batch 32. The 5-fold resampling comparison uses Dropout 0.3, 10 epochs, batch 64, as in the lecture.</span>
- Validation lấy từ train (`validation_split=0.15`), KHÔNG dùng test; theo dõi `val_auprc` từng epoch; `class_weight` thay cho resample.
   <br><span class="en">Validation comes from train (`validation_split=0.15`), NOT the test set; watch `val_auprc` every epoch; `class_weight` instead of resampling.</span>

> [!warning]
> L3 dùng `tanh` ở đầu ra với `categorical_crossentropy` → loss = NaN, model đoán toàn lớp đa số. Đầu ra nhị phân luôn là 1 nơ-ron sigmoid.
> <br><span class="en">L3 used `tanh` outputs with `categorical_crossentropy` → NaN loss, predicting only the majority class. A binary output is always one sigmoid neuron.</span>

### 6. Bảng kết quả test - <span class="en">6. The Test Results Table</span>

> [!tip]
> Sản phẩm WK3: một bảng AUPRC trên TEST của khoảng 8 model cuối (mỗi model train trên toàn bộ train, chấm test đúng một lần), kèm một câu kết luận: model nào, chiến lược mất cân bằng nào, chênh nhau bao nhiêu.
> <br><span class="en">WK3 deliverable: a TEST-set AUPRC table for about 8 final models (each trained on all of train, scored on test exactly once), plus one conclusion: which model, which imbalance strategy, by how much.</span>

## WK4 — Chọn model, không giám sát, giải thích, công bằng, triển khai - <span class="en">WK4 — Selection, Unsupervised, Explainability, Fairness, Deployment</span>

Mục tiêu: chọn và lưu MỘT pipeline cuối, hiểu nó dự đoán dựa vào gì, kiểm tra nó có thiên lệch không, rồi đưa vào một app. Đối chiếu: tab L4 và A4.
<br><span class="en">Goal: choose and save ONE final pipeline, understand what drives it, check it for bias, and serve it in an app. Compare: tabs L4 and A4.</span>

### 1. Lưới model × chiến lược - <span class="en">1. The Model × Strategy Grid</span>

- 9 model × 6 chiến lược của bài giảng (ORIGINAL, SMOTE, ADASYN, UNDERSAMPLE, PCA FEATURES, CTGAN), mỗi ô một imblearn Pipeline đo bằng CV 5 fold đúng cách; như bài giảng, model nào có tham số trọng số lớp thì luôn bật (`class_weight="balanced"`, `scale_pos_weight`). CTGAN là bước đứng đầu pipeline vì nó làm trên cột gốc.
   <br><span class="en">The lecture's 9 models × 6 strategies (ORIGINAL, SMOTE, ADASYN, UNDERSAMPLE, PCA FEATURES, CTGAN), each cell an imblearn Pipeline scored by proper 5-fold CV; as in the lecture, every model with a class-weight parameter has it on (`class_weight="balanced"`, `scale_pos_weight`). CTGAN is the pipeline's first step because it works on raw columns.</span>
- `grid.pivot(index="model", columns="strategy", values="cv_auprc")` để đọc nhanh.
   <br><span class="en">`grid.pivot(index="model", columns="strategy", values="cv_auprc")` for a quick read.</span>
- Model triển khai = tổ hợp đứng đầu theo CV. Chấm 3 tổ hợp đầu trên test chỉ để kiểm tra, không chọn lại theo test.
   <br><span class="en">The deployed model = the top combination by CV. Score the top 3 on test only as a check, never re-select on test.</span>

> [!warning]
> Lỗi của L4: `max(results, key=lambda x: x[1])` trên dict lấy ký tự thứ hai của TÊN, không phải điểm. Dùng `max(results, key=results.get)` hoặc `df["score"].idxmax()`.
> <br><span class="en">L4's bug: `max(results, key=lambda x: x[1])` on a dict takes the NAME's second character, not the score. Use `max(results, key=results.get)` or `df["score"].idxmax()`.</span>

### 2. Học không giám sát - <span class="en">2. Unsupervised Learning</span>

- PCA: số thành phần đạt 95% phương sai, bảng hệ số; thử model trên PCA (đặt PCA TRONG pipeline).
   <br><span class="en">PCA: components for 95% variance, the loadings table; try models on PCA (with PCA INSIDE the pipeline).</span>
- t-SNE trên ~3,000 dòng, tô màu theo nhãn: hai lớp tách hay chồng nhau?
   <br><span class="en">t-SNE on ~3,000 rows, coloured by label: do the classes separate or overlap?</span>
- K-Means: chọn k bằng khuỷu tay + silhouette, lập hồ sơ từng cụm trên dữ liệu gốc (cỡ, tỉ lệ dương, trung bình vài cột).
   <br><span class="en">K-Means: choose k by elbow + silhouette, profile each cluster on raw data (size, positive rate, a few means).</span>
- DBSCAN: chọn `eps` từ biểu đồ k-khoảng-cách, bảng số cụm và % nhiễu theo eps.
   <br><span class="en">DBSCAN: choose `eps` from a k-distance plot, a table of clusters and noise % by eps.</span>
- Phát hiện bất thường: train Isolation Forest / LOF / Autoencoder trên lớp âm, chấm AUPRC trên ĐIỂM LIÊN TỤC của tập test, so với model có giám sát.
   <br><span class="en">Anomaly detection: train Isolation Forest / LOF / Autoencoder on the negative class, score AUPRC on CONTINUOUS scores of the test set, compared with the supervised model.</span>

### 3. Giải thích model bằng SHAP - <span class="en">3. Explaining the Model with SHAP</span>

**Tách pipeline để SHAP nhận model và dữ liệu đã biến đổi** · <span class="en">Split the pipeline so SHAP gets the model and transformed data</span>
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

- Toàn cục: top feature theo trung bình |SHAP| và chiều ảnh hưởng (tương quan giữa giá trị và SHAP).
   <br><span class="en">Global: top features by mean |SHAP| and their direction (correlation between value and SHAP).</span>
- Cục bộ: waterfall cho dòng có xác suất cao nhất và thấp nhất; viết một câu giải thích bằng lời cho mỗi dòng.
   <br><span class="en">Local: waterfalls for the highest- and lowest-probability rows; write one plain-language sentence for each.</span>

### 4. Công bằng với FairLearn - <span class="en">4. Fairness with FairLearn</span>

- Tạo nhóm từ thuộc tính nhạy cảm (vd `pd.cut` tuổi thành 3 nhóm).
   <br><span class="en">Build groups from the sensitive attribute (e.g. `pd.cut` age into 3 groups).</span>
- `MetricFrame` trên TẬP TEST: accuracy, precision, TPR, FPR, selection rate theo nhóm; `difference()` cho chênh lệch lớn nhất.
   <br><span class="en">`MetricFrame` on the TEST SET: accuracy, precision, TPR, FPR, selection rate per group; `difference()` for the largest gap.</span>
- Giảm thiên lệch: `ThresholdOptimizer` (sau train, fit trên xác suất out-of-fold của train) và `ExponentiatedGradient` (khi train); so chênh TPR, recall, precision trước và sau. Gọi đúng tên ràng buộc: `true_positive_rate_parity` là equal opportunity, `EqualizedOdds` là TPR và FPR cùng bằng nhau.
   <br><span class="en">Mitigate: `ThresholdOptimizer` (post-training, fit on out-of-fold training probabilities) and `ExponentiatedGradient` (in-training); compare TPR gap, recall and precision before and after. Name the constraint correctly: `true_positive_rate_parity` is equal opportunity, `EqualizedOdds` means equal TPR and FPR.</span>

> [!warning]
> L4 đo fairness trên chính dữ liệu train và lấy cột theo tên trên mảng NumPy (lỗi). Đo trên test, và giữ dữ liệu dạng DataFrame khi cần tên cột.
> <br><span class="en">L4 measured fairness on the training data and selected columns by name from a NumPy array (an error). Measure on test, and keep a DataFrame when names are needed.</span>

### 5. Pipeline triển khai và app - <span class="en">5. Deployment Pipeline and App</span>

**Lưu CẢ pipeline, nạp lại và thử một dòng mới** · <span class="en">Save the WHOLE pipeline, reload it and try a new row</span>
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

**Khung `app.py` tối thiểu (chạy: `streamlit run app.py`)** · <span class="en">A minimal `app.py` skeleton (run: `streamlit run app.py`)</span>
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
> Sản phẩm WK4: `models/pipeline.joblib` + `model_meta.json` + `app.py` chạy được, kèm một đoạn ngắn: model nào, AUPRC test bao nhiêu, 3 feature quan trọng nhất, chênh lệch fairness trước/sau giảm thiên lệch.
> <br><span class="en">WK4 deliverable: `models/pipeline.joblib` + `model_meta.json` + a working `app.py`, with a short paragraph: which model, its test AUPRC, the top 3 features, and the fairness gap before/after mitigation.</span>

## Gộp 4 tuần thành một notebook (để ôn) - <span class="en">Joining the 4 weeks into one notebook (for review)</span>

Khi đã xong 4 notebook, gộp lại thành một file đọc liền mạch như `lectures/Lectures.ipynb` và `practice/Practices.ipynb`. Bản gộp để ôn tập; bài nộp vẫn là 4 file riêng.
<br><span class="en">Once the 4 notebooks are done, join them into one continuous file like `lectures/Lectures.ipynb` and `practice/Practices.ipynb`. The joined file is for review; submissions stay as 4 separate files.</span>

1. Mở đầu bằng một ô markdown: bảng 4 tuần (nội dung, kết quả chính).
   <br><span class="en">Start with one markdown cell: a 4-week table (content, key result).</span>
2. Mỗi tuần một heading cấp 1 (`# WK2 — …`), heading gốc lùi một cấp, và vài dòng "nối tiếp tuần trước thế nào, thêm gì".
   <br><span class="en">One H1 per week (`# WK2 — …`), original headings one level down, and a few lines on how it builds on the previous week.</span>
3. Setup của WK2–WK4 chỉ giữ phần mới: import chưa có, hằng số mới, hàm mới hoặc đã đổi.
   <br><span class="en">WK2–WK4 Setup keeps only what is new: new imports, new constants, new or changed functions.</span>
4. Restart & Run All một lần từ trên xuống: chạy hết không lỗi nghĩa là các tuần nối với nhau đúng.
   <br><span class="en">Restart & Run All once, top to bottom: running without errors means the weeks connect correctly.</span>

> [!note]
> Script `practice/src/combine.py` làm tự động các bước trên (`python practice/src/combine.py practices --run`); đổi danh sách file ở đầu script để dùng cho dataset mới.
> <br><span class="en">The script `practice/src/combine.py` automates these steps (`python practice/src/combine.py practices --run`); change the file list at its top to reuse it for a new dataset.</span>

## Danh sách kiểm tra cuối - <span class="en">Final checklist</span>

- Tập test chỉ được dùng ở bảng kết quả cuối của WK3 và WK4.
   <br><span class="en">The test set is used only in the final results tables of WK3 and WK4.</span>
- Mọi resample, PCA, scaler đều nằm trong pipeline (học lại trên mỗi fold).
   <br><span class="en">Every resampler, PCA and scaler sits inside a pipeline (refitted per fold).</span>
- Đã bỏ mọi cột rò rỉ; không có số CV nào cao bất thường (> 0.9 khi test chỉ ~0.4 là dấu hiệu rò rỉ).
   <br><span class="en">Every leakage column is dropped; no CV score is suspiciously high (> 0.9 while test is ~0.4 signals leakage).</span>
- Có mốc so sánh: Dummy / tỉ lệ dương cho AUPRC.
   <br><span class="en">There is a baseline: Dummy / the positive rate for AUPRC.</span>
- `random_state` ở mọi nơi; chạy lại "Restart & Run All" ra cùng số.
   <br><span class="en">`random_state` everywhere; "Restart & Run All" reproduces the numbers.</span>
- Mỗi biểu đồ có tiêu đề, nhãn trục, và một câu nhận xét ngay bên dưới.
   <br><span class="en">Every plot has a title, axis labels and a one-sentence observation below it.</span>
- Không có cảnh báo bị bỏ qua mà chưa đọc (FutureWarning thường báo tham số sắp bị bỏ).
   <br><span class="en">No warning is ignored unread (FutureWarnings usually announce removed parameters).</span>

## Tự đánh giá - <span class="en">Self-assessment</span>

**Q:** Nếu CV AUPRC là 0.95 nhưng test chỉ 0.42, nghi ngờ đầu tiên là gì?
<br><span class="en">If CV AUPRC is 0.95 but test is only 0.42, what is the first suspect?</span>

> [!example]- Đáp án · Answer
> Rò rỉ trong CV: resample, scaler hoặc PCA được `fit` trên toàn bộ train trước khi chia fold, hoặc còn cột rò rỉ. Kiểm tra bằng cách đặt mọi bước vào ImbPipeline và chạy lại CV.
> <br><span class="en">Leakage in CV: a resampler, scaler or PCA was `fit` on all of train before splitting folds, or a leakage column remains. Check by putting every step into an ImbPipeline and rerunning CV.</span>

**Q:** Vì sao lưu cả Pipeline thay vì chỉ model?
<br><span class="en">Why save the whole Pipeline instead of just the model?</span>

> [!example]- Đáp án · Answer
> Model chỉ hiểu 37 cột đã biến đổi; app nhận 15 cột thô. Pipeline mang theo mọi bước tạo cờ, scale, one-hot đã học từ train, nên dữ liệu mới được xử lý đúng như lúc train.
> <br><span class="en">The model only understands the 37 transformed columns; the app receives 15 raw ones. The Pipeline carries every flag, scaling and one-hot step learned on train, so new data is processed exactly as in training.</span>

**Q:** Khi nào accuracy là chỉ số tệ?
<br><span class="en">When is accuracy a bad metric?</span>

> [!example]- Đáp án · Answer
> Khi lớp mất cân bằng: model luôn đoán lớp đa số đạt accuracy bằng tỉ lệ lớp đa số (88% với Bank Marketing) mà không tìm được ca dương nào. AUPRC có mốc ngẫu nhiên bằng tỉ lệ dương, nên phản ánh đúng khả năng tìm ca dương.
> <br><span class="en">When classes are imbalanced: always predicting the majority scores its share (88% on Bank Marketing) without finding a single positive. AUPRC's random baseline equals the positive rate, so it reflects the ability to find positives.</span>

**Q:** ThresholdOptimizer giảm chênh lệch TPR bằng cách nào, và cái giá là gì?
<br><span class="en">How does ThresholdOptimizer reduce the TPR gap, and at what cost?</span>

> [!example]- Đáp án · Answer
> Giữ model, chọn ngưỡng xác suất riêng cho mỗi nhóm sao cho TPR gần bằng nhau. Cái giá thường là precision giảm (gọi nhiều người hơn) và cần biết nhóm của từng người khi dự đoán.
> <br><span class="en">It keeps the model and picks a per-group probability threshold so TPRs roughly match. The cost is usually lower precision (more people flagged) and needing each person's group at prediction time.</span>

[[5-tong-hop/index|← Tổng hợp]] · [[overview|Trang chủ]]
