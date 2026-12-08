---
type: synthesis
title: "Unified Pipeline — 4 tuần hợp nhất thành 1 notebook CRISP-DM"
tags: [synthesis, crisp-dm, pipeline, end-to-end]
created: 2026-12-07
updated: 2026-12-07
status: complete
source_file: "wiki/5-tong-hop/unified-pipeline.ipynb"
---

## Trang này là gì - <span class="en">What This Page Is</span>

Trang mô tả cho file đính kèm `wiki/5-tong-hop/unified-pipeline.ipynb`: 1 notebook (120 cell, 51
code cell) do Claude tổng hợp ngày 2026-08-13 từ 4 notebook bài giảng gốc
([[wk1-notebook]] → [[wk4-notebook]]), gộp thành MỘT pipeline CRISP-DM chạy theo đúng thứ tự 1 dự
án thật sẽ đi qua.
<br><span class="en">Companion page for the attached file `wiki/5-tong-hop/unified-pipeline.ipynb`:
one notebook (120 cells, 51 code cells) that Claude assembled on 2026-08-13 from the 4 original
lecture notebooks ([[wk1-notebook]] → [[wk4-notebook]]), merged into ONE CRISP-DM pipeline in the
order a real project would follow it.</span>

Nguyên tắc gộp: mỗi bước lặp lại giữa các tuần (tải dữ liệu, `clean_y`, tách train/test,
`CustomFeatureCreator`) chỉ giữ **phiên bản cuối cùng, tinh gọn nhất**; code trùng lặp/viết lại
giữa các tuần được hợp nhất.
<br><span class="en">Merging rule: every step that recurs across weeks (data loading, `clean_y`,
train/test split, `CustomFeatureCreator`) keeps only its **final, most refined version**;
duplicated or rewritten code across weeks is merged.</span>

## Lưu ý trung thực - <span class="en">Honesty Note</span>

Notebook **chưa được chạy** (0 code cell có `execution_count`, không có output đã lưu). Các con số
ghi trong markdown của notebook (F1 ~0.64, AUPRC ≈ 0.96 trên CV, ~0.80 trên test set thật, AUPRC
~0.58–0.62 của anomaly detection) được **trích lại từ output của 4 notebook gốc**, không phải
kết quả chạy mới. Muốn có số liệu riêng thì phải chạy lại từ đầu; mục CTGAN (Part 5.5) chỉ so
sánh trên 1 fold để rút ngắn thời gian, khác bản 5-fold đầy đủ trong [[wk3-notebook]].
<br><span class="en">The notebook **has not been executed** (no code cell has an
`execution_count`, no stored outputs). The figures written in its markdown (F1 ~0.64, AUPRC ≈
0.96 under CV, ~0.80 on the real test set, AUPRC ~0.58–0.62 for anomaly detection) are **quoted
from the outputs of the 4 original notebooks**, not fresh results. To get its own numbers it must
be rerun from the top; the CTGAN section (Part 5.5) compares on a single fold only to save time,
unlike the full 5-fold run in [[wk3-notebook]].</span>

## Cấu trúc 12 phần - <span class="en">12-Part Structure</span>

| Part | Nội dung / Content | Tuần gốc / Week | Trang wiki |
|---|---|---|---|
| 0 | Setup: cài thư viện, import, hằng số, hàm tiện ích lõi | 1–4 | [[wk1-notebook]] |
| 1 | Data Understanding: Collect → Describe → Explore → Verify | 1 | [[wk1-data-understanding]] |
| 2 | Data Preparation: Integrate → Select → Format & Clean → Construct | 2 | [[wk2-data-preparation-feature-engineering]] |
| 3 | Feature Engineering: `CustomFeatureCreator` + `ColumnTransformer` | 2→4 | [[sklearn-column-transformer-pipeline]] |
| 4 | Baseline: Logistic Regression + Random Forest, CV, feature importance | 2 | [[random-forest]] |
| 5 | 9 model theo AUPRC, XGBoost, SMOTE/ADASYN, Hyperopt, Keras + CTGAN | 3 | [[wk3-modelling-imbalance-deep-learning]] |
| 6 | Lưới 9 model × 6 chiến lược (54 tổ hợp) | 4 | [[wk4-model-selection-explainability-fairness-deployment]] |
| 7 | PCA, t-SNE, K-Means, DBSCAN, anomaly detection | 4 | [[pca-tsne-dimensionality-reduction]] |
| 8 | Kiểm tra trên test set thật → tuning cuối → lưu model | 4 | [[auprc]] |
| 9 | SHAP global + local | 4 | [[shap]] |
| 10 | FairLearn: đo lường, in-processing, post-processing | 4 | [[fairlearn]] |
| 11 | Deployment: `joblib` + khung Streamlit | 4 | [[wk4-notebook]] |

## Sợi chỉ xuyên suốt - <span class="en">The Throughline</span>

Cả 4 tuần chạy trên CÙNG 1 bộ dữ liệu (UCI Adult) qua CÙNG 1 chuỗi hàm `load_data_from_uci` →
`clean_y` → `generate_train_test_data` → `build_features`, nên mỗi cải tiến (model tốt hơn, xử lý
mất cân bằng, tuning, giải thích được, công bằng) đều đắp lên 1 nền móng cố định thay vì làm lại
từ đầu mỗi tuần. Đọc notebook này là cách nhanh nhất để thấy toàn cảnh [[crisp-dm]] của môn học
trong 1 file.
<br><span class="en">All 4 weeks run on the SAME dataset (UCI Adult) through the SAME chain of
functions `load_data_from_uci` → `clean_y` → `generate_train_test_data` → `build_features`, so
every improvement (better models, imbalance handling, tuning, explainability, fairness) builds on
a fixed foundation instead of starting over each week. Reading this notebook is the fastest way to
see the course's full [[crisp-dm]] picture in one file.</span>

Bài học trung tâm được giữ nguyên ở Part 8: AUPRC đo bằng CV trên dữ liệu đã resample (~0.96)
cao hơn hẳn AUPRC trên test set thật chưa resample (~0.80), nên chỉ số đáng tin để báo cáo hay
quyết định triển khai là chỉ số tính trên tập holdout chưa bị đụng tới (xem [[auprc]],
[[imbalanced-data-resampling]]).
<br><span class="en">The central lesson is kept in Part 8: AUPRC measured by CV on resampled data
(~0.96) is far higher than AUPRC on the real, never-resampled test set (~0.80), so the only
trustworthy metric for reporting or deployment decisions is one computed on an untouched holdout
set (see [[auprc]], [[imbalanced-data-resampling]]).</span>

## Khác biệt so với 4 notebook gốc - <span class="en">Differences from the Original Notebooks</span>

- Phạm vi dữ liệu lọc còn `native-country == 'United-States'` ngay trong `generate_train_test_data`
  (Part 3.1), đúng quyết định của [[wk2-notebook]].
  <br><span class="en">Data scope is filtered to `native-country == 'United-States'` inside
  `generate_train_test_data` (Part 3.1), following [[wk2-notebook]]'s decision.</span>
- Part 8 chọn train trên dữ liệu **gốc** (không resample) + `scale_pos_weight`, vì trên test set
  thật 2 phương án gần bằng nhau và phương án gốc đơn giản hơn.
  <br><span class="en">Part 8 trains on the **original** (non-resampled) data +
  `scale_pos_weight`, since both options score about the same on the real test set and the
  original one is simpler.</span>
- Part 10 chỉ dùng 1 thuộc tính nhạy cảm (sensitive feature) là `is_married` (bài gốc
  [[wk4-notebook]] xét nhiều nhóm hơn: `is_male`, `is_married`, `race_*`) và đo trên tập train
  (`best_X_train`); khi dùng thật nên đo lại trên test set.
  <br><span class="en">Part 10 uses a single sensitive feature, `is_married` (the original
  [[wk4-notebook]] examines more groups: `is_male`, `is_married`, `race_*`), and measures on the
  training set (`best_X_train`); for real use it should be re-measured on the test set.</span>

## Liên kết wiki - <span class="en">Wiki Links</span>

[[overview]] · [[crisp-dm]] · [[wk1-notebook]] · [[wk2-notebook]] · [[wk3-notebook]] ·
[[wk4-notebook]] · [[cumulative-quiz]]
