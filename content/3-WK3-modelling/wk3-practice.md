---
type: assignment
title: "WK3 Practice — Modelling II: 9 Models, XGBoost, Imbalance (Bank Marketing, self-study)"
tags: [assignment, self-study, xgboost, imbalanced-data, bank-marketing, wk3]
created: 2026-08-16
updated: 2026-12-10
status: complete
source_file: "raw/Assignments/wk3.ipynb"
---

## Lưu ý tác quyền - <span class="en">Authorship Note</span>

Cùng tính chất với [[wk2-practice]]: notebook do Claude viết và CHẠY THẬT theo yêu cầu tự học
của Trực, áp dụng kỹ thuật [[wk3-modelling-imbalance-deep-learning]] lên bộ Bank Marketing —
không phải bài nộp, không có feedback Dr. Maryam.
<br><span class="en">Same nature as [[wk2-practice]]: this notebook was written and ACTUALLY RUN
by Claude per Trực's self-study request, applying
[[wk3-modelling-imbalance-deep-learning]]'s techniques to Bank Marketing — not a submission, no
Dr. Maryam feedback.</span>

## Mục tiêu tự học - <span class="en">Self-Study Goal</span>

Tiếp nối [[wk2-practice]] (cùng pipeline feature engineering, 14 cột sau biến đổi): chuyển sang
AUPRC, so sánh 9 model, đào sâu XGBoost, thử SMOTE/ADASYN/Undersampling, tinh chỉnh Hyperopt, và
Deep Learning — đúng cấu trúc [[wk3-modelling-imbalance-deep-learning]].
<br><span class="en">Continues from [[wk2-practice]] (same feature-engineering pipeline, 14
columns after transform): switches to AUPRC, compares 9 models, deep-dives XGBoost, tries
SMOTE/ADASYN/Undersampling, tunes with Hyperopt, and runs Deep Learning — following
[[wk3-modelling-imbalance-deep-learning]]'s structure.</span>

## Phạm vi rút gọn (minh bạch) - <span class="en">Scope Reductions (Transparency)</span>

Khác bài giảng gốc ở 2 điểm, ghi rõ để không nhầm là sao chép y nguyên: (1) **bỏ CTGAN** — cần
phụ thuộc `torch` nặng, huấn luyện lâu, và chính kết quả CTGAN trong bài giảng cũng không rõ
ràng vượt trội (xem [[ctgan]]); (2) **Hyperopt chỉ chạy 20 lần thử** thay vì 50 của bài giảng,
để thời gian chạy hợp lý trên máy cá nhân — cơ chế TPE giống hệt, chỉ ít vòng lặp tìm kiếm hơn.
<br><span class="en">Differs from the original lecture in 2 ways, noted explicitly so this isn't
mistaken for a verbatim copy: (1) **CTGAN skipped** — needs a heavy `torch` dependency, long
training time, and the lecture's own CTGAN result wasn't clearly better either (see [[ctgan]]);
(2) **Hyperopt runs only 20 trials** instead of the lecture's 50, for reasonable runtime on a
personal machine — identical TPE mechanism, just fewer search iterations.</span>

## Nội dung notebook - <span class="en">Notebook Contents</span>

**So sánh 9 model bằng AUPRC** — gặp 1 lỗi API THẬT khi chạy: `make_scorer(...,
needs_proba=True)` báo lỗi `TypeError` trên phiên bản scikit-learn hiện tại (`needs_proba` đã bị
bỏ, thay bằng `response_method="predict_proba"`) — khác với bài giảng gốc (chạy trên bản
scikit-learn cũ hơn), đã sửa và ghi chú lại trong notebook. Kết quả: Gradient Boosting dẫn đầu
(0.3837), XGBoost sát nút (0.3539), Decision Tree yếu nhất (0.1547) — mọi AUPRC đều THẤP hơn hẳn
UCI Adult (~0.5–0.8 trong bài giảng) vì bài toán mất cân bằng nặng hơn (11.7% vs 23.9%) VÀ biến
dự đoán mạnh nhất thật sự (`duration`) đã bị loại bỏ vì rò rỉ dữ liệu.
<br><span class="en">**9-model AUPRC comparison** — hit a REAL API bug while running:
`make_scorer(..., needs_proba=True)` raises a `TypeError` on the current scikit-learn version
(`needs_proba` was removed, replaced by `response_method="predict_proba"`) — different from the
original lecture (run on an older scikit-learn), fixed and noted in the notebook. Result:
Gradient Boosting leads (0.3837), XGBoost close behind (0.3539), Decision Tree weakest (0.1547)
— every AUPRC here is far LOWER than UCI Adult's (~0.5–0.8 in the lecture) since this problem is
more imbalanced (11.7% vs 23.9%) AND the actual strongest predictor (`duration`) was removed for
leakage.</span>

**XGBoost sâu** — `gain` importance: `prev_campaign_success` áp đảo (486.1), gấp gần 10 lần cột
thứ 2 `contact_cellular` (49.9) — khác UCI Adult nơi tầm quan trọng phân bổ đều hơn giữa nhiều
đặc trưng.
<br><span class="en">**XGBoost deep-dive** — `gain` importance: `prev_campaign_success`
dominates (486.1), nearly 10x the 2nd column `contact_cellular` (49.9) — unlike UCI Adult, where
importance spreads more evenly across features.</span>

## Kết quả xử lý mất cân bằng — và pitfall cố ý giữ nguyên - <span class="en">Imbalance-Handling Results — and a Deliberately Preserved Pitfall</span>

| Chiến lược | AUPRC (CV) |
|---|---|
| SMOTE | 0.9689 |
| ADASYN | 0.9687 |
| Undersample | 0.7380 |
| ORIGINAL | 0.3539 |
| SMOTE + Hyperopt (20 trials) | 0.9729 |

Chênh lệch SMOTE (0.97) vs ORIGINAL (0.35) KHÔNG phải bằng chứng SMOTE tốt hơn 3 lần — đây
chính là pitfall [[wk3-modelling-imbalance-deep-learning]] đã cảnh báo: `sampler.fit_resample()`
chạy TRƯỚC khi `cross_val_score` chia fold, nên 1 điểm tổng hợp trong fold validation có thể
sinh ra từ điểm thật đang nằm trong fold train — rò rỉ dữ liệu. Notebook CỐ TÌNH không sửa lỗi
này (không dùng `imblearn.pipeline.Pipeline`) để nhìn thấy hiệu ứng trực tiếp trên dữ liệu thật,
thay vì chỉ đọc mô tả trong wiki.
<br><span class="en">The SMOTE (0.97) vs ORIGINAL (0.35) gap is NOT evidence SMOTE is 3x
better — this directly reproduces the pitfall [[wk3-modelling-imbalance-deep-learning]] warns
about: `sampler.fit_resample()` runs BEFORE `cross_val_score` splits folds, so a synthetic point
in a validation fold may be generated from a real point sitting in the train fold — leakage. The
notebook DELIBERATELY does not fix this (no `imblearn.pipeline.Pipeline`) so the effect is
visible directly on real data, not just described in the wiki.</span>

## Deep Learning - <span class="en">Deep Learning</span>

Xây đúng kiến trúc ĐÃ SỬA của bài giảng ngay từ đầu (`sigmoid` + `binary_crossentropy`, 1
output) — áp dụng bài học từ lỗi `tanh`+`categorical_crossentropy` của
[[wk3-modelling-imbalance-deep-learning]] thay vì lặp lại lỗi đó. Test AUPRC (trên test set thật,
KHÔNG resample) = **0.3835** — gần như trùng khớp với Gradient Boosting CV AUPRC (0.3837), 1
điểm so sánh trung thực (2 con số cùng đo trên loại dữ liệu tương đương) khác hẳn con số 0.97 ảo
ở trên.
<br><span class="en">Builds the lecture's already-CORRECTED architecture from the start
(`sigmoid` + `binary_crossentropy`, 1 output) — applying the lesson from
[[wk3-modelling-imbalance-deep-learning]]'s `tanh`+`categorical_crossentropy` bug rather than
repeating it. Test AUPRC (on the real, non-resampled test set) = **0.3835** — nearly identical to
Gradient Boosting's CV AUPRC (0.3837), a genuinely honest comparison point (both numbers measured
on comparable data) unlike the inflated ~0.97 figures above.</span>

## Bản cải tiến trong practice/ (2026-12-07) - <span class="en">Improved Edition in practice/ (2026-12-07)</span>

`practice/wk3.ipynb` chạy song song cách đo rò rỉ (resample rồi CV) và cách đúng (sampler trong
`imblearn` Pipeline). Bản gửi Cô chấm thử (2026-12-09) dùng CTGAN THẬT như bài giảng, nhưng CTGAN
học cột GỐC và là một bước trong Pipeline (`CTGANOversampler`, chạy trong từng fold). Từ 2026-12-10
mọi cài đặt theo đúng bài giảng: CV 10 fold, tham số model của bài giảng (trọng số lớp, cây mọc hết
cỡ), `xgb.train` 100 vòng, Hyperopt 50 lượt với không gian tìm của bài giảng, MLP 20 epoch; riêng
CTGAN train 100 epoch (bài giảng 5). So sánh 9 model: Gradient Boosting 0.4218, Logistic Regression
0.4047, XGBoost mặc định 0.3861; Random Forest (0.3454) và Extra Trees (0.3081) bị overfitting vì
cây mọc hết cỡ. Mất cân bằng (CV rò rỉ → CV đúng): SMOTE 0.9778 → 0.3863, ADASYN 0.9768 → 0.3888,
undersampling 0.7728 → 0.3694, CTGAN 0.9315 → 0.3064, trong khi XGBoost không trọng số đạt 0.3956 —
đo đúng thì không chiến lược resample nào thắng, và CTGAN tệ nhất. Bảng kiểm tra dữ liệu giả giải
thích vì sao: chỉ 3.2% khách giả có chiến dịch trước thành công (khách yes thật: 18.4%), `pdays`
trung bình 9.0 so với 67.9 — GAN làm mất tín hiệu mạnh nhất. `xgb.train` ghi AUPRC trên fold
validation sau từng vòng: đỉnh ở vòng 9–46 (trung vị 17), sau 100 vòng chỉ còn 0.3861 (test 0.3982).
Hyperopt tune trên CV đúng: 0.3956 → 0.426 (learning rate 0.0148, `max_depth` 9, 110 cây). MLP có
`class_weight`: test 0.4286; CV 5 fold 0.4165, + undersampling 0.4109, + CTGAN 0.2963. Trên test:
Gradient Boosting 0.4338, XGBoost tuned 0.4307, MLP 0.4286, Logistic Regression 0.4122, XGBoost mặc
định 0.3982, SMOTE 0.3965, Random Forest 0.3512, CTGAN 0.3177. `imblearn` không nhận Pipeline lồng
nên Load All Functions có thêm `feature_steps()`; code feature của WK2 được chép nguyên vào đó để
notebook tự chạy. Trên macOS phải import `xgboost` trước `ctgan`/`torch` (nếu không: "OMP: Error
#179").
<br><span class="en">`practice/wk3.ipynb` runs the leaky measurement (resample, then CV) and the
correct one (sampler inside an `imblearn` Pipeline) side by side. The edition sent for Dr. Maryam's
trial grading (2026-12-09) uses REAL CTGAN as in the lecture, but CTGAN learns the RAW columns and
is a Pipeline step (`CTGANOversampler`, run inside each fold). Since 2026-12-10 every setting
follows the lecture: 10-fold CV, the lecture's model parameters (class weights, fully grown trees),
`xgb.train` for 100 rounds, Hyperopt with 50 trials over the lecture's search space, an MLP trained
for 20 epochs; only CTGAN trains for 100 epochs (the lecture: 5). Nine models: Gradient Boosting
0.4218, Logistic Regression 0.4047, default XGBoost 0.3861; Random Forest (0.3454) and Extra Trees
(0.3081) overfit because their trees grow fully. Imbalance (leaky CV → correct CV): SMOTE 0.9778 →
0.3863, ADASYN 0.9768 → 0.3888, undersampling 0.7728 → 0.3694, CTGAN 0.9315 → 0.3064, while
unweighted XGBoost reaches 0.3956 — measured correctly, no resampling strategy wins, and CTGAN is
the worst. The check of the synthetic data explains why: only 3.2% of synthetic clients had a
successful previous campaign (real yes clients: 18.4%), mean `pdays` 9.0 against 67.9 — the GAN lost
the strongest signal. `xgb.train` records validation AUPRC after every round: the peak lies at
rounds 9–46 (median 17), and after 100 rounds only 0.3861 is left (test 0.3982). Hyperopt tunes on
correct CV: 0.3956 → 0.426 (learning rate 0.0148, `max_depth` 9, 110 trees). The MLP with
`class_weight`: test 0.4286; 5-fold CV 0.4165, + undersampling 0.4109, + CTGAN 0.2963. On test:
Gradient Boosting 0.4338, tuned XGBoost 0.4307, MLP 0.4286, Logistic Regression 0.4122, default
XGBoost 0.3982, SMOTE 0.3965, Random Forest 0.3512, CTGAN 0.3177. `imblearn` refuses nested
Pipelines, hence `feature_steps()` in Load All Functions, where WK2's feature code is copied so the
notebook runs on its own. On macOS `xgboost` must be imported before `ctgan`/`torch` (otherwise
"OMP: Error #179").</span>

Chi tiết: tab A3 của artifact (xem [[overview]]).
<br><span class="en">Details: tab A3 of the artifact (see [[overview]]).</span>

## Liên kết wiki - <span class="en">Wiki Links</span>

[[wk2-practice]] · [[wk3-modelling-imbalance-deep-learning]] · [[wk3-notebook]] · [[auprc]] ·
[[xgboost]] · [[imbalanced-data-resampling]] · [[hyperopt-tpe]] · [[ctgan]] · [[wk4-practice]]
