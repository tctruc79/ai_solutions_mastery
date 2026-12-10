---
type: week
title: "WK1 — Hiểu dữ liệu"
tags: [week, wk1]
created: 2026-12-08
updated: 2026-12-10
status: complete
---

## Tuần này ở đâu - <span class="en">Where this week fits</span>
Tuần mở đầu, bước 2 của CRISP-DM. Chưa sửa gì trong dữ liệu: chỉ tìm hiểu dữ liệu có gì, thiếu gì, lệch ở đâu, cột nào liên quan tới nhãn. Danh sách vấn đề cuối tuần là đầu vào của WK2. Bước CRISP-DM: 2.
<br><span class="en">The opening week, CRISP-DM step 2. Nothing in the data is changed yet: the goal is to learn what is there, what is missing, where it is skewed and which columns relate to the label. The issue list at the end is WK2's input. CRISP-DM step: 2.</span>

## Đọc theo thứ tự - <span class="en">Reading order</span>
| # | Trang | Nội dung |
|---|---|---|
| 1 | [[wk1-data-understanding]] | Bài giảng lý thuyết: định nghĩa, cơ chế, vì sao cần, ví dụ code |
| 2 | [[wk1-notebook]] | Notebook gốc của Cô (UCI Adult): cấu trúc, code, số liệu, lỗi trong code |
| 3 | [[wk1-practice]] | Thực hành trên UCI Bank Marketing: làm gì, sai gì, bản cải tiến |
| 4 | [[wk1-quiz]] | Tự kiểm tra cuối tuần |
| + | [[point-biserial-correlation]] · [[network-graph-categorical-eda]] · [[crisp-dm]] | Khái niệm của tuần |

## Từng bước làm gì - <span class="en">What each step does</span>
Các bước đi đúng heading của notebook, giống nhau ở bài giảng và bài thực hành.
<br><span class="en">The steps follow the notebook headings, identical in the lecture and the practice.</span>

| Bước | Làm gì, để làm gì | Kết quả |
|---|---|---|
| Setup and Installation | cài và nạp thư viện, hằng số, hàm dùng nhiều lần | môi trường chạy được |
| 1. Collect Initial Data | tải dữ liệu từ UCI bằng `fetch_ucirepo` | X, y và bảng mô tả biến |
| 2. Describe Data | kiểu dữ liệu, số thiếu, số giá trị khác nhau, nghĩa từng cột | bảng mô tả; các mã đặc biệt |
| 3. Explore Data | phân phối, tỉ lệ nhãn theo nhóm, tương quan (point-biserial, Cramér's V), mạng giữa hai cột chữ | cột mạnh, cột yếu |
| 4. Verify Data Quality | làm sạch nhãn, giá trị thiếu, ngoại lai, cột rò rỉ, ý tưởng feature | danh sách việc cho WK2 |

## Số liệu chính: bài giảng và thực hành - <span class="en">Key numbers: lecture and practice</span>

| | Bài giảng (UCI Adult) | Thực hành (Bank Marketing) |
|---|---|---|
| Số dòng × cột | 48,842 × 14 | 45,211 × 16 |
| Tỉ lệ lớp dương | >50K: 23.9% | yes: 11.7% |
| Vấn đề lớn nhất | nhãn viết 4 kiểu, `?` là thiếu | `duration` rò rỉ, `pdays = -1`, tên `day_of_week` sai |
| Tuổi | — | hình chữ U: 24.0% (18–25), ~10% (30–60), 40–45% (trên 60) |
| Kết quả | danh sách việc cho WK2 | 92/100 khi Cô chấm thử (không tính điểm) |

## Lỗi cần nhớ - <span class="en">Pitfalls to remember</span>
- Tạo nhãn 0/1 trước khi gộp `>50K.` và `>50K`: mọi tương quan sau đó bị lệch.
  <br><span class="en">Building the 0/1 label before merging `>50K.` and `>50K` skews every later correlation.</span>
- Chỉ dùng `isnull()` mà quên giá trị thiếu "ngụy trang" như `?` hoặc `-1`.
  <br><span class="en">Relying on `isnull()` and missing disguised gaps such as `?` or `-1`.</span>
- Tin tên cột mà không xem min/max (`day_of_week` thật ra là ngày 1–31).
  <br><span class="en">Trusting a column name without checking min/max (`day_of_week` is really day 1–31).</span>

## File của tuần - <span class="en">This week's files</span>
- Bài giảng · <span class="en">Lecture</span>: `raw/Lectures/honeyg_ai_practitioner_wk1_Data_Understanding.ipynb`; bản chạy được trên máy (vá như notebook gộp, giữ số ô gốc, có output): `lectures/wk1.ipynb`; trong notebook gộp `lectures/Lectures.ipynb`, heading **WK1**.
- Thực hành · <span class="en">Practice</span>: `practice/wk1.ipynb` (bản cải tiến của `raw/Assignments/wk1.ipynb`); trong notebook gộp `practice/Practices.ipynb`, heading **WK1**.
- Giải thích code từng dòng · <span class="en">Line-by-line walkthrough</span>: tab L1 và A1 của artifact "AI Solutions Mastery" (link ở [[overview]]).

[[overview|Trang chủ]] · [[2-WK2-chuan-bi-du-lieu/index|WK2 →]]
