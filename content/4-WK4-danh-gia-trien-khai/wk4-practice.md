---
type: assignment
title: "WK4 Practice — Model Selection, Explainability, Fairness (Bank Marketing, self-study)"
tags: [assignment, self-study, shap, fairlearn, bank-marketing, wk4]
created: 2026-08-16
updated: 2026-12-10
status: complete
source_file: "raw/Assignments/wk4.ipynb"
---

## Lưu ý tác quyền - <span class="en">Authorship Note</span>

Cùng tính chất với [[wk2-practice]]/[[wk3-practice]]: notebook do Claude viết và CHẠY THẬT theo
yêu cầu tự học của Trực, áp dụng kỹ thuật
[[wk4-model-selection-explainability-fairness-deployment]] lên bộ Bank Marketing — không phải
bài nộp, không có feedback Dr. Maryam.
<br><span class="en">Same nature as [[wk2-practice]]/[[wk3-practice]]: written and ACTUALLY RUN
by Claude per Trực's self-study request, applying
[[wk4-model-selection-explainability-fairness-deployment]]'s techniques to Bank Marketing — not
a submission, no Dr. Maryam feedback.</span>

## Mục tiêu tự học - <span class="en">Self-Study Goal</span>

Tiếp nối [[wk3-practice]]: lưới so sánh model + xác nhận trên test set thật, PCA/t-SNE,
K-Means/DBSCAN, phát hiện dị thường, SHAP, FairLearn, và 1 scaffold triển khai — theo cấu trúc
[[wk4-model-selection-explainability-fairness-deployment]].
<br><span class="en">Continues from [[wk3-practice]]: a comparison grid + real test-set
confirmation, PCA/t-SNE, K-Means/DBSCAN, anomaly detection, SHAP, FairLearn, and a deployment
scaffold — following [[wk4-model-selection-explainability-fairness-deployment]]'s structure.</span>

## Phạm vi rút gọn (minh bạch) - <span class="en">Scope Reductions (Transparency)</span>

Bài giảng gốc chạy lưới **54 tổ hợp** (9 model × 6 chiến lược); notebook này dùng lưới nhỏ hơn
**3 model × 2 chiến lược** (Logistic Regression/Gradient Boosting/XGBoost × ORIGINAL/SMOTE) — đủ
để tái hiện đúng bài học trung tâm của WK4 (CV vs test set thật) mà không cần chạy lâu. Bank
Marketing KHÔNG có cột giới tính/chủng tộc (khác UCI Adult) — phần FairLearn dùng `age` (chia
nhóm) và `marital` thay thế, là những thuộc tính nhạy cảm THỰC SỰ có trong bộ dữ liệu này.
<br><span class="en">The original lecture runs a **54-combination** grid (9 models × 6
strategies); this notebook uses a smaller **3-model × 2-strategy** grid (Logistic
Regression/Gradient Boosting/XGBoost × ORIGINAL/SMOTE) — enough to reproduce WK4's central
lesson (CV vs real test set) without a long runtime. Bank Marketing has NO gender/race column
(unlike UCI Adult) — the FairLearn section uses `age` (bucketed) and `marital` instead, the
sensitive attributes this dataset actually has.</span>

## Kết quả trung tâm: CV cao ≠ hiệu năng thật (tái hiện trên bộ dữ liệu thứ 2) - <span class="en">Central Result: High CV ≠ Real Performance (Reproduced on a Second Dataset)</span>

| Chiến lược | AUPRC (CV) | AUPRC (test set thật) |
|---|---|---|
| XGBoost + ORIGINAL | 0.3539 | **0.3501** |
| XGBoost + SMOTE | 0.9670 | **0.3402** |

XGBoost + SMOTE thắng áp đảo trên CV (0.9670 vs 0.3539) — nhưng trên test set THẬT (chưa từng
resample), nó lại THUA nhẹ bản không resample (0.3402 vs 0.3501). Đây KHÔNG phải trùng hợp: cùng
cơ chế với [[wk4-notebook]] (CV 0.9639 vs test 0.7951, thua bản gốc 0.8024 trên UCI Adult) —
bài học "điểm CV trên dữ liệu đã resample không đáng tin" được xác nhận lần thứ 2, trên 1 bộ dữ
liệu hoàn toàn khác.
<br><span class="en">XGBoost + SMOTE dominates on CV (0.9670 vs 0.3539) — but on the REAL test
set (never resampled), it actually LOSES narrowly to the non-resampled version (0.3402 vs
0.3501). This is NOT a coincidence: the same mechanism as [[wk4-notebook]] (CV 0.9639 vs test
0.7951, losing to the original's 0.8024 on UCI Adult) — the "CV score on resampled data isn't
trustworthy" lesson confirmed a second time, on an entirely different dataset.</span>

## Học không giám sát - <span class="en">Unsupervised Learning</span>

**PCA**: 9/14 thành phần đủ giữ 95% phương sai (so với 10/19 của UCI Adult) — độ dư thừa vừa
phải trong bộ đặc trưng đã thiết kế. **K-Means**: elbow không sắc nét (giống bài giảng gốc), chọn
`k=5` cho dải tỷ lệ đăng ký từ 4.5% tới 26.5% theo cụm — hữu ích để phân khúc khách hàng dù không
có "điểm gãy" rõ ràng. **DBSCAN**: `eps=1.2` (dò từ 1 lượt quét tham số — `eps` nhỏ hơn phân loại
hơn 80% điểm là nhiễu) cho 5 cụm, 23.3% điểm bị coi là nhiễu trên mẫu 2.000 dòng.
<br><span class="en">**PCA**: 9/14 components suffice for 95% variance (vs UCI Adult's 10/19) —
moderate redundancy in the engineered feature set. **K-Means**: no sharp elbow (like the
original lecture), `k=5` chosen, giving a subscription-rate range from 4.5% to 26.5% across
clusters — useful for segmentation despite no crisp "elbow" point. **DBSCAN**: `eps=1.2` (found
via a parameter sweep — smaller `eps` values classified over 80% of points as noise) gives 5
clusters, 23.3% of points flagged as noise on a 2,000-row sample.</span>

**Phát hiện dị thường** (huấn luyện CHỈ trên lớp `y=no`): Isolation Forest (AUPRC-kiểu 0.2353)
nhỉnh hơn LOF (0.1354) — cả 2 thấp hơn hẳn model giám sát, đúng như kỳ vọng vì đây là hướng thay
thế khi KHÔNG có nhãn, không phải để cạnh tranh với model có nhãn.
<br><span class="en">**Anomaly detection** (trained ONLY on `y=no`): Isolation Forest
(AUPRC-like 0.2353) edges out LOF (0.1354) — both far below the supervised models, as expected
since this is an alternative for when labels are UNAVAILABLE, not meant to compete with a
labelled model.</span>

## SHAP & FairLearn - <span class="en">SHAP & FairLearn</span>

SHAP global khớp với `gain` importance của [[wk3-practice]] (`prev_campaign_success` áp đảo);
SHAP local (waterfall) cho 1 dòng cụ thể minh họa đúng tính chất "additive" — tổng đóng góp từng
đặc trưng + baseline = giá trị dự đoán.
<br><span class="en">Global SHAP matches [[wk3-practice]]'s `gain` importance
(`prev_campaign_success` dominates); local SHAP (waterfall) for one specific row illustrates the
"additive" property correctly — sum of feature contributions + baseline = the prediction
value.</span>

**Phát hiện công bằng thật** — FairLearn theo nhóm tuổi cho thấy chênh lệch đáng chú ý:

| Nhóm tuổi | Accuracy | TPR |
|---|---|---|
| 30–60 | 0.828 | 0.687 |
| Trên 60 | 0.622 | **1.000** |
| Dưới 30 | 0.724 | 0.866 |

Model gần như đoán "yes" cho MỌI khách hàng trên 60 tuổi thực sự đăng ký (TPR = 1.0) nhưng đổi
lại accuracy tổng thể nhóm này thấp hẳn (62.2%) — model "phóng khoáng" hơn hẳn với nhóm cao tuổi
so với nhóm 30–60 (TPR chỉ 0.687). Đây là kiểu chênh lệch mà [[fairlearn]] được thiết kế để phát
hiện — nếu model này dùng để quyết định gọi điện thật, khách hàng trẻ có khả năng đăng ký thật sự
dễ bị bỏ sót hơn khách hàng lớn tuổi.
<br><span class="en">**A real fairness finding** — FairLearn by age group shows a notable gap:
the model predicts "yes" for almost EVERY genuine over-60 subscriber (TPR = 1.0) but at the cost
of much lower overall accuracy for that group (62.2%) — the model is far more "generous" toward
older customers than the 30–60 group (TPR only 0.687). This is exactly the kind of gap
[[fairlearn]] is designed to catch — if this model drove real call decisions, genuinely
interested younger customers would be more likely to get missed than older ones.</span>

## Deployment scaffold - <span class="en">Deployment Scaffold</span>

Lưu model + SHAP explainer + dữ liệu test vào thư mục scratch của phiên làm việc
(`/tmp/wk4_practice_artifacts`, KHÔNG lưu vào repo) — chỉ minh họa cơ chế `joblib.dump` cho 1 app
Streamlit giả định, không phải sản phẩm triển khai thật.
<br><span class="en">Saves the model + SHAP explainer + test data to the session's scratch
directory (`/tmp/wk4_practice_artifacts`, NOT saved into the repo) — only illustrates the
`joblib.dump` mechanism for a hypothetical Streamlit app, not a real deployment artifact.</span>

## Bản cải tiến trong practice/ (2026-12-07) - <span class="en">Improved Edition in practice/ (2026-12-07)</span>

`practice/wk4.ipynb` sửa 3 vấn đề lớn của bản này: lưới đo bằng CV không rò rỉ; model cuối là MỘT
Pipeline từ cột thô tới xác suất, lưu bằng joblib và chạy trong `practice/app.py` (Streamlit, đã thử
bằng `streamlit.testing`); fairness đo trên test theo nhóm tuổi. Code feature của WK2 nằm trong Load
All Functions nên notebook tự chạy; `app.py` định nghĩa lại `CustomFeatureCreator` để nạp Pipeline
(joblib chỉ lưu tên class). Bản gửi Cô chấm thử (2026-12-09) chạy lưới ĐỦ 9 model × 6 chiến lược của
bài giảng (ORIGINAL, SMOTE, ADASYN, UNDERSAMPLE, PCA FEATURES, CTGAN thật); từ 2026-12-10 mọi cài
đặt theo đúng bài giảng (5 fold, model có trọng số lớp, Hyperopt 50 lượt chấm bằng CV 10 fold; riêng
CTGAN 100 epoch). Lưới 54 tổ hợp, 15.4 phút: Gradient Boosting + ORIGINAL dẫn đầu (0.4200),
rồi Gradient Boosting + UNDERSAMPLE (0.4119) và Logistic Regression + ORIGINAL (0.4022); SMOTE rò rỉ
0.76–0.98, CTGAN rò rỉ 0.70–0.93, nhưng đo đúng chỉ 0.16–0.40 và 0.16–0.33. Model triển khai là tổ
hợp thắng CV, tune bằng Hyperopt như bài giảng (CV 0.4248, test 0.4312; 300 cây sâu 3); trên test,
ba tổ hợp đầu giữ đúng thứ tự của CV (0.4338 / 0.4250 / 0.4121). Ngưỡng 0.2 chọn trên dự đoán
out-of-fold (test: recall 0.495, precision 0.453, gọi 12.8% khách) và lưu trong `model_meta.json` để
app dùng. Ở ngưỡng đó model chọn 87.7% khách trên 60 tuổi (chênh TPR 0.498) dù precision gần bằng
nhau giữa các nhóm (0.429–0.465); `ThresholdOptimizer` (equal opportunity, học trên xác suất
out-of-fold qua `ProbaPassthrough`) đưa chênh về 0.068 (precision 0.453 → 0.306), còn
`ExponentiatedGradient` + XGBoost như bài giảng đưa về 0.044 nhưng chỉ tìm được 21.8% người đăng ký.
Model XGBoost của Part II: chênh 0.181 → 0.026 với ThresholdOptimizer, 0.041 với
`ExponentiatedGradient` (equalized odds). Các kết quả khác: PCA cần 18/37 thành phần cho 95% phương
sai nhưng làm 8/9 model giảm AUPRC (0.004–0.037); K-Means k=2 theo silhouette; DBSCAN
(`min_samples=40`) không tìm được cấu trúc; dị thường: Autoencoder 0.261, Isolation Forest 0.228,
LOF 0.141 (có giám sát 0.429); SHAP: `contact` thiếu, vay nhà, thành công trước dẫn đầu. File model
396 KB.
<br><span class="en">`practice/wk4.ipynb` fixes this notebook's 3 major issues: the grid uses
leak-free CV; the final model is ONE Pipeline from raw columns to probability, saved with joblib and
served by `practice/app.py` (Streamlit, tested with `streamlit.testing`); fairness is measured on
test by age group. WK2's feature code sits in Load All Functions so the notebook runs on its own;
`app.py` redefines `CustomFeatureCreator` to load the Pipeline (joblib stores only the class name).
The edition sent for Dr. Maryam's trial grading (2026-12-09) runs the lecture's FULL grid of 9
models × 6 strategies (ORIGINAL, SMOTE, ADASYN, UNDERSAMPLE, PCA FEATURES, real CTGAN); since
2026-12-10 every setting follows the lecture (5 folds, class-weighted models, Hyperopt with 50
trials scored by 10-fold CV; only CTGAN uses 100 epochs). The grid, 54 combinations in 15.4
minutes: Gradient Boosting + ORIGINAL leads (0.4200), then Gradient Boosting + UNDERSAMPLE (0.4119)
and Logistic Regression + ORIGINAL (0.4022); leaky SMOTE reads 0.76–0.98 and leaky CTGAN 0.70–0.93,
but measured correctly they score only 0.16–0.40 and 0.16–0.33. The deployed model is the CV winner,
tuned with Hyperopt as in the lecture (CV 0.4248, test 0.4312; 300 trees of depth 3); on test the
top three keep their CV order (0.4338 / 0.4250 / 0.4121). The 0.2 threshold is chosen on out-of-fold
predictions (test: recall 0.495, precision 0.453, 12.8% of clients called) and saved in
`model_meta.json` for the app. At that threshold the model selects 87.7% of over-60 clients (TPR gap
0.498) although precision is almost equal across groups (0.429–0.465); `ThresholdOptimizer` (equal
opportunity, learned on out-of-fold probabilities through `ProbaPassthrough`) brings the gap to
0.068 (precision 0.453 → 0.306), and the lecture's `ExponentiatedGradient` + XGBoost to 0.044, but
it finds only 21.8% of the subscribers. The Part II XGBoost: gap 0.181 → 0.026 with
ThresholdOptimizer, 0.041 with `ExponentiatedGradient` (equalized odds). Other results: PCA needs
18/37 components for 95% variance but lowers 8 of 9 models' AUPRC (by 0.004–0.037); K-Means k=2 by
silhouette; DBSCAN (`min_samples=40`) finds no structure; anomaly detection: Autoencoder 0.261,
Isolation Forest 0.228, LOF 0.141 (supervised 0.429); SHAP: missing `contact`, housing loan and past
success lead. The model file is 396 KB.</span>

Chi tiết: tab A4 của artifact (xem [[overview]]).
<br><span class="en">Details: tab A4 of the artifact (see [[overview]]).</span>

## Liên kết wiki - <span class="en">Wiki Links</span>

[[wk3-practice]] · [[wk4-model-selection-explainability-fairness-deployment]] · [[wk4-notebook]]
· [[pca-tsne-dimensionality-reduction]] · [[kmeans-dbscan-clustering]] · [[anomaly-detection]] ·
[[shap]] · [[fairlearn]]
