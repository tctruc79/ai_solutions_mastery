---
type: guide
title: "Học từng buổi — 15 buổi tới lúc gửi Cô chấm thử"
tags: [guide]
created: 2026-12-09
updated: 2026-12-09
status: complete
source_file: "artifact/content/00b-plan.txt"
---

Lịch học cụ thể từ buổi chuẩn bị tới lúc gửi Cô chấm thử `Practices.ipynb`: mỗi buổi mở gì, đọc mục nào, chạy file nào, và thế nào là xong. Tab A–Z cho khung và lý do; tab này cho việc phải làm, theo đúng thứ tự.
<br><span class="en">A concrete schedule from the set-up session to sending her `Practices.ipynb` for an informal review: what to open each session, which sections to read, which file to run, and what "done" looks like. The A–Z tab gives the frame and the reasons; this tab gives the work, in order.</span>

## Dùng tab này thế nào - <span class="en">How to use this tab</span>

Mười lăm buổi, đi lần lượt từ trên xuống. Một buổi khoảng 2–3 giờ (gợi ý, nhanh chậm tùy anh); buổi nào chưa đạt dòng "Xong khi" thì học lại buổi đó trước khi sang buổi sau.
<br><span class="en">Fifteen sessions, taken in order from the top. A session is about 2–3 hours (a suggestion; go at your own pace); if a session's "Done when" line is not met, repeat it before moving on.</span>

| | |
|---|---|
| **15** | buổi, từ chuẩn bị tới gửi bài<br><span class="en">sessions, from set-up to submission</span> |
| **4** | tuần, mỗi tuần học bài giảng và thực hành song song<br><span class="en">weeks, lecture and practice studied side by side</span> |
| **1** | file gửi Cô: `practice/Practices.ipynb`<br><span class="en">file for her: `practice/Practices.ipynb`</span> |

**→** Buổi 0 Chuẩn bị · Set up → Buổi 1–2 WK1 → Buổi 3–4 WK2 → Buổi 5–7 WK3 → Buổi 8–11 WK4 → Buổi 12–13 Ôn · Review → Buổi 14 Gửi Cô · Submit

| Buổi<br><span class="en">Session</span> | Nội dung<br><span class="en">Content</span> | Xong khi<br><span class="en">Done when</span> |
|---|---|---|
| 0 | Chuẩn bị máy và tài liệu<br><span class="en">Set up the machine and materials</span> | `wk1.ipynb` chạy không lỗi<br><span class="en">`wk1.ipynb` runs without errors</span> |
| 1–2 | WK1 Hiểu dữ liệu<br><span class="en">WK1 Data Understanding</span> | quiz WK1 đúng khoảng 4/5, bài tập nhỏ chạy được<br><span class="en">WK1 quiz about 4 in 5, the small exercise runs</span> |
| 3–4 | WK2 Chuẩn bị dữ liệu, Pipeline, model nền<br><span class="en">WK2 Preparation, Pipeline, baselines</span> | tự viết lại Pipeline ra đúng 37 cột<br><span class="en">you rewrite the Pipeline and get 37 columns</span> |
| 5–7 | WK3 So sánh model, mất cân bằng<br><span class="en">WK3 Model comparison, imbalance</span> | giải thích được 0.978 và 0.379<br><span class="en">you can explain 0.978 vs 0.379</span> |
| 8–11 | WK4 Chọn, giải thích, công bằng, triển khai<br><span class="en">WK4 Selection, explainability, fairness, deployment</span> | nạp lại Pipeline đã lưu ở notebook mới và dự đoán được<br><span class="en">you reload the saved Pipeline in a new notebook and predict</span> |
| 12–13 | Ôn cả 4 tuần trên `Practices.ipynb`<br><span class="en">Review all 4 weeks on `Practices.ipynb`</span> | trả lời được 3 câu hỏi kiểm tra không cần tra<br><span class="en">you answer the 3 check questions without looking</span> |
| 14 | Kiểm tra lần cuối và gửi Cô<br><span class="en">Final check and send it to her</span> | đi hết danh sách kiểm tra<br><span class="en">every checklist item is ticked</span> |

## Một buổi học diễn ra thế nào - <span class="en">What one session looks like</span>

1. Đọc phần lý thuyết của buổi trên wiki trước, bằng lời, chưa nhìn code.
   <br><span class="en">Read the session's theory on the wiki first, in words, before any code.</span>
2. Mở tab Bài giảng của tuần, đọc **một mục** (bảng "Từng bước làm gì" ở đầu tab cho biết mục đó làm gì), mở song song đúng đoạn đó trong `lectures/Lectures.ipynb`.
   <br><span class="en">Open the week's Lecture tab and read **one section** (the "What each step does" table at the top says what it does), with the same stretch of `lectures/Lectures.ipynb` open alongside.</span>
3. Bấm "Thực hành" trên thanh trên: tab nhảy sang đúng mục đó bên bài thực hành. Đọc, chạy các ô tương ứng trong `practice/wk{n}.ipynb`, so hai bên làm giống và khác gì.
   <br><span class="en">Press "Practice" in the top bar: the tab jumps to the same section of the practice. Read it, run the matching cells in `practice/wk{n}.ipynb`, and compare what the two sides do alike and differently.</span>
4. Bấm "Bài giảng" để quay lại, sang mục tiếp theo. Lặp tới hết các mục của buổi.
   <br><span class="en">Press "Lecture" to go back and move to the next section. Repeat until the session's sections are done.</span>
5. Cuối buổi viết 3 dòng vào sổ ghi chép (xem mục cuối tab).
   <br><span class="en">End the session with 3 lines in your notes (see the last section of this tab).</span>

> [!note]
> `lectures/Lectures.ipynb` chỉ để ĐỌC: output đã có sẵn, chạy lại mất hơn một giờ và cần thêm môi trường phụ cho CTGAN. Notebook thực hành `practice/wk{n}.ipynb` thì nên chạy: mỗi tuần chỉ vài phút.
> <br><span class="en">`lectures/Lectures.ipynb` is for READING: the outputs are already there, and a rerun takes over an hour and needs a side environment for CTGAN. The practice notebooks `practice/wk{n}.ipynb` are worth running: a few minutes per week.</span>

## Buổi 0 — Chuẩn bị - <span class="en">Session 0 — Set up</span>

1. Đọc mục "Bức tranh toàn cảnh một dự án" ở tab A–Z (khoảng 15 phút): 6 giai đoạn của một dự án và tuần nào làm giai đoạn nào.
   <br><span class="en">Read "The big picture of a project" in the A–Z tab (about 15 minutes): the 6 phases of a project and which week does which.</span>
2. Mở [[overview]] (trang chủ wiki) và tab WK1 của artifact này.
   <br><span class="en">Open [[overview]] (the wiki home page) and this artifact's WK1 tab.</span>
3. `conda activate AIDS_Maryam_Miradi`, mở JupyterLab trong thư mục `practice/`, mở `wk1.ipynb`, chọn Kernel → Restart & Run All.
   <br><span class="en">`conda activate AIDS_Maryam_Miradi`, start JupyterLab in `practice/`, open `wk1.ipynb`, then Kernel → Restart & Run All.</span>
4. Mở `lectures/Lectures.ipynb` và ô đầu tiên của nó: mục lục 4 tuần và danh sách các chỗ đã vá.
   <br><span class="en">Open `lectures/Lectures.ipynb` and its first cell: the 4-week contents and the list of patched spots.</span>
5. Tạo một file ghi chép trống (giấy hay file đều được).
   <br><span class="en">Start an empty notes file (paper or a file).</span>

> [!tip]
> Xong khi: `wk1.ipynb` chạy hết không lỗi, và anh mở được trang chủ wiki, tab WK1, `Lectures.ipynb`.
> <br><span class="en">Done when: `wk1.ipynb` runs to the end without errors, and the wiki home page, the WK1 tab and `Lectures.ipynb` all open.</span>

## WK1 — Buổi 1–2: Hiểu dữ liệu - <span class="en">WK1 — Sessions 1–2: Data Understanding</span>

Trong `Lectures.ipynb`: ô 2–98. Trong `Practices.ipynb`: ô 4–62.
<br><span class="en">In `Lectures.ipynb`: cells 2–98. In `Practices.ipynb`: cells 4–62.</span>

### Buổi 1 — Setup, thu thập, mô tả - <span class="en">Session 1 — Setup, collect, describe</span>

1. Lý thuyết: [[1-WK1-hieu-du-lieu/index|trang tuần WK1]] (khung và bảng từng bước) → [[wk1-data-understanding]] → [[crisp-dm]].
   <br><span class="en">Theory: [[1-WK1-hieu-du-lieu/index|the WK1 week page]] (frame and step table) → [[wk1-data-understanding]] → [[crisp-dm]].</span>
2. Bài giảng ↔ thực hành, theo mục: Setup and Installation → 1. Thu thập dữ liệu ban đầu → 2. Mô tả dữ liệu.
   <br><span class="en">Lecture ↔ practice, section by section: Setup and Installation → 1. Collect Initial Data → 2. Describe Data.</span>
3. Chú ý: nhãn `>50K.` và `>50K` phải gộp trước khi tạo cột 0/1; UCI Adult 48,842 dòng, 23.9% dương; Bank Marketing 45,211 dòng, 11.7% dương.
   <br><span class="en">Watch for: labels `>50K.` and `>50K` must be merged before the 0/1 column; UCI Adult has 48,842 rows, 23.9% positive; Bank Marketing 45,211 rows, 11.7% positive.</span>

### Buổi 2 — Khám phá, kiểm tra chất lượng, tự kiểm tra - <span class="en">Session 2 — Explore, verify quality, self-test</span>

1. Lý thuyết: [[point-biserial-correlation]], [[network-graph-categorical-eda]].
   <br><span class="en">Theory: [[point-biserial-correlation]], [[network-graph-categorical-eda]].</span>
2. Bài giảng ↔ thực hành: 3. Khám phá dữ liệu → 4. Kiểm tra chất lượng dữ liệu.
   <br><span class="en">Lecture ↔ practice: 3. Explore Data → 4. Verify Data Quality.</span>
3. Mở [[wk1-practice]], đọc lại feedback của Cô cho bài WK1 (92/100): mục kiểm tra chất lượng bị trừ nhiều nhất (82%) vì 2 lỗi đổi tên cột ghi đè dữ liệu. Tìm trong `wk1.ipynb` chỗ đã làm đúng.
   <br><span class="en">Open [[wk1-practice]] and reread her feedback on WK1 (92/100): data-quality verification lost the most (82%) for 2 rename bugs that overwrote data. Find where `wk1.ipynb` now does it right.</span>
4. Đọc "Lỗi thường gặp" ở cả hai tab, làm [[wk1-quiz]] không mở đáp án.
   <br><span class="en">Read "Common mistakes" in both tabs, then do [[wk1-quiz]] without opening the answers.</span>
5. Bài tập nhỏ (notebook trống, không nhìn bài mẫu): tỉ lệ dương, số giá trị `unknown` mỗi cột, point-biserial của mọi cột số với nhãn, và 5 việc cần làm cho WK2.
   <br><span class="en">Small exercise (blank notebook, no peeking): positive rate, `unknown` count per column, point-biserial of every numeric column with the label, and 5 to-dos for WK2.</span>

> [!tip]
> Xong WK1 khi: nói được vì sao `duration` phải bỏ, vì sao `pdays = -1` là dữ liệu thiếu ngụy trang, và vì sao `day_of_week` thật ra là ngày trong tháng.
> <br><span class="en">WK1 is done when you can say why `duration` must go, why `pdays = -1` is disguised missing data, and why `day_of_week` is really the day of the month.</span>

## WK2 — Buổi 3–4: Chuẩn bị dữ liệu, Pipeline, model nền - <span class="en">WK2 — Sessions 3–4: Preparation, Pipeline, baselines</span>

Trong `Lectures.ipynb`: ô 100–247. Trong `Practices.ipynb`: ô 64–159.
<br><span class="en">In `Lectures.ipynb`: cells 100–247. In `Practices.ipynb`: cells 64–159.</span>

### Buổi 3 — Chuẩn bị dữ liệu - <span class="en">Session 3 — Data preparation</span>

1. Lý thuyết: [[2-WK2-chuan-bi-du-lieu/index|trang tuần WK2]] → [[wk2-data-preparation-feature-engineering]] → [[hierarchical-clustering-categorical-grouping]].
   <br><span class="en">Theory: [[2-WK2-chuan-bi-du-lieu/index|the WK2 week page]] → [[wk2-data-preparation-feature-engineering]] → [[hierarchical-clustering-categorical-grouping]].</span>
2. Bài giảng ↔ thực hành: Setup → Hiểu dữ liệu tóm tắt → Chuẩn bị dữ liệu.
   <br><span class="en">Lecture ↔ practice: Setup → Data Understanding in Short → Data Preparation.</span>
3. Chú ý: chia train/test TRƯỚC khi phân tích kỹ; mọi quyết định cho từng cột lấy từ danh sách việc của WK1.
   <br><span class="en">Watch for: split train/test BEFORE any deeper analysis; every per-column decision comes from WK1's to-do list.</span>

### Buổi 4 — Feature Engineering, Modelling, tự kiểm tra - <span class="en">Session 4 — Feature engineering, modelling, self-test</span>

1. Lý thuyết: [[sklearn-column-transformer-pipeline]], [[random-forest]], [[logistic-regression]].
   <br><span class="en">Theory: [[sklearn-column-transformer-pipeline]], [[random-forest]], [[logistic-regression]].</span>
2. Bài giảng ↔ thực hành: Feature Engineering → Modelling → Tuần sau.
   <br><span class="en">Lecture ↔ practice: Feature Engineering → Modelling → Next week.</span>
3. Đọc kỹ `CustomFeatureCreator` và `build_feature_pipeline()` trong tab Thực hành WK2: hai hàm này được dùng lại nguyên vẹn ở WK3–WK4.
   <br><span class="en">Study `CustomFeatureCreator` and `build_feature_pipeline()` in the WK2 Practice tab: both are reused unchanged in WK3–WK4.</span>
4. "Lỗi thường gặp" ở cả hai tab → [[wk2-quiz]].
   <br><span class="en">"Common mistakes" in both tabs → [[wk2-quiz]].</span>
5. Bài tập nhỏ: notebook trống, tự viết lại `CustomFeatureCreator` và `build_feature_pipeline()`, kiểm tra ma trận ra đúng 37 cột.
   <br><span class="en">Small exercise: in a blank notebook, rewrite `CustomFeatureCreator` and `build_feature_pipeline()` and check the matrix has exactly 37 columns.</span>

> [!tip]
> Xong WK2 khi: giải thích được vì sao luôn đoán "no" đã có accuracy 88% mà AUPRC chỉ 0.117, và vì sao Pipeline chỉ được `fit` trên train.
> <br><span class="en">WK2 is done when you can explain why always guessing "no" scores 88% accuracy yet only 0.117 AUPRC, and why the Pipeline may only be `fit` on train.</span>

## WK3 — Buổi 5–7: So sánh model, mất cân bằng - <span class="en">WK3 — Sessions 5–7: Model comparison, imbalance</span>

Trong `Lectures.ipynb`: ô 249–301. Trong `Practices.ipynb`: ô 161–235.
<br><span class="en">In `Lectures.ipynb`: cells 249–301. In `Practices.ipynb`: cells 161–235.</span>

### Buổi 5 — Thước đo mới, 9 model - <span class="en">Session 5 — A new metric, 9 models</span>

1. Lý thuyết: [[3-WK3-modelling/index|trang tuần WK3]] → [[wk3-modelling-imbalance-deep-learning]] → [[auprc]].
   <br><span class="en">Theory: [[3-WK3-modelling/index|the WK3 week page]] → [[wk3-modelling-imbalance-deep-learning]] → [[auprc]].</span>
2. Bài giảng ↔ thực hành: Setup → Feature Engineering → Modelling Part I.
   <br><span class="en">Lecture ↔ practice: Setup → Feature Engineering → Modelling Part I.</span>
3. Chú ý: vì sao đổi từ accuracy sang AUPRC khi lớp dương hiếm.
   <br><span class="en">Watch for: why the metric moves from accuracy to AUPRC when positives are rare.</span>

### Buổi 6 — XGBoost và xử lý mất cân bằng - <span class="en">Session 6 — XGBoost and imbalance handling</span>

1. Lý thuyết: [[xgboost]], [[imbalanced-data-resampling]].
   <br><span class="en">Theory: [[xgboost]], [[imbalanced-data-resampling]].</span>
2. Bài giảng ↔ thực hành: nửa đầu Modelling Part II (9 model, XGBoost API gốc với early stopping, SMOTE/ADASYN/undersampling).
   <br><span class="en">Lecture ↔ practice: the first half of Modelling Part II (9 models, native XGBoost with early stopping, SMOTE/ADASYN/undersampling).</span>
3. Trọng tâm cả môn: SMOTE làm trước CV cho AUPRC 0.978 (ảo), đặt trong Pipeline chỉ còn 0.379 (thật).
   <br><span class="en">The key lesson of the course: SMOTE before CV gives AUPRC 0.978 (illusory); inside the Pipeline it is 0.379 (real).</span>

### Buổi 7 — Hyperopt, Keras, CTGAN, tự kiểm tra - <span class="en">Session 7 — Hyperopt, Keras, CTGAN, self-test</span>

1. Lý thuyết: [[hyperopt-tpe]], [[ctgan]].
   <br><span class="en">Theory: [[hyperopt-tpe]], [[ctgan]].</span>
2. Bài giảng ↔ thực hành: nửa sau Modelling Part II (Hyperopt, MLP bằng Keras, CTGAN); phần CTGAN và Hyperopt của Cô chạy rất lâu, chỉ đọc output.
   <br><span class="en">Lecture ↔ practice: the second half of Modelling Part II (Hyperopt, a Keras MLP, CTGAN); her CTGAN and Hyperopt parts run for a long time, so read the outputs only.</span>
3. Chú ý: lớp ra `tanh` với `categorical_crossentropy` cho loss NaN ở bài giảng; bài nhị phân dùng 1 nơ-ron sigmoid.
   <br><span class="en">Watch for: a `tanh` output with `categorical_crossentropy` gives a NaN loss in the lecture; a binary task uses one sigmoid neuron.</span>
4. "Lỗi thường gặp" → [[wk3-quiz]].
   <br><span class="en">"Common mistakes" → [[wk3-quiz]].</span>
5. Bài tập nhỏ: trên Bank Marketing, đo AUPRC của SMOTE theo hai cách (resample trước CV, và trong `imblearn` Pipeline), viết 3 câu giải thích vì sao hai số chênh nhau.
   <br><span class="en">Small exercise: on Bank Marketing, measure SMOTE's AUPRC both ways (resample before CV, and inside an `imblearn` Pipeline) and write 3 sentences on why the numbers differ.</span>

> [!tip]
> Xong WK3 khi: giải thích được bằng lời vì sao resample phải nằm TRONG từng fold.
> <br><span class="en">WK3 is done when you can explain in words why resampling must happen INSIDE each fold.</span>

## WK4 — Buổi 8–11: Chọn, giải thích, công bằng, triển khai - <span class="en">WK4 — Sessions 8–11: Selection, explainability, fairness, deployment</span>

Tuần dài nhất. Trong `Lectures.ipynb`: ô 303–459. Trong `Practices.ipynb`: ô 237–376.
<br><span class="en">The longest week. In `Lectures.ipynb`: cells 303–459. In `Practices.ipynb`: cells 237–376.</span>

### Buổi 8 — Ôn WK3 và lưới model × chiến lược - <span class="en">Session 8 — WK3 recap and the model × strategy grid</span>

1. Lý thuyết: [[4-WK4-danh-gia-trien-khai/index|trang tuần WK4]] → [[wk4-model-selection-explainability-fairness-deployment]].
   <br><span class="en">Theory: [[4-WK4-danh-gia-trien-khai/index|the WK4 week page]] → [[wk4-model-selection-explainability-fairness-deployment]].</span>
2. Bài giảng ↔ thực hành: Setup → Feature Engineering → Modelling Part I–II (ôn nhanh) → Modelling Part III.
   <br><span class="en">Lecture ↔ practice: Setup → Feature Engineering → Modelling Part I–II (quick recap) → Modelling Part III.</span>
3. Chú ý: CV trên dữ liệu đã resample không phản ánh hiệu năng thật; luôn kiểm lại trên tập test.
   <br><span class="en">Watch for: CV on resampled data does not reflect real performance; always re-check on the test set.</span>

### Buổi 9 — Học không giám sát - <span class="en">Session 9 — Unsupervised learning</span>

1. Lý thuyết: [[pca-tsne-dimensionality-reduction]], [[kmeans-dbscan-clustering]], [[anomaly-detection]].
   <br><span class="en">Theory: [[pca-tsne-dimensionality-reduction]], [[kmeans-dbscan-clustering]], [[anomaly-detection]].</span>
2. Bài giảng ↔ thực hành: Modelling Part IV.
   <br><span class="en">Lecture ↔ practice: Modelling Part IV.</span>

### Buổi 10 — Giải thích và công bằng - <span class="en">Session 10 — Explainability and fairness</span>

1. Lý thuyết: [[shap]], [[fairlearn]].
   <br><span class="en">Theory: [[shap]], [[fairlearn]].</span>
2. Bài giảng ↔ thực hành: AI Explainability → AI Fairness.
   <br><span class="en">Lecture ↔ practice: AI Explainability → AI Fairness.</span>
3. Chú ý: đo SHAP và fairness trên tập TEST, không trên train đã resample; bài thực hành giảm chênh lệch TPR theo nhóm tuổi của model triển khai từ 0.458 xuống 0.031 bằng ThresholdOptimizer (học trên xác suất out-of-fold).
   <br><span class="en">Watch for: measure SHAP and fairness on the TEST set, not on resampled train; the practice cuts the deployed model's TPR gap across age groups from 0.458 to 0.031 with ThresholdOptimizer (learned on out-of-fold probabilities).</span>

### Buổi 11 — Triển khai, tự kiểm tra - <span class="en">Session 11 — Deployment, self-test</span>

1. Bài giảng ↔ thực hành: Deployment Pipeline. Model triển khai là tổ hợp thắng CV của lưới 9 × 6 (Extra Trees + ORIGINAL), tune xong đạt AUPRC 0.424 trên test, dùng ngưỡng 0.18 chọn trên dự đoán out-of-fold.
   <br><span class="en">Lecture ↔ practice: Deployment Pipeline. The deployed model is the CV winner of the 9 × 6 grid (Extra Trees + ORIGINAL); tuned, it scores AUPRC 0.424 on test with a 0.18 threshold chosen on out-of-fold predictions.</span>
2. Chạy thử app: `cd practice && streamlit run app.py` (cần chạy `wk4.ipynb` trước để có thư mục `models/`).
   <br><span class="en">Try the app: `cd practice && streamlit run app.py` (run `wk4.ipynb` first so `models/` exists).</span>
3. "Lỗi thường gặp" → [[wk4-quiz]].
   <br><span class="en">"Common mistakes" → [[wk4-quiz]].</span>
4. Bài tập nhỏ: lưu Pipeline bằng `joblib`, mở một notebook MỚI, nạp lại và dự đoán cho một khách hàng tự nhập; tính TPR theo nhóm tuổi bằng `MetricFrame` trên tập test.
   <br><span class="en">Small exercise: save the Pipeline with `joblib`, open a NEW notebook, reload it and predict for a customer you type in; compute TPR by age group with `MetricFrame` on the test set.</span>

> [!tip]
> Xong WK4 khi: nói được vì sao phải lưu cả Pipeline (gồm bước tạo feature) chứ không chỉ model.
> <br><span class="en">WK4 is done when you can say why the whole Pipeline (with the feature step) is saved, not just the model.</span>

## Buổi 12–13 — Ôn cả 4 tuần trên file gộp - <span class="en">Sessions 12–13 — Review all 4 weeks on the combined file</span>

### Buổi 12 — Tuần 1–2 trong `Practices.ipynb` - <span class="en">Session 12 — Weeks 1–2 in `Practices.ipynb`</span>

1. Đọc tab Tổng hợp: bản đồ CRISP-DM và 4 sợi chỉ (thước đo, rò rỉ, mất cân bằng, họ model).
   <br><span class="en">Read the Synthesis tab: the CRISP-DM map and the 4 threads (metric, leakage, imbalance, model families).</span>
2. Mở `practice/Practices.ipynb` và tab WK1–4 · Thực hành song song; đọc ô 0 (mục lục), rồi Week 1 và Week 2 như một bài liền mạch. Đây là file sẽ gửi Cô, nên phải quen nó nhất.
   <br><span class="en">Open `practice/Practices.ipynb` with the WK1–4 · Practice tab alongside; read cell 0 (the contents), then Week 1 and Week 2 as one continuous piece. This is the file going to her, so know it best.</span>
3. Ghi ra giấy: WK1 giao gì cho WK2, WK2 giao gì cho WK3.
   <br><span class="en">Write down: what WK1 hands to WK2, and what WK2 hands to WK3.</span>

### Buổi 13 — Tuần 3–4 và tự kiểm tra tổng hợp - <span class="en">Session 13 — Weeks 3–4 and the cumulative self-test</span>

1. Đọc tiếp Week 3 và Week 4 của `Practices.ipynb`.
   <br><span class="en">Read on through Week 3 and Week 4 of `Practices.ipynb`.</span>
2. Làm [[cumulative-quiz]] và toàn bộ tab Tự kiểm tra, không mở đáp án trước.
   <br><span class="en">Do [[cumulative-quiz]] and the whole Self-test tab without opening the answers first.</span>
3. Tự vẽ lại sơ đồ 4 tuần (WK1 danh sách vấn đề → WK2 Pipeline → WK3 model ứng viên → WK4 model triển khai) mà không nhìn tài liệu.
   <br><span class="en">Redraw the 4-week map (WK1 issue list → WK2 Pipeline → WK3 candidate models → WK4 deployed model) without looking.</span>

> [!tip]
> Xong khi trả lời được không cần tra: "vì sao CV 0.97 mà test chỉ 0.38?", "vì sao lưu cả Pipeline chứ không chỉ model?", "khi nào accuracy là thước đo tệ?".
> <br><span class="en">Done when you can answer without looking: "why is CV 0.97 but test only 0.38?", "why save the whole Pipeline, not just the model?", "when is accuracy a bad metric?".</span>

## Buổi 14 — Trước khi gửi Cô chấm thử - <span class="en">Session 14 — Before sending it for her review</span>

1. Chạy `practice/Practices.ipynb` bằng Kernel → Restart & Run All bằng kernel "Python (AIDS + CTGAN)" trên máy anh (khoảng 22 phút, cắm sạc để máy không ngủ); không ô nào lỗi.
   <br><span class="en">Run `practice/Practices.ipynb` with Kernel → Restart & Run All with the "Python (AIDS + CTGAN)" kernel on your machine (about 22 minutes; keep it plugged in so it does not sleep); no cell may fail.</span>
2. Đọc ô 0 và 4 ô "Grader's note": Cô sẽ đọc những ô này đầu tiên, nên anh phải nói lại được mỗi ô ghi gì.
   <br><span class="en">Read cell 0 and the 4 "Grader's note" cells: she reads these first, so you should be able to restate each one.</span>
3. Chọn ngẫu nhiên 5 ô code, tự giải thích ô đó làm gì và vì sao; ô nào chưa nói được thì xem lại tab tuần tương ứng.
   <br><span class="en">Pick 5 code cells at random and explain what each does and why; for any you cannot, go back to that week's tab.</span>
4. Quyết định giữ hay bỏ phần tiếng Việt trong các ô nhận xét song ngữ (Cô đọc tiếng Anh).
   <br><span class="en">Decide whether to keep the Vietnamese half of the bilingual comment cells (she reads English).</span>
5. Chuẩn bị file gửi: chỉ `Practices.ipynb`; thêm `app.py` nếu muốn Cô chạy thử app.
   <br><span class="en">Prepare the files: just `Practices.ipynb`; add `app.py` if you want her to try the app.</span>
6. Email gửi Cô: nói rõ file gộp 4 tuần, chỉ phần Setup trùng được bỏ (ghi chú trong từng "Grader's note"), 4 file `wk1–wk4.ipynb` riêng vẫn có nếu Cô cần, và notebook được chỉnh sửa với sự hỗ trợ của AI.
   <br><span class="en">The email to her: say the file combines the 4 weeks, only duplicate Setup was left out (noted in each "Grader's note"), the separate `wk1–wk4.ipynb` files are available if she wants them, and the notebooks were revised with AI assistance.</span>

> [!warning]
> Ghi rõ có dùng AI hỗ trợ là để minh bạch với Cô và để Cô góp ý đúng phần anh cần học. Bước 3 vì vậy quan trọng nhất: Cô hỏi ô nào thì anh phải trả lời được bằng hiểu biết của mình.
> <br><span class="en">Stating the AI assistance keeps things transparent and lets her comment on what you actually need to learn. That makes step 3 the most important: whatever cell she asks about, you must answer from your own understanding.</span>

## Sổ ghi chép mỗi buổi - <span class="en">Notes for each session</span>

Cuối mỗi buổi viết đúng 3 dòng; đến buổi 12–13 đọc lại toàn bộ.
<br><span class="en">End each session with exactly 3 lines; reread them all in sessions 12–13.</span>

1. **Hôm nay hiểu được:** một câu, bằng lời của anh.
   <br><span class="en">**Understood today:** one sentence, in your own words.</span>
2. **Chỗ còn bí:** ô nào, mục nào, vì sao bí.
   <br><span class="en">**Still stuck on:** which cell or section, and why.</span>
3. **Câu hỏi:** để hỏi lại em, hoặc để dành hỏi Cô khi gửi bài.
   <br><span class="en">**Question:** to ask me, or to save for her when you submit.</span>

> [!note]
> Bí quá 20 phút ở một chỗ thì ghi lại và đi tiếp, hoặc hỏi em ngay; đừng dừng cả buổi vì một ô.
> <br><span class="en">Stuck for more than 20 minutes on one spot: note it and move on, or ask me right away; do not lose a whole session to one cell.</span>

[[0-lo-trinh-hoc/index|← Lộ trình học A–Z]] · [[overview|Trang chủ]] · [[1-WK1-hieu-du-lieu/index|WK1 →]]
