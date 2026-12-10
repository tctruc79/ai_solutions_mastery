---
aliases: ['overview']
type: overview
title: "AI Solutions Mastery"
tags: [overview, crisp-dm]
created: 2026-08-14
updated: 2026-12-10
status: complete
---

## Môn học này là gì - <span class="en">What this course is</span>

**AI Solutions Mastery / AI Practitioner Program** của [[maryam-miradi|Dr. Maryam Miradi]] dạy Machine Learning ứng dụng qua 4 notebook Jupyter, đi theo khung [[crisp-dm]] từ hiểu dữ liệu tới triển khai. Bài giảng dùng bộ UCI Adult (dự đoán thu nhập trên $50K, 23.9% dương); phần thực hành làm lại đúng các bước đó trên UCI Bank Marketing (dự đoán khách gửi tiền kỳ hạn, 11.7% dương).
<br><span class="en">**AI Solutions Mastery / AI Practitioner Program** by [[maryam-miradi|Dr. Maryam Miradi]] teaches applied Machine Learning through 4 Jupyter notebooks, following [[crisp-dm]] from data understanding to deployment. The lectures use UCI Adult (income above $50K, 23.9% positive); the practice redoes the same steps on UCI Bank Marketing (term-deposit subscription, 11.7% positive).</span>

## Bắt đầu từ đâu - <span class="en">Where to start</span>

Mới bắt đầu: mở [[0-lo-trinh-hoc/index|Lộ trình học A–Z]] trước. Mỗi tuần có một **trang tuần** (mục tiêu, từng bước làm gì, số liệu bài giảng so với thực hành, lỗi cần nhớ). Từ trang tuần đi tiếp theo thứ tự: bài giảng → notebook gốc → thực hành → tự kiểm tra.
<br><span class="en">New here: open [[0-lo-trinh-hoc/index|the A–Z study path]] first. Each week has a **week page** (goals, what each step does, lecture vs practice numbers, pitfalls). From the week page read in order: lecture → original notebook → practice → self-test.</span>

| Tuần | Trang tuần | Bài giảng (L) | Notebook gốc | Thực hành (A) | Tự kiểm tra |
|---|---|---|---|---|---|
| **A–Z** | [[0-lo-trinh-hoc/index\|Lộ trình học — bắt đầu ở đây]] | 41 bước theo thứ tự, bài giảng và thực hành song song từng mục, mỗi bước ghi mở gì, làm gì, xong khi nào; tới lúc gửi Cô chấm thử | | | |
| **WK1** | [[1-WK1-hieu-du-lieu/index\|Hiểu dữ liệu]] | [[wk1-data-understanding\|L1]] | [[wk1-notebook\|notebook]] | [[wk1-practice\|A1]] | [[wk1-quiz\|quiz]] |
| **WK2** | [[2-WK2-chuan-bi-du-lieu/index\|Chuẩn bị dữ liệu, feature, model nền]] | [[wk2-data-preparation-feature-engineering\|L2]] | [[wk2-notebook\|notebook]] | [[wk2-practice\|A2]] | [[wk2-quiz\|quiz]] |
| **WK3** | [[3-WK3-modelling/index\|So sánh model, XGBoost, mất cân bằng]] | [[wk3-modelling-imbalance-deep-learning\|L3]] | [[wk3-notebook\|notebook]] | [[wk3-practice\|A3]] | [[wk3-quiz\|quiz]] |
| **WK4** | [[4-WK4-danh-gia-trien-khai/index\|Chọn model, giải thích, công bằng, triển khai]] | [[wk4-model-selection-explainability-fairness-deployment\|L4]] | [[wk4-notebook\|notebook]] | [[wk4-practice\|A4]] | [[wk4-quiz\|quiz]] |
| **∑** | [[5-tong-hop/index\|Tổng hợp xuyên tuần]] | [[crisp-dm]] · [[unified-pipeline]] | | | [[cumulative-quiz\|quiz tổng hợp]] |
| **▶** | [[6-lam-lai-tu-dau/index\|Làm lại từ đầu]] | sườn bài 4 tuần cho một dataset mới | | | |

## Bốn tuần nối nhau thế nào - <span class="en">How the four weeks connect</span>

```mermaid
flowchart LR
    W1["WK1 · Hiểu dữ liệu<br/>Collect → Describe →<br/>Explore → Verify"]
    W2["WK2 · Chuẩn bị dữ liệu<br/>Pipeline feature<br/>+ model nền"]
    W3["WK3 · Modelling<br/>9 model, XGBoost,<br/>mất cân bằng, Keras"]
    W4["WK4 · Đánh giá & triển khai<br/>lưới model, không giám sát,<br/>SHAP, FairLearn, joblib"]
    W1 -->|"danh sách vấn đề"| W2 -->|"Pipeline + AUPRC"| W3 -->|"model ứng viên"| W4
```

- **WK1 → WK2:** danh sách vấn đề chất lượng dữ liệu trở thành quyết định cho từng cột.
  <br><span class="en">**WK1 → WK2:** the data-quality issue list becomes a decision per column.</span>
- **WK2 → WK3:** Pipeline feature được dùng lại nguyên vẹn; accuracy cao nhưng vô nghĩa nên WK3 đổi sang [[auprc]].
  <br><span class="en">**WK2 → WK3:** the feature Pipeline is reused unchanged; accuracy looks high but means little, so WK3 switches to [[auprc]].</span>
- **WK3 → WK4:** điểm CV rất cao sau khi resample bị kiểm tra lại trên tập test và lộ ra là rò rỉ; WK4 chọn model đúng cách, giải thích, kiểm tra công bằng rồi lưu để triển khai.
  <br><span class="en">**WK3 → WK4:** the very high CV scores after resampling are rechecked on the test set and turn out to be leakage; WK4 selects properly, explains, checks fairness and saves for deployment.</span>

## Tài liệu đi kèm - <span class="en">Companion material</span>

| Tài liệu | Ở đâu | Dùng để |
|---|---|---|
| Artifact "AI Solutions Mastery" | https://claude.ai/artifact/WSkgpMqK2pwK1EEsWDq6Ws | 14 tab: Lộ trình học A–Z (41 bước), L1–L4, A1–A4 (có giải thích code từng dòng cho toàn bộ notebook), Cả 4 tuần cho bài giảng và thực hành (giải thích 2 file gộp), Tổng hợp, Tự kiểm tra, Làm lại từ đầu |
| 4 notebook gốc của Cô | `raw/Lectures/` | bài giảng, không sửa |
| Notebook gộp bài giảng | `lectures/Lectures.ipynb` | đọc 4 tuần bài giảng một mạch; đã chạy lại trên máy với 9 chỗ vá, không ô nào lỗi |
| 4 notebook bài giảng chạy được | `lectures/wk1.ipynb` … `wk4.ipynb` | bản sao của notebook gốc với cùng chỗ vá và output máy, giữ nguyên số ô gốc |
| 4 notebook thực hành | `practice/wk1.ipynb` … `wk4.ipynb` | mỗi file tự chạy, nộp riêng được |
| Notebook gộp thực hành | `practice/Practices.ipynb` | 4 tuần thực hành một mạch, đã chạy từ trên xuống; output được chép về wk1–wk4 |
| Ứng dụng | `practice/app.py` + `practice/models/` | `streamlit run app.py` |

> [!note]
> Link public của artifact chỉ hiện bản mới sau khi cập nhật phiên bản trong menu Share.
> <br><span class="en">The artifact's public link shows a new version only after it is updated from the Share menu.</span>

## Cách wiki được sắp xếp - <span class="en">How the wiki is organised</span>

`0-lo-trinh-hoc/` là lộ trình học; mỗi tuần một thư mục (`1-WK1-…` tới `4-WK4-…`) chứa trang tuần, bài giảng, notebook gốc, thực hành, tự kiểm tra và thư mục `concepts/` của tuần đó; `5-tong-hop/` là phần xuyên tuần; `6-lam-lai-tu-dau/` là sườn bài; `people/` là giảng viên.
<br><span class="en">`0-lo-trinh-hoc/` is the study path; one folder per week (`1-WK1-…` to `4-WK4-…`) holds the week page, lecture, original notebook, practice, self-test and that week's `concepts/`; `5-tong-hop/` is the cross-week part; `6-lam-lai-tu-dau/` is the skeleton; `people/` is the instructor.</span>
