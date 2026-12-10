---
type: week
title: "WK3 — So sánh model, XGBoost và dữ liệu mất cân bằng"
tags: [week, wk3]
created: 2026-12-08
updated: 2026-12-10
status: complete
---

## Tuần này ở đâu - <span class="en">Where this week fits</span>
Nối tiếp WK2: cùng Pipeline feature, nhưng đổi thước đo sang AUPRC, so sánh 9 model, đào sâu XGBoost, thử các cách xử lý mất cân bằng, tinh chỉnh bằng Hyperopt và thử mạng nơ-ron. Bước CRISP-DM: 4–5.
<br><span class="en">Builds on WK2: the same feature Pipeline, but the metric becomes AUPRC; 9 models are compared, XGBoost is studied in depth, imbalance fixes are tried, Hyperopt tunes, and a neural network is tested. CRISP-DM step: 4–5.</span>

## Đọc theo thứ tự - <span class="en">Reading order</span>
| # | Trang | Nội dung |
|---|---|---|
| 1 | [[wk3-modelling-imbalance-deep-learning]] | Bài giảng lý thuyết: định nghĩa, cơ chế, vì sao cần, ví dụ code |
| 2 | [[wk3-notebook]] | Notebook gốc của Cô (UCI Adult): cấu trúc, code, số liệu, lỗi trong code |
| 3 | [[wk3-practice]] | Thực hành trên UCI Bank Marketing: làm gì, sai gì, bản cải tiến |
| 4 | [[wk3-quiz]] | Tự kiểm tra cuối tuần |
| + | [[auprc]] · [[xgboost]] · [[imbalanced-data-resampling]] · [[hyperopt-tpe]] · [[ctgan]] | Khái niệm của tuần |

## Từng bước làm gì - <span class="en">What each step does</span>
Các bước đi đúng heading của notebook, giống nhau ở bài giảng và bài thực hành.
<br><span class="en">The steps follow the notebook headings, identical in the lecture and the practice.</span>

| Bước | Làm gì, để làm gì | Kết quả |
|---|---|---|
| Setup | thêm xgboost, imbalanced-learn, Hyperopt, Keras, CTGAN | thư viện mới |
| Feature Engineering · Part I | chạy lại Pipeline và model nền của WK2, thêm AUPRC | cùng dữ liệu WK2 |
| Part II: 9 models | so sánh 9 thuật toán bằng cùng fold và cùng AUPRC | bảng xếp hạng |
| XGBoost 1–2 | API gốc `xgb.train` 100 vòng như bài giảng; thực hành ghi AUPRC kiểm định sau từng vòng, model cuối | vòng tốt nhất, điểm test |
| Imbalanced Data 1–3 | SMOTE, ADASYN, undersampling, Hyperopt, model cuối | chiến lược tốt nhất |
| Deep Learning 1–2 | mạng Keras; undersampling và oversampling bằng CTGAN | so với model cây |

## Số liệu chính: bài giảng và thực hành - <span class="en">Key numbers: lecture and practice</span>

| | Bài giảng (UCI Adult) | Thực hành (Bank Marketing) |
|---|---|---|
| Model tốt nhất (CV) | XGBoost 0.7976 | Gradient Boosting 0.4218; XGBoost mặc định 0.3861 (đỉnh kiểm định ở vòng 9–46) |
| SMOTE | 0.959 (CV rò rỉ) | 0.9778 rò rỉ → 0.3863 đúng cách |
| CTGAN | 0.9639 (CV rò rỉ, WK4) | 0.9315 rò rỉ → 0.3064 đúng cách (khách giả mất tín hiệu `poutcome = success`) |
| Tốt nhất trên test | — | Gradient Boosting 0.4338, XGBoost tuned 0.4307 (chưa tune: 0.3982) |
| Mạng nơ-ron | 0.743 (5-fold) | 0.4286 (test); 5-fold: 0.4165, + CTGAN 0.2963 |

## Lỗi cần nhớ - <span class="en">Pitfalls to remember</span>
- Resample toàn bộ train rồi mới CV: fold validation chứa mẫu giả, AUPRC bị thổi phồng.
  <br><span class="en">Resampling all of train before CV: validation folds hold synthetic rows and AUPRC is inflated.</span>
- Đầu ra `tanh` với `categorical_crossentropy` cho loss NaN; đầu ra nhị phân là 1 nơ-ron sigmoid.
  <br><span class="en">A `tanh` output with `categorical_crossentropy` gives NaN loss; a binary output is one sigmoid neuron.</span>
- Theo dõi metric trên chính tập train trong `xgb.train`: đường cong tăng mãi nên không thấy overfitting; trên fold kiểm định, AUPRC đạt đỉnh sau khoảng 17 vòng rồi giảm.
  <br><span class="en">Monitoring the training set in `xgb.train`: the curve keeps rising, so overfitting stays hidden; on the validation folds AUPRC peaks after about 17 rounds and then falls.</span>

## File của tuần - <span class="en">This week's files</span>
- Bài giảng · <span class="en">Lecture</span>: `raw/Lectures/honeyg_ai-practitioner-wk3-Modelling-9 Supervised Learning-Deep Learning - SMOTE - ADASync - CTGANs.ipynb`; bản chạy được trên máy (vá như notebook gộp, giữ số ô gốc, có output): `lectures/wk3.ipynb`; trong notebook gộp `lectures/Lectures.ipynb`, heading **WK3**.
- Thực hành · <span class="en">Practice</span>: `practice/wk3.ipynb`; trong notebook gộp `practice/Practices.ipynb`, heading **WK3**.
- Giải thích code từng dòng · <span class="en">Line-by-line walkthrough</span>: tab L3 và A3 của artifact "AI Solutions Mastery" (link ở [[overview]]).

[[2-WK2-chuan-bi-du-lieu/index|← WK2]] · [[overview|Trang chủ]] · [[4-WK4-danh-gia-trien-khai/index|WK4 →]]
