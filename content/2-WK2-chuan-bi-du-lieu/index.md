---
type: week
title: "WK2 — Chuẩn bị dữ liệu, feature và model nền"
tags: [week, wk2]
created: 2026-12-08
updated: 2026-12-10
status: complete
---

## Tuần này ở đâu - <span class="en">Where this week fits</span>
Nối tiếp WK1: biến danh sách vấn đề thành quyết định cho từng cột, gói mọi bước vào một Pipeline học trên train, rồi dựng model nền. Pipeline này được WK3 và WK4 dùng lại nguyên vẹn. Bước CRISP-DM: 3–4.
<br><span class="en">Builds on WK1: turns the issue list into a decision per column, wraps every step in one Pipeline fitted on train, then builds baselines. WK3 and WK4 reuse this Pipeline unchanged. CRISP-DM step: 3–4.</span>

## Đọc theo thứ tự - <span class="en">Reading order</span>
| # | Trang | Nội dung |
|---|---|---|
| 1 | [[wk2-data-preparation-feature-engineering]] | Bài giảng lý thuyết: định nghĩa, cơ chế, vì sao cần, ví dụ code |
| 2 | [[wk2-notebook]] | Notebook gốc của Cô (UCI Adult): cấu trúc, code, số liệu, lỗi trong code |
| 3 | [[wk2-practice]] | Thực hành trên UCI Bank Marketing: làm gì, sai gì, bản cải tiến |
| 4 | [[wk2-quiz]] | Tự kiểm tra cuối tuần |
| + | [[sklearn-column-transformer-pipeline]] · [[hierarchical-clustering-categorical-grouping]] · [[logistic-regression]] · [[random-forest]] | Khái niệm của tuần |

## Từng bước làm gì - <span class="en">What each step does</span>
Các bước đi đúng heading của notebook, giống nhau ở bài giảng và bài thực hành.
<br><span class="en">The steps follow the notebook headings, identical in the lecture and the practice.</span>

| Bước | Làm gì, để làm gì | Kết quả |
|---|---|---|
| Setup | thêm hàm tải/chia dữ liệu và `CustomFeatureCreator` | khối Load All Functions dùng lại ở WK3–WK4 |
| Data Understanding in Short | nhắc lại phát hiện WK1 | danh sách vấn đề |
| Data Preparation 1–2 | tạo ID duy nhất, chọn phạm vi, tách tập test phân tầng TRƯỚC khi phân tích kỹ | train / test |
| 3–4. Format & Clean · Construct | quyết định từng cột: gộp nhóm (dendrogram), log, cờ 0/1 | danh sách feature |
| Feature Engineering | `CustomFeatureCreator` + `ColumnTransformer` trong một Pipeline | ma trận feature |
| Modelling 1–5 | Logistic Regression, Random Forest, báo cáo, CV, độ quan trọng feature | model nền để so sánh |

## Số liệu chính: bài giảng và thực hành - <span class="en">Key numbers: lecture and practice</span>

| | Bài giảng (UCI Adult) | Thực hành (Bank Marketing) |
|---|---|---|
| Train / test | 35,065 / 8,767 (người sinh ở Mỹ) | 36,168 / 9,043 |
| Số cột sau Pipeline | 19 | 14 (chỉ cờ) → 37 (thêm one-hot) |
| Model nền | F1 lớp >50K 0.64 (RF và LR) | AUPRC CV 10-fold 0.117 (luôn "no") → 0.407 (LR); RF mặc định 0.363 (overfitting) |
| Ngưỡng quyết định | — | 0.2 (F1 tốt nhất trên dự đoán out-of-fold); test: precision 0.463, recall 0.452 |
| Bài học | accuracy 83–84% che giấu lớp thiểu số | accuracy 88% chỉ bằng model luôn đoán "no" |

## Lỗi cần nhớ - <span class="en">Pitfalls to remember</span>
- Fit scaler hoặc gộp nhóm trên toàn bộ dữ liệu trước khi chia train/test.
  <br><span class="en">Fitting a scaler or grouping levels on all data before the train/test split.</span>
- `remainder="passthrough"` âm thầm giữ cột quên liệt kê.
  <br><span class="en">`remainder="passthrough"` silently keeps forgotten columns.</span>
- Báo accuracy mà không có mốc "luôn đoán lớp đa số".
  <br><span class="en">Reporting accuracy without an "always the majority class" baseline.</span>

## File của tuần - <span class="en">This week's files</span>
- Bài giảng · <span class="en">Lecture</span>: `raw/Lectures/honeyg_ai-practitioner-wk2-Data_Preparation_FeatureEngineering_Modelling.ipynb`; bản chạy được trên máy (vá như notebook gộp, giữ số ô gốc, có output): `lectures/wk2.ipynb`; trong notebook gộp `lectures/Lectures.ipynb`, heading **WK2**.
- Thực hành · <span class="en">Practice</span>: `practice/wk2.ipynb`; trong notebook gộp `practice/Practices.ipynb`, heading **WK2**.
- Giải thích code từng dòng · <span class="en">Line-by-line walkthrough</span>: tab L2 và A2 của artifact "AI Solutions Mastery" (link ở [[overview]]).

[[1-WK1-hieu-du-lieu/index|← WK1]] · [[overview|Trang chủ]] · [[3-WK3-modelling/index|WK3 →]]
