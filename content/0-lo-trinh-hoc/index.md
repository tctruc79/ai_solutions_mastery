---
type: guide
title: "Lộ trình học A–Z — Bắt đầu ở đây"
tags: [guide]
created: 2026-12-08
updated: 2026-12-08
status: complete
source_file: "artifact/content/00-start.txt"
---

Học hết 4 tuần theo một thứ tự cố định: hiểu bài giảng của Cô, hiểu bài thực hành, ôn xuyên tuần, rồi tự làm lại cả 4 tuần trên một dataset mới. Mỗi bước ghi rõ mở tab nào, file nào, trang wiki nào, và thế nào là xong.
<br><span class="en">Work through the 4 weeks in a fixed order: understand her lectures, understand the practice, review across weeks, then redo all 4 weeks on a new dataset. Each step names the tab, file and wiki page to open, and what "done" looks like.</span>

## Ba mục tiêu - <span class="en">Three goals</span>

Lộ trình này dẫn tới ba việc anh làm được khi xong:
<br><span class="en">This path leads to three things you can do at the end:</span>

1. **Hiểu bài giảng:** nói lại được mỗi tuần của Cô làm gì, vì sao, và đọc hiểu từng ô code trong 4 notebook gốc, kể cả chỗ code gốc sai.
   <br><span class="en">**Understand the lectures:** explain what each of her weeks does and why, and read every code cell of the 4 original notebooks, including where the original code is wrong.</span>
2. **Hiểu bài thực hành:** giải thích được vì sao bản thực hành trên Bank Marketing làm khác bài giảng ở những chỗ nào, và vì sao số liệu khác.
   <br><span class="en">**Understand the practice:** explain where the Bank Marketing practice differs from the lecture, and why its numbers differ.</span>
3. **Tự làm lại:** tự viết 4 notebook cho một dataset mới, mỗi notebook tự chạy được và nộp riêng được.
   <br><span class="en">**Redo it yourself:** write 4 notebooks for a new dataset, each running on its own and submittable alone.</span>

**→** Chuẩn bị · Set up → Học từng tuần, WK1 tới WK4 · Study each week, WK1 to WK4 → Ôn xuyên tuần · Review across weeks → Tự làm lại · Redo on a new dataset

| | |
|---|---|
| **4** | tuần, mỗi tuần một vòng 5 bước<br><span class="en">weeks, one 5-step loop each</span> |
| **3** | nơi học cùng một nội dung: artifact, wiki, notebook<br><span class="en">places holding the same material: artifact, wiki, notebooks</span> |
| **8** | notebook cần đọc hiểu: 4 bài giảng + 4 thực hành<br><span class="en">notebooks to understand: 4 lectures + 4 practices</span> |
| **1** | dataset mới để tự làm lại ở cuối<br><span class="en">new dataset to redo at the end</span> |

## Giai đoạn 1 — Chuẩn bị - <span class="en">Stage 1 — Set up</span>

Mục tiêu: mở được mọi tài liệu và chạy được notebook trên máy trước khi học.
<br><span class="en">Goal: every resource opens and the notebooks run on your machine before you start studying.</span>

| Tài liệu<br><span class="en">Resource</span> | Ở đâu<br><span class="en">Where</span> | Dùng khi nào<br><span class="en">When to use it</span> |
|---|---|---|
| Artifact này (14 tab)<br><span class="en">This artifact (14 tabs)</span> | link đã chia sẻ<br><span class="en">the shared link</span> | học trên điện thoại hoặc máy; tab L/A có giải thích code từng dòng<br><span class="en">study on phone or computer; tabs L/A explain the code line by line</span> |
| Wiki (site Quartz)<br><span class="en">The wiki (Quartz site)</span> | trang chủ wiki [[overview]]<br><span class="en">the wiki home page [[overview]]</span> | đọc lý thuyết dài, khái niệm, quiz theo tuần<br><span class="en">longer theory, concepts, weekly quizzes</span> |
| Notebook gộp bài giảng<br><span class="en">Combined lecture notebook</span> | `lectures/Lectures.ipynb` | xem code và output của Cô, 4 tuần liền mạch<br><span class="en">her code and outputs, 4 weeks in one file</span> |
| 4 notebook thực hành<br><span class="en">4 practice notebooks</span> | `practice/wk1.ipynb` … `wk4.ipynb` | chạy, sửa, thử<br><span class="en">run, change, experiment</span> |
| Notebook gộp thực hành<br><span class="en">Combined practice notebook</span> | `practice/Practices.ipynb` | ôn 4 tuần thực hành một mạch<br><span class="en">review the 4 practice weeks in one pass</span> |
| 2 sách tham khảo<br><span class="en">2 reference books</span> | `raw/Free Materials/` | đọc thêm khi một khái niệm chưa rõ (xem bảng chương bên dưới)<br><span class="en">extra reading when a concept is unclear (chapter table below)</span> |

**Môi trường Python** · <span class="en">The Python environment</span>
```bash
conda activate AIDS_Maryam_Miradi      # pandas 3, scikit-learn, xgboost, imbalanced-learn,
                                       # hyperopt, tensorflow, shap, fairlearn, streamlit
cd "practice" && jupyter lab           # open wk1.ipynb -> Kernel -> Restart & Run All

# CTGAN (only for her WK3-WK4 lecture code) needs pandas < 3: keep it in a side env
python -m venv --system-site-packages ~/venvs/ctgan
~/venvs/ctgan/bin/pip install ctgan
```

> [!tip]
> Xong giai đoạn 1 khi: `practice/wk1.ipynb` chạy "Restart & Run All" không lỗi, và anh mở được trang chủ wiki cùng tab L1 của artifact.
> <br><span class="en">Stage 1 is done when `practice/wk1.ipynb` runs "Restart & Run All" without errors, and the wiki home page and tab L1 of this artifact both open.</span>

> [!warning]
> Không cài `ctgan` vào môi trường chính: nó hạ pandas xuống 2.x và có thể làm hỏng các notebook thực hành đã chạy trên pandas 3.
> <br><span class="en">Do not install `ctgan` into the main environment: it downgrades pandas to 2.x and may break the practice notebooks that run on pandas 3.</span>

## Giai đoạn 2 — Mỗi tuần một vòng 5 bước - <span class="en">Stage 2 — One 5-step loop per week</span>

Học WK1 → WK2 → WK3 → WK4 theo đúng thứ tự, vì tuần sau dùng sản phẩm của tuần trước. Mỗi tuần đi qua 5 bước dưới đây; chỉ sang tuần sau khi bước 5 đạt.
<br><span class="en">Study WK1 → WK2 → WK3 → WK4 in order, because each week uses the previous week's output. Each week goes through the 5 steps below; move on only when step 5 passes.</span>

| Bước<br><span class="en">Step</span> | Làm gì<br><span class="en">What to do</span> | Mở ở đâu<br><span class="en">Where</span> | Xong khi<br><span class="en">Done when</span> |
|---|---|---|---|
| 1. Nắm khung<br><span class="en">1. Get the frame</span> | đọc "Tuần này ở đâu" và bảng "Từng bước làm gì"<br><span class="en">read "Where this week fits" and the "What each step does" table</span> | trang tuần trên wiki<br><span class="en">the week page on the wiki</span> | kể lại được tuần này làm gì trong 3 câu<br><span class="en">you can say what the week does in 3 sentences</span> |
| 2. Học lý thuyết<br><span class="en">2. Learn the theory</span> | đọc bài giảng L: định nghĩa, cơ chế, vì sao cần, rồi mới tới code<br><span class="en">read lecture L: definition, mechanism, why it is needed, then the code</span> | trang bài giảng + concept của tuần<br><span class="en">the lecture page + the week's concepts</span> | giải thích được từng khái niệm bằng lời, không cần code<br><span class="en">you can explain each concept in words, without code</span> |
| 3. Đọc code của Cô<br><span class="en">3. Read her code</span> | đọc tab L từ trên xuống, mở song song phần WK tương ứng trong `Lectures.ipynb`<br><span class="en">read tab L top to bottom with the matching week in `Lectures.ipynb` open alongside</span> | tab L + `lectures/Lectures.ipynb` | biết mỗi ô làm gì và chỉ ra được các lỗi trong code gốc<br><span class="en">you know what each cell does and can point out the bugs in the original code</span> |
| 4. Học thực hành<br><span class="en">4. Study the practice</span> | chạy `practice/wk{n}.ipynb`, đọc tab A, so từng bước với L<br><span class="en">run `practice/wk{n}.ipynb`, read tab A, compare each step with L</span> | tab A + `practice/wk{n}.ipynb` + trang thực hành<br><span class="en">tab A + `practice/wk{n}.ipynb` + the practice page</span> | giải thích được vì sao số của A khác số của L<br><span class="en">you can explain why A's numbers differ from L's</span> |
| 5. Tự kiểm tra<br><span class="en">5. Self-test</span> | trả lời quiz của tuần mà không mở đáp án, rồi làm bài tập nhỏ bên dưới<br><span class="en">answer the week's quiz without opening the answers, then do the small exercise below</span> | quiz tuần + tab Tự kiểm tra<br><span class="en">the week quiz + the Self-test tab</span> | đúng khoảng 4/5 câu và bài tập nhỏ chạy được<br><span class="en">about 4 in 5 correct and the small exercise runs</span> |

> [!note]
> Bước 3 và 4 là hai cột song song: heading của tab L và tab A giống nhau, nên đọc xong một mục bên L thì bấm nút "Thực hành" ở thanh trên để sang đúng mục đó bên A.
> <br><span class="en">Steps 3 and 4 run side by side: tabs L and A share their headings, so after a section in L, press "Practice" in the top bar to jump to the same section in A.</span>

### WK1 — Hiểu dữ liệu - <span class="en">WK1 — Data Understanding</span>

Mở: [[1-WK1-hieu-du-lieu/index|trang tuần WK1]] → [[wk1-data-understanding]] → tab L1 → tab A1 → [[wk1-quiz]].
<br><span class="en">Open: [[1-WK1-hieu-du-lieu/index|the WK1 week page]] → [[wk1-data-understanding]] → tab L1 → tab A1 → [[wk1-quiz]].</span>

- **Ý chính:** chưa sửa gì trong dữ liệu, chỉ tìm hiểu: có gì, thiếu gì, lệch ở đâu, cột nào liên quan tới nhãn. Sản phẩm là danh sách việc cho WK2.
   <br><span class="en">**Key idea:** nothing in the data is changed yet; you learn what is there, what is missing, where it is skewed and which columns relate to the label. The output is WK2's to-do list.</span>
- **Số cần nhớ:** UCI Adult 48,842 dòng, 23.9% dương; Bank Marketing 45,211 dòng, 11.7% dương.
   <br><span class="en">**Numbers to remember:** UCI Adult 48,842 rows, 23.9% positive; Bank Marketing 45,211 rows, 11.7% positive.</span>
- **Lỗi cần nhớ:** nhãn `>50K.` và `>50K` phải gộp trước khi tạo cột 0/1; dữ liệu thiếu "ngụy trang" như `?`, `unknown`, `-1`; tên cột có thể sai nghĩa (`day_of_week` thật ra là ngày 1–31).
   <br><span class="en">**Pitfalls:** merge `>50K.` and `>50K` before building the 0/1 column; disguised missing values such as `?`, `unknown`, `-1`; a column name can mislead (`day_of_week` is really day 1–31).</span>
- **Bài tập nhỏ:** không nhìn bài mẫu, tự viết lại trên Bank Marketing: tỉ lệ dương, số giá trị `unknown` mỗi cột, point-biserial của mọi cột số với nhãn, và một danh sách 5 việc cho WK2.
   <br><span class="en">**Small exercise:** without looking at the solution, rewrite on Bank Marketing: the positive rate, the `unknown` count per column, the point-biserial correlation of every numeric column with the label, and a 5-item to-do list for WK2.</span>
- **Đọc thêm:** Géron chương 2 (End-to-End ML Project), phần "Get the Data" và "Discover and Visualize".
   <br><span class="en">**Further reading:** Géron chapter 2 (End-to-End ML Project), the "Get the Data" and "Discover and Visualize" parts.</span>

### WK2 — Chuẩn bị dữ liệu, feature, model nền - <span class="en">WK2 — Data Preparation, Features, Baselines</span>

Mở: [[2-WK2-chuan-bi-du-lieu/index|trang tuần WK2]] → [[wk2-data-preparation-feature-engineering]] → [[sklearn-column-transformer-pipeline]] → tab L2 → tab A2 → [[wk2-quiz]].
<br><span class="en">Open: [[2-WK2-chuan-bi-du-lieu/index|the WK2 week page]] → [[wk2-data-preparation-feature-engineering]] → [[sklearn-column-transformer-pipeline]] → tab L2 → tab A2 → [[wk2-quiz]].</span>

- **Ý chính:** tách tập test TRƯỚC khi phân tích kỹ, rồi gói mọi bước biến đổi vào một Pipeline chỉ `fit` trên train. Pipeline này được dùng lại nguyên vẹn ở WK3–WK4.
   <br><span class="en">**Key idea:** split off the test set BEFORE close analysis, then wrap every transformation in one Pipeline fitted on train only. WK3–WK4 reuse this Pipeline unchanged.</span>
- **Số cần nhớ:** Bank Marketing: luôn đoán "no" đã được accuracy 88%, AUPRC 0.117; Random Forest AUPRC 0.422. Accuracy cao không nói lên gì khi dữ liệu mất cân bằng.
   <br><span class="en">**Numbers to remember:** Bank Marketing: always guessing "no" already scores 88% accuracy, AUPRC 0.117; Random Forest AUPRC 0.422. High accuracy means little on imbalanced data.</span>
- **Lỗi cần nhớ:** `fit` scaler hoặc gộp nhóm trên toàn bộ dữ liệu trước khi chia; `remainder="passthrough"` lặng lẽ giữ lại cột bị quên; báo accuracy mà không có mốc "luôn đoán lớp đa số".
   <br><span class="en">**Pitfalls:** fitting a scaler or grouping levels on all data before the split; `remainder="passthrough"` silently keeps forgotten columns; reporting accuracy without an "always the majority class" baseline.</span>
- **Bài tập nhỏ:** mở notebook trống, tự viết lại `CustomFeatureCreator` và `build_feature_pipeline()` theo mô tả trong tab A2, rồi kiểm tra ma trận ra đúng 37 cột như bài mẫu.
   <br><span class="en">**Small exercise:** in a blank notebook, rewrite `CustomFeatureCreator` and `build_feature_pipeline()` from the description in tab A2, then check that the matrix has the same 37 columns as the solution.</span>
- **Đọc thêm:** Géron chương 2 phần "Prepare the Data" (ColumnTransformer, Pipeline); chương 3 (precision, recall, PR curve); StatQuest chương 6 (Logistic Regression), 10 (Decision Trees).
   <br><span class="en">**Further reading:** Géron chapter 2, "Prepare the Data" (ColumnTransformer, Pipeline); chapter 3 (precision, recall, PR curve); StatQuest chapters 6 (Logistic Regression) and 10 (Decision Trees).</span>

### WK3 — So sánh model, XGBoost, mất cân bằng - <span class="en">WK3 — Model Comparison, XGBoost, Imbalance</span>

Mở: [[3-WK3-modelling/index|trang tuần WK3]] → [[wk3-modelling-imbalance-deep-learning]] → [[auprc]], [[xgboost]], [[imbalanced-data-resampling]], [[hyperopt-tpe]], [[ctgan]] → tab L3 → tab A3 → [[wk3-quiz]].
<br><span class="en">Open: [[3-WK3-modelling/index|the WK3 week page]] → [[wk3-modelling-imbalance-deep-learning]] → [[auprc]], [[xgboost]], [[imbalanced-data-resampling]], [[hyperopt-tpe]], [[ctgan]] → tab L3 → tab A3 → [[wk3-quiz]].</span>

- **Ý chính:** đổi thước đo sang AUPRC, so 9 model trên cùng các fold, học sâu XGBoost, thử các cách xử lý mất cân bằng. Bài học lớn nhất: resample phải nằm TRONG từng fold.
   <br><span class="en">**Key idea:** switch the metric to AUPRC, compare 9 models on the same folds, study XGBoost in depth, try imbalance fixes. The biggest lesson: resampling must happen INSIDE each fold.</span>
- **Số cần nhớ:** SMOTE trước CV cho AUPRC 0.978 (ảo), đặt SMOTE trong Pipeline chỉ còn 0.383 (thật); XGBoost native 189 vòng đạt 0.4374 trên test.
   <br><span class="en">**Numbers to remember:** SMOTE before CV gives AUPRC 0.978 (inflated); SMOTE inside the Pipeline gives 0.383 (real); native XGBoost with 189 rounds scores 0.4374 on test.</span>
- **Lỗi cần nhớ:** resample toàn bộ train rồi mới CV; lớp ra `tanh` với `categorical_crossentropy` cho loss NaN (bài nhị phân dùng 1 nơ-ron sigmoid); theo dõi tập train trong `xgb.train` nên early stopping không bao giờ dừng.
   <br><span class="en">**Pitfalls:** resampling all of train before CV; a `tanh` output with `categorical_crossentropy` gives NaN loss (binary tasks use one sigmoid neuron); monitoring the training set in `xgb.train`, so early stopping never fires.</span>
- **Bài tập nhỏ:** trên Bank Marketing, đo AUPRC của SMOTE theo hai cách (resample trước CV, và trong `imblearn` Pipeline) rồi viết 3 câu giải thích vì sao hai số chênh nhau.
   <br><span class="en">**Small exercise:** on Bank Marketing, measure SMOTE's AUPRC two ways (resample before CV, and inside an `imblearn` Pipeline), then write 3 sentences on why the two numbers differ.</span>
- **Đọc thêm:** Géron chương 7 (Ensemble Learning, boosting), chương 10–11 (Keras); StatQuest chương 2 (Cross Validation), 8 (Assessing Model Performance), 12 (Neural Networks).
   <br><span class="en">**Further reading:** Géron chapter 7 (Ensemble Learning, boosting), chapters 10–11 (Keras); StatQuest chapters 2 (Cross Validation), 8 (Assessing Model Performance), 12 (Neural Networks).</span>

### WK4 — Chọn model, giải thích, công bằng, triển khai - <span class="en">WK4 — Selection, Explainability, Fairness, Deployment</span>

Mở: [[4-WK4-danh-gia-trien-khai/index|trang tuần WK4]] → [[wk4-model-selection-explainability-fairness-deployment]] → [[pca-tsne-dimensionality-reduction]], [[kmeans-dbscan-clustering]], [[anomaly-detection]], [[shap]], [[fairlearn]] → tab L4 → tab A4 → [[wk4-quiz]].
<br><span class="en">Open: [[4-WK4-danh-gia-trien-khai/index|the WK4 week page]] → [[wk4-model-selection-explainability-fairness-deployment]] → [[pca-tsne-dimensionality-reduction]], [[kmeans-dbscan-clustering]], [[anomaly-detection]], [[shap]], [[fairlearn]] → tab L4 → tab A4 → [[wk4-quiz]].</span>

- **Ý chính:** con số tốt nhất có thật không, model dựa vào đâu, có công bằng không, và dùng nó thế nào. Đây là chỗ bài học của WK3 lộ ra: CV trên dữ liệu đã resample không phản ánh hiệu năng thật.
   <br><span class="en">**Key idea:** is the best number real, what drives the model, is it fair, and how is it used. This is where WK3's lesson shows: CV on resampled data does not reflect real performance.</span>
- **Số cần nhớ:** bài giảng: XGBoost + CTGAN có CV 0.9639 nhưng test 0.7951, thấp hơn 0.8024 khi không resample; thực hành: Pipeline triển khai đạt 0.4378 trên test, chênh lệch TPR theo nhóm tuổi giảm từ 0.453 xuống 0.091.
   <br><span class="en">**Numbers to remember:** lecture: XGBoost + CTGAN has CV 0.9639 but test 0.7951, below 0.8024 without resampling; practice: the deployed Pipeline scores 0.4378 on test, and the TPR gap across age groups falls from 0.453 to 0.091.</span>
- **Lỗi cần nhớ:** `max(results, key=lambda x: x[1])` trên dict chọn theo ký tự thứ hai của tên model; đo SHAP và fairness trên dữ liệu train đã resample; lưu model mà không kèm bước tạo feature.
   <br><span class="en">**Pitfalls:** `max(results, key=lambda x: x[1])` on a dict picks by the second character of the model name; measuring SHAP and fairness on resampled training data; saving the model without the feature step.</span>
- **Bài tập nhỏ:** lưu Pipeline bằng `joblib`, mở một notebook MỚI, nạp lại và dự đoán cho một khách hàng tự nhập; rồi tính TPR theo nhóm tuổi bằng `MetricFrame` trên tập test.
   <br><span class="en">**Small exercise:** save the Pipeline with `joblib`, open a NEW notebook, load it and predict for one customer you type in; then compute TPR by age group with `MetricFrame` on the test set.</span>
- **Đọc thêm:** Géron chương 8 (Dimensionality Reduction), chương 9 (Unsupervised Learning: K-Means, DBSCAN, anomaly detection).
   <br><span class="en">**Further reading:** Géron chapter 8 (Dimensionality Reduction), chapter 9 (Unsupervised Learning: K-Means, DBSCAN, anomaly detection).</span>

## Giai đoạn 3 — Ôn xuyên tuần - <span class="en">Stage 3 — Review across weeks</span>

Mục tiêu: thấy 4 tuần là MỘT quy trình, không phải 4 bài rời.
<br><span class="en">Goal: see the 4 weeks as ONE workflow, not 4 separate lessons.</span>

1. Đọc tab Tổng hợp: bản đồ CRISP-DM và 4 sợi chỉ (thước đo, rò rỉ, mất cân bằng, họ model).
   <br><span class="en">Read the Synthesis tab: the CRISP-DM map and the 4 threads (metric, leakage, imbalance, model families).</span>
2. Đọc `practice/Practices.ipynb` từ đầu tới cuối như một bài liền mạch (mở song song tab WK1–4 · Thực hành, nơi giải thích từng ô của file gộp theo đúng thứ tự), ghi ra giấy mỗi tuần nhận gì từ tuần trước và giao gì cho tuần sau.
   <br><span class="en">Read `practice/Practices.ipynb` top to bottom as one piece (with the WK1–4 · Practice tab open, which explains every cell of the combined file in order); note on paper what each week receives from the previous one and hands to the next.</span>
3. Làm [[cumulative-quiz]] và toàn bộ tab Tự kiểm tra, không mở đáp án trước.
   <br><span class="en">Do [[cumulative-quiz]] and the whole Self-test tab without opening answers first.</span>
4. Tự vẽ lại sơ đồ 4 tuần (WK1 danh sách vấn đề → WK2 Pipeline → WK3 model ứng viên → WK4 model triển khai) mà không nhìn tài liệu.
   <br><span class="en">Redraw the 4-week diagram (WK1 issue list → WK2 Pipeline → WK3 candidate models → WK4 deployed model) without looking.</span>

> [!tip]
> Xong giai đoạn 3 khi anh trả lời được không cần tra: "vì sao CV 0.97 mà test chỉ 0.38?", "vì sao lưu cả Pipeline chứ không chỉ model?", "khi nào accuracy là thước đo tệ?".
> <br><span class="en">Stage 3 is done when you can answer without looking: "why is CV 0.97 but test only 0.38?", "why save the whole Pipeline and not just the model?", "when is accuracy a bad metric?".</span>

## Giai đoạn 4 — Tự làm lại với dataset mới - <span class="en">Stage 4 — Redo on a new dataset</span>

Mở tab "Làm lại từ đầu" và làm theo thứ tự trong đó. Tab có tiêu chí chọn dataset, khung Setup giống Cô, việc cần làm, đoạn code khung và **Sản phẩm** của từng tuần.
<br><span class="en">Open the "Start from scratch" tab and follow its order. It has the dataset criteria, her Setup frame, the tasks, skeleton code and the **Deliverable** for each week.</span>

| Tuần<br><span class="en">Week</span> | Sản phẩm phải có<br><span class="en">Deliverable</span> | Tự đối chiếu với<br><span class="en">Check against</span> |
|---|---|---|
| WK1 | `wk1.ipynb`: mô tả, khám phá, danh sách việc cho WK2<br><span class="en">`wk1.ipynb`: description, exploration, the to-do list for WK2</span> | tab A1 |
| WK2 | `wk2.ipynb`: 4 hàm trong Load All Functions, Pipeline, model nền có mốc Dummy<br><span class="en">`wk2.ipynb`: the 4 functions in Load All Functions, the Pipeline, baselines with a Dummy floor</span> | tab A2 |
| WK3 | `wk3.ipynb`: so sánh model bằng AUPRC, resample trong Pipeline, bảng kết quả test<br><span class="en">`wk3.ipynb`: model comparison by AUPRC, resampling inside the Pipeline, the test results table</span> | tab A3 |
| WK4 | `wk4.ipynb`: lưới model, SHAP, fairness trên test, Pipeline đã lưu; `app.py` nếu muốn<br><span class="en">`wk4.ipynb`: model grid, SHAP, fairness on test, the saved Pipeline; `app.py` optionally</span> | tab A4 |

- Mỗi tuần một notebook, mỗi notebook tự chạy được ("Restart & Run All") và nộp riêng được.
   <br><span class="en">One notebook per week, each running on its own ("Restart & Run All") and submittable alone.</span>
- Viết code trước, chỉ mở bài mẫu (tab A) khi bí quá 20 phút, và ghi lại chỗ bí để ôn.
   <br><span class="en">Write the code first; open the solution (tab A) only after being stuck for 20 minutes, and note where you got stuck.</span>
- Trước khi coi là xong, đi hết "Danh sách kiểm tra cuối" ở cuối tab "Làm lại từ đầu".
   <br><span class="en">Before calling it done, go through the "Final checklist" at the end of the "Start from scratch" tab.</span>

## Khi bí thì xem ở đâu - <span class="en">Where to look when stuck</span>

| Gặp chuyện gì<br><span class="en">Problem</span> | Xem ở đâu<br><span class="en">Where to look</span> |
|---|---|
| Không hiểu một khái niệm<br><span class="en">A concept is unclear</span> | trang concept trên wiki (link trong trang tuần), rồi chương sách tương ứng<br><span class="en">the concept page on the wiki (linked from the week page), then the matching book chapter</span> |
| Không hiểu một dòng code<br><span class="en">A line of code is unclear</span> | tab L/A, mục giải thích từng dòng ở cuối tab<br><span class="en">tabs L/A, the line-by-line walkthrough at the end of the tab</span> |
| Code lỗi do phiên bản thư viện<br><span class="en">Code fails because of a library version</span> | tab Tổng hợp, mục lỗi phiên bản thư viện<br><span class="en">the Synthesis tab, the library-version errors section</span> |
| Số của mình khác bài mẫu<br><span class="en">My numbers differ from the solution</span> | kiểm tra `random_state`, cách chia train/test, và resample có nằm trong Pipeline không<br><span class="en">check `random_state`, the train/test split, and whether resampling sits inside the Pipeline</span> |
| CV cao bất thường (> 0.9)<br><span class="en">CV is suspiciously high (> 0.9)</span> | gần như chắc chắn là rò rỉ: xem sợi chỉ "rò rỉ" ở tab Tổng hợp<br><span class="en">almost certainly leakage: see the "leakage" thread in the Synthesis tab</span> |

## Sách đọc kèm - <span class="en">Companion reading</span>

| Chủ đề<br><span class="en">Topic</span> | Géron, Hands-On ML (2nd ed.) | StatQuest Illustrated Guide |
|---|---|---|
| Quy trình một dự án ML<br><span class="en">An ML project end to end</span> | ch. 2 | ch. 1 |
| Thước đo phân loại, PR curve<br><span class="en">Classification metrics, PR curve</span> | ch. 3 | ch. 8 |
| Logistic Regression | ch. 4 | ch. 6 |
| Cây quyết định, Random Forest, boosting<br><span class="en">Decision trees, Random Forest, boosting</span> | ch. 6–7 | ch. 10 |
| Kiểm định chéo (cross-validation)<br><span class="en">Cross-validation</span> | ch. 2 | ch. 2 |
| Mạng nơ-ron với Keras<br><span class="en">Neural networks with Keras</span> | ch. 10–11 | ch. 12 |
| Giảm chiều, học không giám sát<br><span class="en">Dimensionality reduction, unsupervised learning</span> | ch. 8–9 | — |

> [!note]
> Sách chỉ để đọc thêm khi một khái niệm chưa rõ; bài giảng và bài thực hành vẫn là phần chính.
> <br><span class="en">The books are extra reading for when a concept is unclear; the lectures and practice stay the core.</span>

Liên kết wiki: [[overview]], [[5-tong-hop/index|Tổng hợp]], [[6-lam-lai-tu-dau/index|Làm lại từ đầu]].
<br><span class="en">Wiki links: [[overview]], [[5-tong-hop/index|Synthesis]], [[6-lam-lai-tu-dau/index|Start from scratch]].</span>

[[overview|Trang chủ]] · [[1-WK1-hieu-du-lieu/index|WK1 →]]
