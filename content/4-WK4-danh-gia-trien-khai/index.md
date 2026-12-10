---
type: week
title: "WK4 — Chọn model, giải thích, công bằng và triển khai"
tags: [week, wk4]
created: 2026-12-08
updated: 2026-12-10
status: complete
---

## Tuần này ở đâu - <span class="en">Where this week fits</span>
Tuần cuối: con số tốt nhất có thật không, model dựa vào đâu, có công bằng không, và đưa vào dùng thế nào. Đây là tuần lộ ra điểm ngoặt của môn học: CV trên dữ liệu đã resample không phản ánh hiệu năng thật. Bước CRISP-DM: 5–6.
<br><span class="en">The final week: is the best number real, what drives the model, is it fair, and how is it used. This is where the course's turning point shows: CV on resampled data does not reflect real performance. CRISP-DM step: 5–6.</span>

## Đọc theo thứ tự - <span class="en">Reading order</span>
| # | Trang | Nội dung |
|---|---|---|
| 1 | [[wk4-model-selection-explainability-fairness-deployment]] | Bài giảng lý thuyết: định nghĩa, cơ chế, vì sao cần, ví dụ code |
| 2 | [[wk4-notebook]] | Notebook gốc của Cô (UCI Adult): cấu trúc, code, số liệu, lỗi trong code |
| 3 | [[wk4-practice]] | Thực hành trên UCI Bank Marketing: làm gì, sai gì, bản cải tiến |
| 4 | [[wk4-quiz]] | Tự kiểm tra cuối tuần |
| + | [[pca-tsne-dimensionality-reduction]] · [[kmeans-dbscan-clustering]] · [[anomaly-detection]] · [[shap]] · [[fairlearn]] | Khái niệm của tuần |

## Từng bước làm gì - <span class="en">What each step does</span>
Các bước đi đúng heading của notebook, giống nhau ở bài giảng và bài thực hành.
<br><span class="en">The steps follow the notebook headings, identical in the lecture and the practice.</span>

| Bước | Làm gì, để làm gì | Kết quả |
|---|---|---|
| Setup · Part I–II | nhắc lại WK3, thêm XGBoost với CTGAN | như WK3 |
| Part III | lưới model × chiến lược mất cân bằng | tổ hợp tốt nhất |
| Part IV | PCA, t-SNE, K-Means, DBSCAN, phát hiện dị thường | cấu trúc dữ liệu khi không nhìn nhãn |
| AI Explainability | SHAP toàn cục và cho từng người | feature quan trọng nhất |
| AI Fairness | FairLearn `MetricFrame` theo nhóm, rồi giảm thiên lệch | chênh lệch giữa nhóm |
| Deployment Pipeline | chọn, kiểm tra trên test, tune, lưu bằng joblib, app Streamlit | model triển khai |

## Số liệu chính: bài giảng và thực hành - <span class="en">Key numbers: lecture and practice</span>

| | Bài giảng (UCI Adult) | Thực hành (Bank Marketing) |
|---|---|---|
| Lưới | 54 tổ hợp | 9 model × 6 chiến lược = 54 tổ hợp như bài giảng, CV đúng; thắng: Gradient Boosting + ORIGINAL 0.4200 |
| Rò rỉ lộ ra | XGBoost + CTGAN: CV 0.9639, test 0.7951 < 0.8024 không resample | CTGAN: CV rò rỉ 0.70–0.93, đúng 0.16–0.33; SMOTE: rò rỉ 0.76–0.98, đúng 0.16–0.40 |
| Model triển khai | XGBoost (.pkl, chỉ model) | Gradient Boosting thắng CV, tune bằng Hyperopt, cả Pipeline + ngưỡng 0.2: test 0.4312 |
| Fairness | đo trên train | đo trên test; chênh TPR 0.498 → 0.068 (ThresholdOptimizer học out-of-fold) |

## Lỗi cần nhớ - <span class="en">Pitfalls to remember</span>
- `max(results, key=lambda x: x[1])` trên dict chọn theo ký tự thứ hai của tên model.
  <br><span class="en">`max(results, key=lambda x: x[1])` on a dict picks by the model name's second character.</span>
- Đo SHAP và fairness trên dữ liệu train (đã resample).
  <br><span class="en">Measuring SHAP and fairness on (resampled) training data.</span>
- Lưu model mà không lưu bước tạo feature: app không biến được dữ liệu thô thành feature.
  <br><span class="en">Saving the model without the feature step: the app cannot turn raw input into features.</span>

## File của tuần - <span class="en">This week's files</span>
- Bài giảng · <span class="en">Lecture</span>: `raw/Lectures/honeyg_ai-practitioner-wk4-model selection-ai explainability-Deployment-updatedv2.ipynb`; bản chạy được trên máy (vá như notebook gộp, giữ số ô gốc, có output): `lectures/wk4.ipynb`; trong notebook gộp `lectures/Lectures.ipynb`, heading **WK4**.
- Thực hành · <span class="en">Practice</span>: `practice/wk4.ipynb`, `practice/app.py`, `practice/models/`; trong notebook gộp `practice/Practices.ipynb`, heading **WK4**.
- Giải thích code từng dòng · <span class="en">Line-by-line walkthrough</span>: tab L4 và A4 của artifact "AI Solutions Mastery" (link ở [[overview]]).

[[3-WK3-modelling/index|← WK3]] · [[overview|Trang chủ]] · [[5-tong-hop/index|Tổng hợp →]]
