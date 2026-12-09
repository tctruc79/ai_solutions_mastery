---
type: synthesis
title: "Tổng hợp xuyên tuần — Bốn tuần thành một quy trình"
tags: [synthesis]
created: 2026-12-09
updated: 2026-12-09
status: complete
source_file: "artifact/content/09-all.txt"
---

## Trong mục này - <span class="en">In this section</span>

| Trang | Nội dung |
|---|---|
| [[crisp-dm]] | Khung CRISP-DM 6 bước và tuần nào phủ bước nào |
| [[unified-pipeline]] | Một pipeline hợp nhất từ 4 tuần bài giảng (notebook đính kèm) |
| [[cumulative-quiz]] | Bộ câu hỏi tổng hợp xuyên tuần, 6 so sánh lớn |
| [[6-lam-lai-tu-dau/index\|Làm lại từ đầu]] | Sườn bài 4 tuần để tự làm lại với dataset khác |

Hai notebook gộp: `lectures/Lectures.ipynb` (4 tuần bài giảng) và `practice/Practices.ipynb` (4 tuần thực hành) — xem mục "Hai notebook gộp" bên dưới.
<br><span class="en">Two combined notebooks: `lectures/Lectures.ipynb` (the 4 lecture weeks) and `practice/Practices.ipynb` (the 4 practice weeks) — see "The two combined notebooks" below.</span>

Những sợi chỉ chạy suốt môn học: một Pipeline, một thước đo, một danh sách rò rỉ dữ liệu cần tránh, và một khung code để làm lại bất kỳ bài phân loại nào.
<br><span class="en">The threads that run through the course: one Pipeline, one metric, one list of leaks to avoid, and a code skeleton to redo any classification project.</span>

## Bản đồ CRISP-DM của môn học - <span class="en">The course on the CRISP-DM map</span>

| Giai đoạn<br><span class="en">Phase</span> | Tuần<br><span class="en">Week</span> | Câu hỏi<br><span class="en">Question</span> | Công cụ chính<br><span class="en">Main tools</span> |
|---|---|---|---|
| Data Understanding | WK1 | dữ liệu có gì, thiếu gì, lệch ở đâu?<br><span class="en">what is there, what is missing, where is it skewed?</span> | `ucimlrepo`, `describe`, `value_counts`, point-biserial, Cramér's V, networkx |
| Data Preparation | WK2 | làm sao biến dữ liệu thô thành feature lặp lại được?<br><span class="en">how do raw columns become repeatable features?</span> | `train_test_split(stratify)`, transformer tự viết, `ColumnTransformer`, `Pipeline` |
| Modelling | WK2–WK3 | model nào, chiến lược mất cân bằng nào?<br><span class="en">which model, which imbalance strategy?</span> | 9 classifier, XGBoost, imbalanced-learn, Hyperopt, Keras |
| Evaluation | WK3–WK4 | con số có thật không, giải thích được không, có công bằng không?<br><span class="en">is the number real, explainable, fair?</span> | AUPRC, test set, SHAP, FairLearn |
| Deployment | WK4 | đưa vào dùng thế nào?<br><span class="en">how does it get used?</span> | `joblib`, Streamlit |

Hai bộ dữ liệu chạy song song: bài giảng dùng UCI Adult (48,842 người, 23.9% thu nhập >50K), thực hành dùng UCI Bank Marketing (45,211 khách, 11.7% đăng ký). Bank Marketing mất cân bằng hơn gấp đôi, nên mọi bài học về thước đo và resampling hiện ra rõ hơn.
<br><span class="en">Two datasets run in parallel: the lectures use UCI Adult (48,842 people, 23.9% earn >50K), the practice uses UCI Bank Marketing (45,211 clients, 11.7% subscribe). Bank Marketing is more than twice as imbalanced, so every lesson about metrics and resampling shows more sharply.</span>

## Hai notebook gộp: bài giảng và thực hành - <span class="en">The two combined notebooks: lectures and practice</span>

Ngoài 4 notebook riêng của mỗi bên, có thêm hai bản gộp để đọc 4 tuần một mạch: `lectures/Lectures.ipynb` (4 notebook của Cô, UCI Adult) và `practice/Practices.ipynb` (4 notebook thực hành, Bank Marketing). Cả hai dùng cùng một khung: mỗi tuần một heading cấp 1, mở đầu bằng vài dòng "tuần này nối tiếp gì, thêm gì", rồi các heading gốc của notebook.
<br><span class="en">Besides the 4 separate notebooks on each side, two combined editions read all 4 weeks in one go: `lectures/Lectures.ipynb` (her 4 notebooks, UCI Adult) and `practice/Practices.ipynb` (the 4 practice notebooks, Bank Marketing). Both share one frame: one H1 per week, a few lines on what it builds on and adds, then the original headings.</span>

**→** WK1 Hiểu dữ liệu · Understand → WK2 Chuẩn bị + Pipeline + model nền · Prepare + Pipeline + baselines → WK3 So sánh model + mất cân bằng · Compare + imbalance → WK4 Chọn, giải thích, công bằng, triển khai · Select, explain, fairness, deploy

|  | `lectures/Lectures.ipynb` | `practice/Practices.ipynb` |
|---|---|---|
| Nguồn<br><span class="en">Source</span> | 4 notebook gốc trong `raw/Lectures/`<br><span class="en">the 4 originals in `raw/Lectures/`</span> | `practice/wk1.ipynb` … `wk4.ipynb` |
| Setup WK2–WK4 | chỉ giữ thư viện, hằng số, hàm mới<br><span class="en">only new libraries, constants, functions</span> | chỉ giữ phần mới<br><span class="en">only what is new</span> |
| Phần Cô lặp lại<br><span class="en">Repeated parts</span> | ô trùng cả code lẫn output với tuần trước → ghi chú ↺ (Feature Engineering và Part I của WK3, Part I–II của WK4…)<br><span class="en">cells identical in code and output → ↺ notes</span> | giữ nguyên phần ôn ngắn<br><span class="en">short recaps kept</span> |
| Dành cho người chấm<br><span class="en">For a reviewer</span> | — | tiếng Anh; mục lục bấm tới từng tuần, đầu mỗi tuần có "Grader's note" liệt kê đúng các dòng Setup bị bỏ vì trùng, cuối mỗi tuần có dòng "End of Week"; đây là file nộp Cô<br><span class="en">in English; a clickable contents table, a "Grader's note" opening each week listing exactly which Setup lines were left out, an "End of Week" line closing it; this is the file to submit</span> |
| Output | đã chạy lại trên máy (khoảng 70 phút), 9 chỗ vá do thư viện mới và lỗi bản gốc, không ô nào báo lỗi; xem tab WK1–4 · Bài giảng<br><span class="en">re-run locally (about 70 min), 9 patches for newer libraries and original bugs, no failing cell; see the WK1–4 · Lectures tab</span> | đã chạy lại liền một mạch từ trên xuống (11 phút, không lỗi), ra đúng các số của 4 notebook riêng<br><span class="en">re-run top to bottom in one go (11 min, no errors), matching the 4 separate notebooks</span> |
| Cỡ<br><span class="en">Size</span> | 460 ô (279 ô code), 6.3 MB<br><span class="en">460 cells (279 code), 6.3 MB</span> | 367 ô (125 ô code), 2.2 MB<br><span class="en">367 cells (125 code), 2.2 MB</span> |

Cách đọc song song: mở tab L của tuần cần học để hiểu lý thuyết và lỗi trong code gốc, rồi tab A cùng tuần để xem cách làm đúng trên Bank Marketing; heading hai bên giống nhau nên tìm mục tương ứng rất nhanh. Script tạo hai bản gộp: `practice/src/combine.py`.
<br><span class="en">Reading them side by side: open the week's L tab for the theory and the original code's bugs, then the matching A tab for the corrected version on Bank Marketing; the headings match, so the corresponding section is easy to find. The script that builds both: `practice/src/combine.py`.</span>

## Sợi chỉ 1: thước đo - <span class="en">Thread 1: the metric</span>

| Tuần<br><span class="en">Week</span> | Thước đo<br><span class="en">Metric</span> | Vì sao đổi<br><span class="en">Why it changed</span> |
|---|---|---|
| WK2 | accuracy, `f1_weighted` | accuracy 83–84% (Adult) và 89% (Bank) trông tốt nhưng model "luôn đoán lớp đông" đã đạt 76% / 88%<br><span class="en">83–84% (Adult) and 89% (Bank) look good, but "always predict the majority" already reaches 76% / 88%</span> |
| WK2 (bản sửa<br><span class="en">fixed)</span> | F1 lớp dương, ngưỡng<br><span class="en">positive-class F1, threshold</span> | `f1_weighted` bị lớp đông chi phối<br><span class="en">`f1_weighted` is dominated by the majority</span> |
| WK3–WK4 | AUPRC (`average_precision`) | không phụ thuộc ngưỡng, chỉ nhìn lớp dương, mức sàn = tỉ lệ dương<br><span class="en">threshold-free, positive class only, floor = positive rate</span> |

> [!tip]
> Luôn báo cáo kèm mức sàn: model "luôn đoán lớp đông" (`DummyClassifier`) cho accuracy, và tỉ lệ dương cho AUPRC. Một con số không có mức sàn để so thì không đọc được.
> <br><span class="en">Always report the floor alongside: the "always majority" model (`DummyClassifier`) for accuracy, and the positive rate for AUPRC. A number with no floor to compare against cannot be read.</span>

## Sợi chỉ 2: rò rỉ dữ liệu - <span class="en">Thread 2: data leakage</span>

Gần như mọi con số "quá đẹp" trong môn học đều do một dạng rò rỉ: thông tin từ dữ liệu đánh giá lọt vào bước train. Đây là danh sách các dạng đã gặp.
<br><span class="en">Almost every "too good" number in the course comes from some form of leakage: information from the evaluation data slipping into training. Here are the forms met so far.</span>

| Dạng rò rỉ<br><span class="en">Leak</span> | Gặp ở<br><span class="en">Seen in</span> | Hậu quả<br><span class="en">Effect</span> | Cách tránh<br><span class="en">Prevention</span> |
|---|---|---|---|
| biến chỉ biết sau sự kiện<br><span class="en">post-event variable</span> | `duration` (A1) | r = 0.39, model vô dụng khi dùng thật<br><span class="en">useless in real use</span> | bỏ cột trước khi mô hình hóa<br><span class="en">drop before modelling</span> |
| resample trước CV<br><span class="en">resample before CV</span> | L3, L4, A3 bản cũ<br><span class="en">old A3</span> | 0.90–0.98 so với 0.30–0.80 thật<br><span class="en">vs a real 0.30–0.80</span> | sampler trong `imblearn` Pipeline<br><span class="en">sampler inside an `imblearn` Pipeline</span> |
| tune trên điểm rò rỉ<br><span class="en">tuning on leaky scores</span> | L3 Hyperopt (`max_depth=14`) | tối ưu lỗi đo<br><span class="en">optimises the measurement error</span> | tune trên CV không rò rỉ<br><span class="en">tune on leak-free CV</span> |
| fit tiền xử lý trên toàn bộ dữ liệu<br><span class="en">fitting preprocessing on all data</span> | nguy cơ ở WK2<br><span class="en">a WK2 risk</span> | scaler/nhóm học từ test<br><span class="en">scaler/groups learn from test</span> | tách test trước; `Pipeline`<br><span class="en">split first; `Pipeline`</span> |
| đánh giá trên train<br><span class="en">evaluating on train</span> | L3 `xgb.train`, L4 và A4 cũ: SHAP/fairness<br><span class="en">old L4/A4 SHAP/fairness</span> | điểm luôn đẹp<br><span class="en">always looks good</span> | validation riêng, tập test<br><span class="en">separate validation, test set</span> |
| nhãn chưa làm sạch<br><span class="en">uncleaned label</span> | L1 point-biserial | hệ số nhỏ đi 20–25%<br><span class="en">coefficients 20–25% too small</span> | làm sạch nhãn trước mọi phép tính<br><span class="en">clean the label first</span> |

> [!tip]
> Quy tắc chung: mọi bước HỌC từ dữ liệu (scaler, encoder, nhóm, SMOTE, CTGAN, PCA, chọn ngưỡng, tune) phải nằm trong Pipeline và chỉ thấy phần train của mỗi fold. Tập test chỉ dùng một lần, ở cuối.
> <br><span class="en">The general rule: every step that LEARNS from data (scaler, encoder, grouping, SMOTE, CTGAN, PCA, threshold choice, tuning) belongs inside the Pipeline and sees only each fold's training part. The test set is used once, at the end.</span>

## Sợi chỉ 3: xử lý mất cân bằng - <span class="en">Thread 3: handling imbalance</span>

| Kỹ thuật<br><span class="en">Technique</span> | Cơ chế<br><span class="en">Mechanism</span> | Adult (bài giảng<br><span class="en">lecture)</span> | Bank (thực hành, đo đúng<br><span class="en">practice, leak-free)</span> |
|---|---|---|---|
| không làm gì<br><span class="en">nothing</span> | — | 0.7976 (XGBoost CV) | 0.3902 (XGB), 0.4228 (RF), 0.4230 (Extra Trees, đứng đầu lưới<br><span class="en">grid top)</span> |
| `scale_pos_weight` / `class_weight` | phạt sai ở lớp dương nặng hơn<br><span class="en">heavier penalty on positive errors</span> | dùng sẵn trong lưới<br><span class="en">in the grid by default</span> | 0.3804 (XGB), 0.4205 (RF) |
| SMOTE | nội suy giữa láng giềng dương<br><span class="en">interpolate between positive neighbours</span> | 0.959 CV rò rỉ<br><span class="en">leaky</span> | 0.3793 (XGB), 0.3994 (RF); rò rỉ<br><span class="en">leaky 0.978</span> |
| ADASYN | như SMOTE, tập trung chỗ khó<br><span class="en">like SMOTE, focused on hard spots</span> | 0.951 CV rò rỉ<br><span class="en">leaky</span> | 0.3826 (XGB), 0.3896 (RF) |
| undersampling | bỏ bớt lớp âm<br><span class="en">drop negatives</span> | 0.907 CV rò rỉ<br><span class="en">leaky</span> | 0.3747 (XGB), 0.4151 (RF) |
| CTGAN | GAN học phân bố cả bảng<br><span class="en">a GAN learns the table's distribution</span> | 0.9639 CV rò rỉ → 0.7951 test | 0.29–0.33 (trừ Decision Tree<br><span class="en">except the Decision Tree); rò rỉ</span> |
| hạ ngưỡng<br><span class="en">lower the threshold</span> | đổi điểm cắt, không đổi model<br><span class="en">move the cut-off, keep the model</span> | — | ngưỡng 0.18 chọn out-of-fold: recall 0.207 → 0.526 (model triển khai)<br><span class="en">threshold 0.18 chosen out-of-fold: recall 0.207 → 0.526 (deployed model)</span> |

Kết luận của hai bộ dữ liệu giống nhau: đo đúng thì resampling không thắng model gốc. Cách rẻ và hiệu quả nhất là giữ dữ liệu thật, dùng thước đo không phụ thuộc ngưỡng (AUPRC) để chọn model, rồi chọn ngưỡng theo chi phí của bài toán.
<br><span class="en">Both datasets agree: measured correctly, resampling does not beat the original model. The cheapest, most effective path is to keep the real data, pick the model with a threshold-free metric (AUPRC), then choose the threshold by the problem's costs.</span>

## Sợi chỉ 4: chọn họ model - <span class="en">Thread 4: choosing a model family</span>

| Họ<br><span class="en">Family</span> | Ví dụ<br><span class="en">Examples</span> | Mạnh<br><span class="en">Strengths</span> | Yếu<br><span class="en">Weaknesses</span> |
|---|---|---|---|
| tuyến tính<br><span class="en">linear</span> | Logistic Regression | nhanh, xác suất ổn định, dễ giải thích<br><span class="en">fast, stable probabilities, interpretable</span> | cần tự tạo tương tác, cần scale<br><span class="en">needs hand-made interactions and scaling</span> |
| một cây<br><span class="en">single tree</span> | Decision Tree | dễ vẽ, dễ đọc<br><span class="en">easy to draw and read</span> | overfit, xác suất 0/1 (AUPRC 0.16 ở A3)<br><span class="en">overfits, 0/1 probabilities (0.16 AUPRC in A3)</span> |
| bagging | Random Forest, Extra Trees | ổn định, ít cần tune<br><span class="en">stable, little tuning</span> | file lớn, chậm khi dự đoán<br><span class="en">large files, slower prediction</span> |
| boosting | Gradient Boosting, XGBoost, AdaBoost | thường mạnh nhất trên dữ liệu bảng<br><span class="en">usually strongest on tabular data</span> | cần tune; mặc định có thể quá phức tạp (A3)<br><span class="en">needs tuning; defaults can be too complex (A3)</span> |
| xác suất<br><span class="en">probabilistic</span> | Naive Bayes | rất nhanh<br><span class="en">very fast</span> | giả định độc lập<br><span class="en">independence assumption</span> |
| mạng nơ-ron<br><span class="en">neural net</span> | Keras MLP | linh hoạt<br><span class="en">flexible</span> | trên dữ liệu bảng cỡ vừa không hơn cây (0.743 so với 0.798; 0.425 so với 0.434)<br><span class="en">on mid-size tabular data no better than trees</span> |

## Số liệu bài giảng và thực hành cạnh nhau - <span class="en">Lecture and practice numbers side by side</span>

| Mốc<br><span class="en">Milestone</span> | UCI Adult (L) | Bank Marketing (A) |
|---|---|---|
| tỉ lệ lớp dương<br><span class="en">positive rate</span> | 23.9% | 11.7% |
| accuracy của "luôn lớp đông"<br><span class="en">"always majority" accuracy</span> | ~76% | 88.3% |
| baseline WK2 | F1 >50K 0.64 | F1 yes 0.28–0.30, AUPRC 0.40–0.42 |
| model tốt nhất WK3<br><span class="en">best WK3 model</span> | XGBoost 0.798 CV | Extra Trees 0.423 CV; Gradient Boosting và XGBoost tuned 0.434 test<br><span class="en">Gradient Boosting and tuned XGBoost 0.434 test</span> |
| CV rò rỉ cao nhất<br><span class="en">highest leaky CV</span> | 0.9653 (XGB + CTGAN, tuned) | 0.9778 (XGB + SMOTE) |
| test cuối<br><span class="en">final test</span> | 0.8024 (XGB gốc<br><span class="en">original)</span> | 0.4237 (Extra Trees tuned, thắng CV của lưới<br><span class="en">CV winner of the grid), ngưỡng</span> |
| PCA cho 95% phương sai<br><span class="en">PCA for 95% variance</span> | 10 / 19 | 18 / 37 |
| dị thường tốt nhất<br><span class="en">best anomaly detector</span> | Isolation Forest 0.616 | Isolation Forest 0.219 |

> [!note]
> AUPRC giữa hai bộ dữ liệu không so trực tiếp được vì mức sàn khác nhau (0.24 so với 0.117). So "bao nhiêu lần mức sàn": Adult 0.80/0.24 ≈ 3.3 lần, Bank 0.43/0.117 ≈ 3.7 lần.
> <br><span class="en">AUPRC cannot be compared directly across the two datasets because the floors differ (0.24 vs 0.117). Compare "how many times the floor": Adult 0.80/0.24 ≈ 3.3×, Bank 0.43/0.117 ≈ 3.7×.</span>

## Khung code để làm lại một dự án - <span class="en">A code skeleton to redo any project</span>

**Từ dữ liệu thô tới model đã lưu, không rò rỉ** · <span class="en">From raw data to a saved model, leak-free</span>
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

Phiên bản đầy đủ, chạy được trên UCI Adult: [[unified-pipeline]].
<br><span class="en">The full, runnable version on UCI Adult: [[unified-pipeline]].</span>

## Lỗi do phiên bản thư viện - <span class="en">Library-version pitfalls</span>

| Lỗi / cảnh báo<br><span class="en">Error / warning</span> | Nguyên nhân<br><span class="en">Cause</span> | Sửa<br><span class="en">Fix</span> |
|---|---|---|
| `make_scorer(..., needs_proba=True)` | bị bỏ ở scikit-learn mới<br><span class="en">removed in recent scikit-learn</span> | `scoring="average_precision"` |
| `AdaBoostClassifier(base_estimator=...)` | đổi tên từ 1.2<br><span class="en">renamed in 1.2</span> | `estimator=...` |
| `use_label_encoder=False` | XGBoost bỏ qua tham số này<br><span class="en">XGBoost ignores it</span> | xóa<br><span class="en">delete</span> |
| `All intermediate steps of the chain should not be Pipelines` | imblearn không nhận Pipeline lồng<br><span class="en">imblearn refuses nested Pipelines</span> | trải phẳng bước: `feature_steps()`<br><span class="en">flatten the steps</span> |
| `Duplicate column names are not supported` | hai feature trùng tên khi tạo DataFrame cho SHAP<br><span class="en">two features share a name</span> | thêm tiền tố (`oh_`)<br><span class="en">add a prefix</span> |
| `Invalid value ... for dtype 'float32'` | fairlearn + pandas 3 + xác suất float32 của XGBoost<br><span class="en">fairlearn + pandas 3 + XGBoost float32 probabilities</span> | ép `predict_proba` sang float64<br><span class="en">cast to float64</span> |
| `ConvergenceWarning` (LR saga) | 200 vòng không đủ<br><span class="en">200 iterations not enough</span> | `lbfgs`, `max_iter=1000` |
| `loss: nan` trong Keras<br><span class="en">in Keras</span> | `tanh` + `categorical_crossentropy` | `sigmoid` + `binary_crossentropy` |

Các trang nền của wiki: [[crisp-dm]], [[auprc]], [[imbalanced-data-resampling]], [[sklearn-column-transformer-pipeline]], [[cumulative-quiz]].
<br><span class="en">Background wiki pages: [[crisp-dm]], [[auprc]], [[imbalanced-data-resampling]], [[sklearn-column-transformer-pipeline]], [[cumulative-quiz]].</span>

[[4-WK4-danh-gia-trien-khai/index|← WK4]] · [[overview|Trang chủ]] · [[6-lam-lai-tu-dau/index|Làm lại từ đầu →]]
