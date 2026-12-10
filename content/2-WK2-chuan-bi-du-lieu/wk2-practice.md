---
type: assignment
title: "WK2 Practice — Data Preparation & Feature Engineering (Bank Marketing, self-study)"
tags: [assignment, self-study, feature-engineering, bank-marketing, wk2]
created: 2026-08-16
updated: 2026-12-10
status: complete
source_file: "raw/Assignments/wk2.ipynb"
---

## Lưu ý tác quyền - <span class="en">Authorship Note</span>

**Khác với [[wk1-practice]]**: notebook này KHÔNG phải bài Trực tự viết. Theo đúng yêu cầu của
Trực (2026-08-16 — "đây là bài tôi tự học... viết wk2-wk4 cho tôi dựa trên code mẫu trong lecture
notes"), Claude viết toàn bộ code, THỰC SỰ CHẠY (cài Python venv riêng + `jupyter nbconvert
--execute`, không bịa số liệu), áp dụng kỹ thuật [[wk2-data-preparation-feature-engineering]]
lên CHÍNH bộ UCI Bank Marketing mà Trực đã dùng ở [[wk1-practice]] — mục đích tự học, KHÔNG phải
bài nộp chấm điểm. Không có feedback từ Dr. Maryam cho notebook này.
<br><span class="en">**Unlike [[wk1-practice]]**: this notebook was NOT written by Trực. Per
Trực's explicit request (2026-08-16 — "this is self-study material... write wk2-wk4 for me based
on the sample code in the lecture notes"), Claude wrote all the code, ACTUALLY RAN IT (a dedicated
Python venv + `jupyter nbconvert --execute`, no fabricated numbers), applying
[[wk2-data-preparation-feature-engineering]]'s techniques to the SAME UCI Bank Marketing dataset
Trực used in [[wk1-practice]] — for self-study, NOT a graded submission. There is no Dr. Maryam
feedback for this notebook.</span>

## Mục tiêu tự học - <span class="en">Self-Study Goal</span>

Tiếp nối [[wk1-practice]] (cùng bộ dữ liệu, cùng schema `fetch_ucirepo(id=222)`, 45,211 dòng,
target `y`): áp dụng 4 bước Data Preparation + Feature Engineering + baseline modelling của
[[wk2-data-preparation-feature-engineering]] lên Bank Marketing thay vì UCI Adult — kiểm tra kỹ
thuật của bài giảng có tổng quát hóa được sang bài toán khác hay không, đúng tinh thần bài tập
WK1 gốc.
<br><span class="en">Continues from [[wk1-practice]] (same dataset, same
`fetch_ucirepo(id=222)` schema, 45,211 rows, target `y`): applies
[[wk2-data-preparation-feature-engineering]]'s 4 Data Preparation steps + Feature Engineering +
baseline modelling to Bank Marketing instead of UCI Adult — testing whether the lecture's
technique generalises to a different problem, in the same spirit as the original WK1
assignment.</span>

## Nội dung notebook - <span class="en">Notebook Contents</span>

**Format & Clean** — mang theo đúng 3 phát hiện từ [[wk1-practice]]: `duration` bị loại bỏ vì là
biến rò rỉ dữ liệu (post-call); `poutcome` (NaN 81.8%) và `pdays == -1` (81.8%) xác nhận là CÙNG
1 sự kiện ("chưa từng liên hệ trước đó") — không impute, mã hóa thành cờ nhị phân; `ucimlrepo`
tự động chuẩn hóa `'unknown'` → NaN thật (khác CSV thô Trực tự phân tích ở WK1, cần bước chuẩn
hóa thủ công).
<br><span class="en">**Format & Clean** — carries forward exactly the 3 findings from
[[wk1-practice]]: `duration` dropped as a data-leakage variable (post-call); `poutcome` (81.8%
NaN) and `pdays == -1` (81.8%) confirmed as the SAME event ("never contacted before") — not
imputed, encoded as a binary flag instead; `ucimlrepo` auto-standardises `'unknown'` → real NaN
(unlike the raw CSVs Trực hand-parsed in WK1, which needed a manual standardisation step).</span>

**Construct** — `CustomFeatureCreator` (10 cờ nhị phân: khoản vay, kết hôn, kênh liên hệ,
`prev_campaign_success`, 3 nhóm `job`) + **biến đổi log CÓ DẤU** cho `balance`
(`sign(balance) * log1p(|balance|)`) — khác hẳn `log_capital_gain` của bài giảng gốc (UCI Adult's
`capital-gain` không âm) vì `balance` ở đây CÓ THỂ ÂM (thấu chi), cần thích ứng đúng thay vì copy
nguyên công thức. Phân cụm phân cấp trên `job` (thay `occupation`) theo tỷ lệ `y=yes` — phát
hiện `student`/`retired` đăng ký NHIỀU HƠN hẳn (28.9%/23.0%) so với `blue-collar`/`housemaid`
(7.3%/8.4%), NGƯỢC hướng so với `occupation` ↔ thu nhập ở UCI Adult (retiree/student thường thu
nhập thấp hơn) — hợp lý vì đây là sản phẩm gửi tiết kiệm, không phải thu nhập lao động.
<br><span class="en">**Construct** — `CustomFeatureCreator` (10 binary flags: loans, marriage,
contact channel, `prev_campaign_success`, 3 `job` groups) + a **SIGNED log** transform for
`balance` (`sign(balance) * log1p(|balance|)`) — different from the lecture's `log_capital_gain`
(UCI Adult's `capital-gain` is non-negative) since `balance` here CAN be negative (overdraft),
requiring a genuine adaptation rather than copying the formula. Hierarchical clustering on `job`
(instead of `occupation`) by `y=yes` rate — finds `student`/`retired` subscribe FAR MORE
(28.9%/23.0%) than `blue-collar`/`housemaid` (7.3%/8.4%), the OPPOSITE direction from
`occupation` ↔ income in UCI Adult (retirees/students usually earn less) — makes sense for a
savings product, not a labour-income prediction.</span>

## Đối chiếu với bài giảng gốc - <span class="en">Comparison with the Lecture</span>

Đúng khung `ColumnTransformer`+`Pipeline` và 2 model baseline (Logistic Regression + Random
Forest) của [[wk2-data-preparation-feature-engineering]], nhưng bài học "accuracy cao là ảo
giác" thể hiện RÕ HƠN hẳn ở đây: cả 2 model đạt accuracy 88-89% nhưng F1 lớp `yes` chỉ **0.27
(LR)** / **0.30 (RF)** — thấp hơn cả F1 0.64 của UCI Adult trong bài giảng, vì `y=yes` chỉ 11.7%
(so với `>50K` 23.9%) VÀ biến dự đoán mạnh nhất (`duration`) đã bị loại bỏ vì rò rỉ dữ liệu.
<br><span class="en">Follows [[wk2-data-preparation-feature-engineering]]'s
`ColumnTransformer`+`Pipeline` framework and 2 baseline models (Logistic Regression + Random
Forest) exactly, but the "high accuracy is an illusion" lesson shows up EVEN MORE STRONGLY here:
both models reach 88-89% accuracy but F1 on the `yes` class is only **0.27 (LR)** / **0.30
(RF)** — lower than UCI Adult's 0.64 F1 in the lecture, since `y=yes` is only 11.7% (vs `>50K`'s
23.9%) AND the single strongest predictor (`duration`) was removed for leakage.</span>

## Kết quả & bài học rút ra - <span class="en">Results & Lessons</span>

| Model | Accuracy | F1 (yes) | CV f1_weighted |
|---|---|---|---|
| Logistic Regression | 89% | 0.27 | 0.8630 |
| Random Forest | 88% | 0.30 | 0.8563 |

Đặc trưng quan trọng nhất theo Random Forest: `signed_log_balance` (0.455), `age` (0.258),
`campaign` (0.073), `prev_campaign_success` (0.069) — đặc trưng TỰ TẠO (`prev_campaign_success`)
lọt vào top 4, xếp trên phần lớn cờ phân loại thô, đúng bài học của [[wk2-data-preparation-feature-engineering]]
rằng 1 đặc trưng được thiết kế tốt có thể quan trọng hơn nhiều cột gốc cộng lại.
<br><span class="en">Top features by Random Forest: `signed_log_balance` (0.455), `age`
(0.258), `campaign` (0.073), `prev_campaign_success` (0.069) — a SELF-ENGINEERED feature
(`prev_campaign_success`) makes the top 4, outranking most raw categorical flags, matching
[[wk2-data-preparation-feature-engineering]]'s lesson that one well-designed feature can matter
more than many raw columns combined.</span>

## Giới hạn & phạm vi - <span class="en">Scope & Limitations</span>

Notebook tự đóng gói (không tách hàm ra module riêng như [[wk1-practice]]'s reusable function
library) vì mục đích là 1 file học nhanh, không phải sản phẩm để tái sử dụng nhiều nơi. Không có
bước xác minh chất lượng dữ liệu riêng — dựa hoàn toàn vào phát hiện đã có sẵn từ
[[wk1-practice]] mục 4.6.
<br><span class="en">Self-contained notebook (functions not split into a reusable module like
[[wk1-practice]]'s function library) since the goal is a quick study file, not a reusable
product. No separate data-quality verification step — relies entirely on the findings already
documented in [[wk1-practice]] section 4.6.</span>

## Bản cải tiến trong practice/ (2026-12-07) - <span class="en">Improved Edition in practice/ (2026-12-07)</span>

Rà soát notebook này tìm ra 3 điểm làm kết quả dễ hiểu sai: `remainder="passthrough"` (cột quên
liệt kê lặng lẽ lọt vào model), không có mốc `DummyClassifier`, và CV chấm bằng `f1_weighted` (bị
lớp "no" 88% chi phối). `practice/wk2.ipynb` sửa cả ba, thêm bộ feature one-hot (month, poutcome,
contact, education) và bảng ngưỡng quyết định; các hàm feature cuối (`CustomFeatureCreator`, `make_pipeline`) được chép nguyên vào Load All Functions của WK3/WK4, nên mỗi notebook tự chạy và nộp riêng được.
Bản gửi Cô chấm thử (2026-12-09) sửa thêm hai điểm: 3 nhóm nghề nay lấy ĐÚNG theo cách cắt
dendrogram thành 3 cụm (`fcluster`) — thấp: blue-collar, entrepreneur, housemaid, services (8.3%);
giữa: admin., management, self-employed, technician, unemployed (12.8%); cao: retired, student
(25.9%) — ghi thành hằng số `JOB_GROUPS` có `assert` kiểm tra; và bảng ngưỡng tính trên dự đoán
out-of-fold của tập train (`cross_val_predict`) thay vì trên tập test. Từ 2026-12-10 cài đặt giống
bài giảng: CV 10-fold (`cv=10` của Cô) và Random Forest mặc định (100 cây mọc hết cỡ). Kết quả CV
10-fold: Dummy acc 0.883 / AUPRC 0.117; LR 0.3680 → 0.4071 và RF 0.2981 → 0.3634 khi thêm one-hot —
Random Forest mặc định overfitting trên tín hiệu yếu nên thua Logistic Regression (test: RF 0.375,
LR 0.413). Ngưỡng F1 tốt nhất out-of-fold là 0.2 (precision 0.450, recall 0.440, gọi 11.4% khách);
kiểm tra một lần trên test: 0.463 / 0.452.
<br><span class="en">The review found 3 points that make results easy to misread:
`remainder="passthrough"` (forgotten columns silently enter the model), no `DummyClassifier`
floor, and CV scored with `f1_weighted` (dominated by the 88% "no" class). `practice/wk2.ipynb`
fixes all three, adds a one-hot feature set (month, poutcome, contact, education) and a decision-
threshold table; the final feature functions (`CustomFeatureCreator`, `make_pipeline`) are copied unchanged into WK3/WK4's Load All Functions, so each notebook runs and can be submitted on its own. The edition sent for Dr. Maryam's trial grading (2026-12-09) fixes two more
points: the 3 job groups are now EXACTLY the 3-cluster cut of the dendrogram (`fcluster`) — low:
blue-collar, entrepreneur, housemaid, services (8.3%); middle: admin., management, self-employed,
technician, unemployed (12.8%); high: retired, student (25.9%) — stored as a `JOB_GROUPS` constant
checked by an `assert`; and the threshold table uses out-of-fold training predictions
(`cross_val_predict`) instead of the test set. Since 2026-12-10 the settings follow the lecture:
10-fold CV (her `cv=10`) and a default Random Forest (100 fully grown trees). 10-fold CV: Dummy acc
0.883 / AUPRC 0.117; LR 0.3680 → 0.4071 and RF 0.2981 → 0.3634 with one-hot — the default Random
Forest overfits this weak signal and loses to Logistic Regression (test: RF 0.375, LR 0.413). The
best out-of-fold F1 threshold is 0.2 (precision 0.450, recall 0.440, 11.4% of clients called);
checked once on test: 0.463 / 0.452.</span>

Chi tiết: tab A2 của artifact (xem [[overview]]).
<br><span class="en">Details: tab A2 of the artifact (see [[overview]]).</span>

## Liên kết wiki - <span class="en">Wiki Links</span>

[[wk1-practice]] · [[wk2-data-preparation-feature-engineering]] · [[wk2-notebook]] ·
[[sklearn-column-transformer-pipeline]] · [[hierarchical-clustering-categorical-grouping]] ·
[[random-forest]] · [[logistic-regression]] · [[wk3-practice]]
