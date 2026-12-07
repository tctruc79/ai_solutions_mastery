---
type: assignment
title: "WK3 Practice — Modelling II: 9 Models, XGBoost, Imbalance (Bank Marketing, self-study)"
tags: [assignment, self-study, xgboost, imbalanced-data, bank-marketing, wk3]
created: 2026-08-16
updated: 2026-08-16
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

## Liên kết wiki - <span class="en">Wiki Links</span>

[[wk2-practice]] · [[wk3-modelling-imbalance-deep-learning]] · [[wk3-notebook]] · [[auprc]] ·
[[xgboost]] · [[imbalanced-data-resampling]] · [[hyperopt-tpe]] · [[ctgan]] · [[wk4-practice]]
