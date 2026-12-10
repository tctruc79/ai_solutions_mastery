---
type: guide
title: "Lộ trình học A–Z — Bắt đầu ở đây"
tags: [guide]
created: 2026-12-10
updated: 2026-12-10
status: complete
source_file: "artifact/content/00-start.txt"
---

Một đường duy nhất, đi từ Bước 1 tới Bước 41: học bài giảng của Cô và bài thực hành song song, từng mục một, rồi ôn cả 4 tuần và gửi Cô chấm thử. Mọi thứ cần học đều nằm trong artifact này và 2 notebook trên máy anh: `lectures/Lectures.ipynb` (bài giảng) và `practice/Practices.ipynb` (thực hành); không cần mở trang nào khác.
<br><span class="en">One single path, from Step 1 to Step 41: study her lectures and the practice side by side, one section at a time, then review all 4 weeks and send it to her for review. Everything to study is in this artifact and 2 notebooks on your machine: `lectures/Lectures.ipynb` (lectures) and `practice/Practices.ipynb` (practice); nothing else needs to be opened.</span>

## Cách đi lộ trình này - <span class="en">How to follow this path</span>

Đi đúng thứ tự từ Bước 1 xuống. Mỗi bước ghi ba thứ: **Mở** (tab nào, mục nào), **Làm** (đọc gì, chạy gì), **Xong khi** (thấy số nào, trả lời được câu gì). Chưa đạt "Xong khi" thì làm lại bước đó trước khi sang bước sau.
<br><span class="en">Go in order from Step 1 down. Each step says three things: **Open** (which tab, which section), **Do** (what to read, what to run), **Done when** (which numbers you see, which question you can answer). If "Done when" is not met, redo that step before moving on.</span>

**→** A. Chuẩn bị · Set up (1–3) → B. WK1 (4–10) → C. WK2 (11–17) → D. WK3 (18–25) → E. WK4 (26–35) → F. Ôn và gửi Cô · Review and submit (36–41)

| Phần<br><span class="en">Part</span> | Bước<br><span class="en">Steps</span> | Thời gian gợi ý<br><span class="en">Suggested time</span> | Xong phần khi<br><span class="en">Part done when</span> |
|---|---|---|---|
| A. Chuẩn bị<br><span class="en">A. Set up</span> | 1–3 | 1 buổi<br><span class="en">1 session</span> | Setup của hai notebook chạy không lỗi, anh dùng được các nút của artifact<br><span class="en">both notebooks' Setup runs cleanly and you can use the artifact's buttons</span> |
| B. WK1 Hiểu dữ liệu<br><span class="en">B. WK1 Data Understanding</span> | 4–10 | 2 buổi<br><span class="en">2 sessions</span> | nói được vì sao `duration` phải bỏ<br><span class="en">you can say why `duration` must go</span> |
| C. WK2 Chuẩn bị dữ liệu, Pipeline<br><span class="en">C. WK2 Preparation, Pipeline</span> | 11–17 | 2 buổi<br><span class="en">2 sessions</span> | tự viết lại Pipeline ra đúng 37 cột<br><span class="en">you rewrite the Pipeline and get 37 columns</span> |
| D. WK3 So sánh model, mất cân bằng<br><span class="en">D. WK3 Model comparison, imbalance</span> | 18–25 | 3 buổi<br><span class="en">3 sessions</span> | giải thích được 0.978 và 0.386<br><span class="en">you can explain 0.978 vs 0.386</span> |
| E. WK4 Chọn, giải thích, công bằng, triển khai<br><span class="en">E. WK4 Selection, explainability, fairness, deployment</span> | 26–35 | 4 buổi<br><span class="en">4 sessions</span> | app dự đoán được cho một khách<br><span class="en">the app predicts for a client</span> |
| F. Ôn cả 4 tuần và gửi Cô<br><span class="en">F. Review all 4 weeks and submit</span> | 36–41 | 2–3 buổi<br><span class="en">2–3 sessions</span> | email đã gửi<br><span class="en">the email is sent</span> |

> [!note]
> Một buổi khoảng 2–3 giờ, chỉ là gợi ý. Bí quá 20 phút ở một chỗ thì ghi lại và đi tiếp, hoặc hỏi em; đừng bỏ cả buổi vì một ô code.
> <br><span class="en">A session is about 2–3 hours, only a suggestion. Stuck for more than 20 minutes on one spot: note it and move on, or ask me; do not lose a whole session to one code cell.</span>

### Màn hình của artifact - <span class="en">The artifact's screen</span>

- **Thanh trên cùng, hàng 1:** WK1, WK2, WK3, WK4 chọn tuần; WK1–4 là hai file gộp; ∑ Tổng hợp, ? Tự kiểm tra, ▶ Làm lại từ đầu dùng ở Phần F.
   <br><span class="en">**Top bar, row 1:** WK1, WK2, WK3, WK4 pick the week; WK1–4 is the two combined files; ∑ Synthesis, ? Self-test and ▶ Start from scratch are for Part F.</span>
- **Thanh trên cùng, hàng 2:** nút **Bài giảng** (dữ liệu UCI Adult của Cô) và **Thực hành** (dữ liệu Bank Marketing của anh). Đang ở mục nào bên này, bấm nút kia sẽ nhảy sang đúng mục cùng tên bên kia.
   <br><span class="en">**Top bar, row 2:** the **Lecture** button (her UCI Adult data) and the **Practice** button (your Bank Marketing data). Whatever section you are in, pressing the other button jumps to the section of the same name on the other side.</span>
- **Mục lục bên trái:** các mục của tab, mục đang đọc được tô đậm. Trên điện thoại, bấm "☰ Mục lục" để mở.
   <br><span class="en">**Contents on the left:** the tab's sections, with the one you are reading highlighted. On a phone, press "☰ Contents" to open it.</span>
- **Mỗi tab tuần có hai lớp.** Lớp trên: các mục tóm tắt theo đúng heading của notebook (ý chính, code quan trọng, kết quả, cảnh báo). Lớp dưới, mục cuối cùng **"Giải thích code từng dòng"**: mọi ô code của notebook, mỗi dòng có lời giải thích, bấm "Kết quả khi chạy" để xem output thật.
   <br><span class="en">**Each week tab has two layers.** The top layer: summary sections under the notebook's own headings (main idea, key code, results, warnings). The bottom layer, the last section **"Line-by-line code walkthrough"**: every code cell of the notebook, each line explained, with "Output when run" to show the real output.</span>

- **Số ô trong bước:** mỗi bước ghi rõ chạy ô nào trong `Lectures.ipynb` và `Practices.ipynb`, đếm từ 0 như trong hai tab **WK1–4** (tab đó giải thích từng dòng của đúng hai file này, kèm số ô). Trong VS Code, mục **Outline** ở thanh Explorer bên trái liệt kê các heading của notebook: bấm để nhảy tới heading ghi trong bước, rồi chạy tới heading kế tiếp.
   <br><span class="en">**Cell numbers in a step:** each step names the cells to run in `Lectures.ipynb` and `Practices.ipynb`, counted from 0 as in the two **WK1–4** tabs (which explain every line of exactly these two files, with cell numbers). In VS Code, the **Outline** section of the Explorer sidebar lists the notebook's headings: click to jump to the heading the step names, then run up to the next heading.</span>

### Một bước học gồm 4 việc - <span class="en">One step is 4 things</span>

1. **Bài giảng:** mở tab của tuần, bấm "Bài giảng", đọc mục tóm tắt của bước. Rồi trong Mục lục, xuống "Giải thích code từng dòng" → heading cùng tên, đọc từng ô code và kết quả của nó.
   <br><span class="en">**Lecture:** open the week's tab, press "Lecture", read the step's summary section. Then in Contents, go down to "Line-by-line code walkthrough" → the heading of the same name, and read each code cell with its output.</span>
2. **Thực hành:** bấm "Thực hành", đọc cùng mục trên Bank Marketing. Chú ý các khung cảnh báo và chữ "(thêm)": đó là chỗ bài thực hành làm khác hoặc sửa bài giảng.
   <br><span class="en">**Practice:** press "Practice" and read the same section on Bank Marketing. Watch the warning boxes and the word "(added)": that is where the practice differs from or corrects the lecture.</span>
3. **Chạy:** trong VS Code, chạy các ô ghi ở dòng **Chạy** của bước bằng Shift+Enter, từng ô một: trước ở `Lectures.ipynb`, sau ở `Practices.ipynb`. Đọc output ngay khi ô chạy xong, so với số ở dòng "Xong khi".
   <br><span class="en">**Run:** in VS Code, run the cells named in the step's **Run** line with Shift+Enter, one at a time: first in `Lectures.ipynb`, then in `Practices.ipynb`. Read each output as the cell finishes and compare it with the "Done when" numbers.</span>
4. **Ghi:** một dòng vào sổ: hôm nay hiểu được gì, chỗ nào còn bí.
   <br><span class="en">**Note:** one line in your notes: what you understood today, what is still unclear.</span>

> [!note]
> Mỗi file là một mạch liền: tuần sau dùng tiếp biến của tuần trước, nên phải chạy từ trên xuống, không nhảy cóc. Hôm sau học tiếp: nếu chưa đóng VS Code thì kernel còn giữ biến; nếu đã đóng, bấm vào ô định học → nút **⋯** trên ô → **Execute Above Cells** để chạy lại mọi ô phía trên rồi học tiếp.
> <br><span class="en">Each file is one continuous run: a later week uses the earlier weeks' variables, so run top to bottom without skipping. To continue another day: if VS Code is still open the kernel keeps its variables; if it was closed, click the cell you are at → the cell's **⋯** button → **Execute Above Cells** to rerun everything above it, then go on.</span>

> [!warning]
> `Lectures.ipynb` là code của Cô: cả file chạy khoảng 67 phút, các ô chạy lâu nhất là ô 454 (FairLearn `ExponentiatedGradient`, khoảng 25 phút), Hyperopt (ô 294, 341, 442: khoảng 7, 4 và 5 phút) và lưới model (ô 435, 358: khoảng 6 và 4 phút); gần 270 ô còn lại cộng lại chỉ khoảng 8 phút; tới đó cứ để máy chạy (cắm sạc), trong lúc chờ thì đọc tab. Code của Cô không cố định seed ở mọi chỗ nên vài số có ngẫu nhiên (CTGAN, Hyperopt, mạng nơ-ron) có thể lệch nhẹ so với tab. Chạy lại sẽ ghi đè output đang lưu trong file; muốn lấy lại bản gốc thì gõ `git checkout lectures/Lectures.ipynb`.
> <br><span class="en">`Lectures.ipynb` is her code: the whole file takes about 67 minutes, the slowest cells are cell 454 (FairLearn `ExponentiatedGradient`, about 25 minutes), Hyperopt (cells 294, 341, 442: about 7, 4 and 5 minutes) and the model grids (cells 435, 358: about 6 and 4 minutes); the other ~270 cells add up to only about 8 minutes; let them run there (plugged in) and read the tab meanwhile. Her code does not fix the seed everywhere, so a few random numbers (CTGAN, Hyperopt, the neural network) may differ slightly from the tab. A rerun overwrites the outputs saved in the file; `git checkout lectures/Lectures.ipynb` brings the original back.</span>

## A. Chuẩn bị - <span class="en">A. Set up</span>

### Bước 1 — Nắm bài toán và 6 giai đoạn - <span class="en">Step 1 — The problem and the 6 phases</span>

**Làm:** đọc bảng dưới. Cả môn là MỘT dự án đi qua 6 giai đoạn (gọi là CRISP-DM); mỗi tuần làm một vài giai đoạn và giao sản phẩm cho tuần sau. Bài giảng làm trên UCI Adult (dự đoán thu nhập trên $50K/năm), bài thực hành làm y hệt các bước đó trên Bank Marketing (dự đoán khách có gửi tiền kỳ hạn không).
<br><span class="en">**Do:** read the table below. The whole course is ONE project going through 6 phases (called CRISP-DM); each week does one or two phases and hands its output to the next. The lecture works on UCI Adult (predicting income above $50K a year); the practice runs the very same steps on Bank Marketing (predicting whether a client takes a term deposit).</span>

| Giai đoạn<br><span class="en">Phase</span> | Tuần<br><span class="en">Week</span> | Làm gì<br><span class="en">What</span> | Sản phẩm giao tiếp<br><span class="en">Hands over</span> |
|---|---|---|---|
| 1. Hiểu bài toán<br><span class="en">1. Business understanding</span> | trước WK1<br><span class="en">before WK1</span> | dự đoán cái gì, cho ai, đo bằng gì<br><span class="en">what to predict, for whom, measured how</span> | một câu mô tả bài toán<br><span class="en">a one-line problem statement</span> |
| 2. Hiểu dữ liệu<br><span class="en">2. Data understanding</span> | WK1 | xem dữ liệu có gì, thiếu gì, lệch đâu<br><span class="en">see what the data holds, lacks, skews</span> | danh sách việc cần sửa<br><span class="en">a to-do list of fixes</span> |
| 3. Chuẩn bị dữ liệu<br><span class="en">3. Data preparation</span> | WK2 | sửa từng vấn đề, tạo feature, gói vào Pipeline<br><span class="en">fix each issue, build features, wrap in a Pipeline</span> | Pipeline dùng lại được<br><span class="en">a reusable Pipeline</span> |
| 4. Xây model<br><span class="en">4. Modelling</span> | WK2–WK3 | model nền, so nhiều model, xử lý mất cân bằng<br><span class="en">baselines, many models, imbalance handling</span> | vài model ứng viên<br><span class="en">a few candidate models</span> |
| 5. Đánh giá, chọn<br><span class="en">5. Evaluation</span> | WK4 | chọn model, giải thích, kiểm tra công bằng<br><span class="en">pick the model, explain it, check fairness</span> | một model đã kiểm tra trên test<br><span class="en">one model checked on test</span> |
| 6. Triển khai<br><span class="en">6. Deployment</span> | WK4 | lưu Pipeline, viết app<br><span class="en">save the Pipeline, write an app</span> | file model + app<br><span class="en">a model file + an app</span> |

> [!tip]
> Ba nguyên tắc xuyên suốt, cũng là ba lỗi hay gặp nhất: (1) không để dữ liệu test lọt vào lúc huấn luyện; (2) dữ liệu mất cân bằng thì đừng tin accuracy, dùng AUPRC; (3) luôn so với model nền "đoán bừa". Cả lộ trình sẽ quay lại ba điều này nhiều lần.
> <br><span class="en">Three principles throughout, which are also the three most common mistakes: (1) never let test data leak into training; (2) with imbalanced data, do not trust accuracy, use AUPRC; (3) always compare with a "naive guess" baseline. The path comes back to these three many times.</span>

**Xong khi:** nói được bằng lời: tuần nào làm giai đoạn nào, và bài thực hành dự đoán điều gì.
<br><span class="en">**Done when:** you can say which week does which phase, and what the practice predicts.</span>

### Bước 2 — Mở hai notebook trong VS Code - <span class="en">Step 2 — Open the two notebooks in VS Code</span>

**Làm:** môi trường `AIDS_Maryam_Miradi` đã được cài đủ thư viện cho cả bài giảng lẫn thực hành, kể cả CTGAN (em cài ngày 10/12). Anh chỉ cần mở file và chọn đúng môi trường.
<br><span class="en">**Do:** the `AIDS_Maryam_Miradi` environment already has every library for both the lectures and the practice, CTGAN included (installed on 10 Dec). You only need to open the files and pick that environment.</span>

1. Trong VS Code: File → Open Folder → thư mục môn học "AI Solutions Mastery".
   <br><span class="en">In VS Code: File → Open Folder → the course folder "AI Solutions Mastery".</span>
2. Mở `lectures/Lectures.ipynb` và `practice/Practices.ipynb`.
   <br><span class="en">Open `lectures/Lectures.ipynb` and `practice/Practices.ipynb`.</span>
3. Ở MỖI file, bấm nút **Select Kernel** (góc trên bên phải) → Python Environments → **AIDS_Maryam_Miradi**.
   <br><span class="en">In EACH file, press **Select Kernel** (top right) → Python Environments → **AIDS_Maryam_Miradi**.</span>

**Nếu sau này cần cài lại môi trường (chỉ khi cài máy mới)** · <span class="en">If the environment ever needs reinstalling (only on a new machine)</span>
```bash
conda activate AIDS_Maryam_Miradi      # scikit-learn, xgboost, imbalanced-learn, hyperopt,
                                       # tensorflow, shap, fairlearn, streamlit, ucimlrepo
pip install ctgan "pandas<3"           # CTGAN (WK3-WK4) needs PyTorch and pandas < 3
```

> [!note]
> Các ô `pip install ...` của Cô trong `Lectures.ipynb` (ô 4, 104, 253, 307, 422) chạy vô hại: thư viện đã có đủ nên pip chỉ báo "Requirement already satisfied".
> <br><span class="en">Her `pip install ...` cells in `Lectures.ipynb` (cells 4, 104, 253, 307, 422) are harmless: everything is already installed, so pip only reports "Requirement already satisfied".</span>

> [!note]
> Muốn xem riêng một tuần: `lectures/wk1.ipynb` … `wk4.ipynb` là bản chạy được của 4 notebook gốc của Cô (sửa như `Lectures.ipynb`, đánh số ô giống bản gốc và giống tab L1–L4, output lấy từ lần chạy `Lectures.ipynb` trên máy anh); `practice/wk1.ipynb` … `wk4.ipynb` là 4 tuần thực hành, output chép từ `Practices.ipynb`. Lộ trình này chỉ dùng hai file gộp.
> <br><span class="en">To look at one week on its own: `lectures/wk1.ipynb` … `wk4.ipynb` are runnable copies of her 4 original notebooks (patched like `Lectures.ipynb`, numbered like the originals and tabs L1–L4, with the outputs of your machine's `Lectures.ipynb` run); `practice/wk1.ipynb` … `wk4.ipynb` are the 4 practice weeks, with outputs copied from `Practices.ipynb`. This path only uses the two combined files.</span>

**Xong khi:** cả hai file đều hiện **AIDS_Maryam_Miradi** ở góc trên bên phải, và anh mở được ô 0 (mục lục) của mỗi file. Phần Setup sẽ chạy ở Bước 5.
<br><span class="en">**Done when:** both files show **AIDS_Maryam_Miradi** at the top right and you can open each file's cell 0 (the contents). Setup runs in Step 5.</span>

### Bước 3 — Làm quen artifact - <span class="en">Step 3 — Get to know the artifact</span>

1. Bấm **WK1** trên thanh trên, rồi **Bài giảng**. Trong Mục lục bấm "2. Mô tả dữ liệu".
   <br><span class="en">Press **WK1** in the top bar, then **Lecture**. In Contents press "2. Describe Data".</span>
2. Bấm **Thực hành**: màn hình nhảy sang mục "2. Mô tả dữ liệu" của bài thực hành. Bấm **Bài giảng** để quay lại.
   <br><span class="en">Press **Practice**: the screen jumps to "2. Describe Data" of the practice. Press **Lecture** to go back.</span>
3. Trong Mục lục, xuống mục cuối "Giải thích code từng dòng", mở một ô, bấm "Kết quả khi chạy".
   <br><span class="en">In Contents, go down to the last section, "Line-by-line code walkthrough", open a cell and press "Output when run".</span>
4. Chuẩn bị một sổ ghi chép (giấy hay file đều được).
   <br><span class="en">Start a notes file (paper or a file).</span>
**Xong khi:** anh chuyển qua lại Bài giảng ↔ Thực hành ở cùng một mục được, và tìm được phần giải thích từng dòng.
<br><span class="en">**Done when:** you can switch Lecture ↔ Practice at the same section and find the line-by-line walkthrough.</span>

## B. WK1 — Hiểu dữ liệu - <span class="en">B. WK1 — Data Understanding</span>

Tuần này chưa sửa gì trong dữ liệu, chỉ tìm hiểu: có gì, thiếu gì, lệch ở đâu, cột nào liên quan tới nhãn. Sản phẩm là danh sách việc cho WK2. Trong file: `Lectures.ipynb` ô 1–98, `Practices.ipynb` ô 1–63.
<br><span class="en">This week changes nothing in the data, it only investigates: what is there, what is missing, where it skews, which columns relate to the label. The output is the to-do list for WK2. In the files: `Lectures.ipynb` cells 1–98, `Practices.ipynb` cells 1–63.</span>

### Bước 4 — Tổng quan WK1 - <span class="en">Step 4 — WK1 overview</span>

- **Mở:** tab WK1 → Bài giảng → "Tổng quan"; rồi Thực hành → "Tổng quan".
   <br><span class="en">**Open:** tab WK1 → Lecture → "Overview"; then Practice → "Overview".</span>
- **Trong file:** `Lectures.ipynb` ô 0–1 · `Practices.ipynb` ô 0–3 (đọc, không có code): mục lục và lời giới thiệu tuần; ở `Practices.ipynb` có thêm ô "Grader's note".
   <br><span class="en">**In the files:** `Lectures.ipynb` cell 0–1 · `Practices.ipynb` cells 0–3 (read only, no code): the contents and the week's introduction; `Practices.ipynb` adds a "Grader's note" cell.</span>
- **Làm:** đọc bảng "Từng bước làm gì" ở cả hai bên: đó là bản đồ của 4 mục sắp học. Bên thực hành đọc thêm "Bài luyện tập làm tốt gì và nhận xét của Cô" (bài WK1 anh gửi Cô được 92/100).
   <br><span class="en">**Do:** read the "What each step does" table on both sides: it maps the 4 sections ahead. On the practice side also read "What the practice piece did well, and her comments" (your WK1 piece scored 92/100).</span>
- **Xong khi:** nói được hai bộ dữ liệu: UCI Adult 48,842 người, 23.9% có thu nhập trên $50K; Bank Marketing 45,211 khách, 11.7% gửi tiền.
   <br><span class="en">**Done when:** you can describe both datasets: UCI Adult, 48,842 people, 23.9% earn over $50K; Bank Marketing, 45,211 clients, 11.7% subscribe.</span>

### Bước 5 — Setup and Installation - <span class="en">Step 5 — Setup and Installation</span>

- **Mở:** WK1 → Bài giảng → "Setup and Installation"; rồi Thực hành, cùng mục.
   <br><span class="en">**Open:** WK1 → Lecture → "Setup and Installation"; then Practice, same section.</span>
- **Chạy:** `Lectures.ipynb` ô 2–11 · `Practices.ipynb` ô 4–12 (heading "Setup and Installation").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 2–11 · `Practices.ipynb` cells 4–12 (heading "Setup and Installation").</span>
- **Làm:** hiểu 4 khối mà notebook nào của Cô cũng có: Install Libraries, Load Libraries, Load Constants (hằng số như mã dataset, tên cột nhãn), Load All Functions (hàm dùng nhiều lần).
   <br><span class="en">**Do:** understand the 4 blocks every one of her notebooks has: Install Libraries, Load Libraries, Load Constants (constants such as the dataset id and the label name), Load All Functions (reusable helpers).</span>
- **Xong khi:** nói được vì sao `duration` đã được ghi vào hằng số "cột phải bỏ" ngay từ đầu (nó chỉ biết sau cuộc gọi).
   <br><span class="en">**Done when:** you can say why `duration` is put in a "column to drop" constant from the start (it is only known after the call).</span>

### Bước 6 — 1. Thu thập dữ liệu - <span class="en">Step 6 — 1. Collect Initial Data</span>

- **Mở:** WK1 → Bài giảng → "1. Thu thập dữ liệu ban đầu"; rồi Thực hành.
   <br><span class="en">**Open:** WK1 → Lecture → "1. Collect Initial Data"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 12–15 · `Practices.ipynb` ô 13–16 (heading "1. Collect Initial Data").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 12–15 · `Practices.ipynb` cells 13–16 (heading "1. Collect Initial Data").</span>
- **Làm:** xem cách tải dữ liệu từ kho UCI bằng `fetch_ucirepo` (bài giảng `id=2`, thực hành `id=222`).
   <br><span class="en">**Do:** see how data is loaded from UCI with `fetch_ucirepo` (lecture `id=2`, practice `id=222`).</span>
- **Xong khi:** máy anh in ra 45,211 dòng × 16 cột.
   <br><span class="en">**Done when:** your machine prints 45,211 rows × 16 columns.</span>

### Bước 7 — 2. Mô tả dữ liệu - <span class="en">Step 7 — 2. Describe Data</span>

- **Mở:** WK1 → Bài giảng → "2. Mô tả dữ liệu"; rồi Thực hành.
   <br><span class="en">**Open:** WK1 → Lecture → "2. Describe Data"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 16–27 · `Practices.ipynb` ô 17–26 (heading "2. Describe Data").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 16–27 · `Practices.ipynb` cells 17–26 (heading "2. Describe Data").</span>
- **Làm (bài giảng):** kiểu từng cột, số giá trị thiếu. Chú ý dữ liệu thiếu "ngụy trang": ngoài NaN còn dấu `?` (workclass 1,836 dòng) mà `isnull()` không đếm được.
   <br><span class="en">**Do (lecture):** each column's type and missing count. Watch the disguised missing values: besides NaN there is `?` (1,836 workclass rows), which `isnull()` cannot count.</span>
- **Làm (thực hành):** cột UCI gọi là `day_of_week` thật ra là ngày 1–31 trong tháng; `pdays = -1` nghĩa là "chưa từng liên hệ".
   <br><span class="en">**Do (practice):** the column UCI calls `day_of_week` is really the day of the month, 1–31; `pdays = -1` means "never contacted".</span>
- **Xong khi:** nói được ba kiểu dữ liệu thiếu ngụy trang: `?`, `unknown`, `-1`.
   <br><span class="en">**Done when:** you can name three kinds of disguised missing values: `?`, `unknown`, `-1`.</span>

### Bước 8 — 3.1 Khám phá tổng quát - <span class="en">Step 8 — 3.1 General Exploration</span>

- **Mở:** WK1 → Bài giảng → "3.1 Khám phá tổng quát" và "3.1.1 Khám phá nhanh hơn"; rồi Thực hành.
   <br><span class="en">**Open:** WK1 → Lecture → "3.1 General Exploration" and "3.1.1 Speed up Your Exploration"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 28–57 · `Practices.ipynb` ô 27–41 (heading "3.1 General Exploration").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 28–57 · `Practices.ipynb` cells 27–41 (heading "3.1 General Exploration").</span>
- **Làm:** xem phân phối từng cột và tỉ lệ nhãn dương theo từng nhóm. Bài giảng: capital-gain lệch phải nặng nên cần `log1p`. Thực hành: khách đã đồng ý ở chiến dịch trước đăng ký với tỉ lệ 64.7% (gấp 5.5 lần mức chung); tháng 5 gọi nhiều nhất nhưng tệ nhất.
   <br><span class="en">**Do:** look at each column's distribution and the positive rate per group. Lecture: capital-gain is heavily right-skewed, so it needs `log1p`. Practice: clients who said yes in the previous campaign subscribe at 64.7% (5.5 times the overall rate); May has the most calls but the worst rate.</span>
- **Xong khi:** chỉ ra được 3 cột liên quan mạnh nhất tới việc gửi tiền (poutcome, contact, month).
   <br><span class="en">**Done when:** you can point to the 3 columns most related to subscribing (poutcome, contact, month).</span>

### Bước 9 — 3.2 Tương quan và 3.3 Phân tích mạng - <span class="en">Step 9 — 3.2 Correlations and 3.3 Network Analysis</span>

- **Mở:** WK1 → Bài giảng → "3.2 Tương quan", "3.3 Khám phá nâng cao"; rồi Thực hành.
   <br><span class="en">**Open:** WK1 → Lecture → "3.2 Correlations", "3.3 Advance exploration"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 58–90 · `Practices.ipynb` ô 42–50 (heading "3.2 Correlations → 3.3").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 58–90 · `Practices.ipynb` cells 42–50 (heading "3.2 Correlations → 3.3").</span>
- **Làm:** học cách chọn thước đo tương quan theo kiểu biến: point-biserial (cột số với nhãn 0/1), Cramér's V (hai cột chữ). Bài giảng: education-num liên quan mạnh nhất, fnlwgt gần như không, nên WK2 bỏ fnlwgt. Đọc khung cảnh báo: code gốc tạo nhãn số trước khi làm sạch nhãn. Thực hành: bỏ -1 đi thì tương quan của pdays đổi dấu (+0.10 thành -0.15).
   <br><span class="en">**Do:** learn to pick the association measure by variable type: point-biserial (numeric column vs 0/1 label), Cramér's V (two text columns). Lecture: education-num relates most, fnlwgt hardly at all, so WK2 drops fnlwgt. Read the warning: the original code builds the numeric label before cleaning it. Practice: dropping -1 flips pdays' correlation (+0.10 to -0.15).</span>
- **Xong khi:** giải thích được vì sao một giá trị đặc biệt như -1 có thể đảo ngược kết luận.
   <br><span class="en">**Done when:** you can explain how a special value like -1 can reverse a conclusion.</span>

### Bước 10 — 4. Kiểm tra chất lượng, rồi tự kiểm tra WK1 - <span class="en">Step 10 — 4. Verify Data Quality, then the WK1 self-check</span>

- **Mở:** WK1 → Bài giảng → "4. Kiểm tra chất lượng dữ liệu"; rồi Thực hành.
   <br><span class="en">**Open:** WK1 → Lecture → "4. Verify Data Quality"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 91–98 · `Practices.ipynb` ô 51–63 (heading "4. Verify Data Quality").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 91–98 · `Practices.ipynb` cells 51–63 (heading "4. Verify Data Quality").</span>
- **Làm:** bài giảng gộp 4 cách viết nhãn thành 2, đổi `?` thành thiếu, điền giá trị (đọc lý do không nên điền bằng mode), ghi ý tưởng feature. Thực hành: luật kiểm tra miền giá trị, dữ liệu thiếu có mang thông tin, `duration` là cột rò rỉ; danh sách việc giao cho WK2.
   <br><span class="en">**Do:** the lecture merges 4 label spellings into 2, turns `?` into missing, imputes (read why mode imputation is risky), notes feature ideas. Practice: range rules, informative missingness, `duration` as a leakage column; the to-do list for WK2.</span>
- **Làm tiếp:** đọc "Lỗi thường gặp" và "Tự kiểm tra" ở cả hai bên; trả lời trước khi mở đáp án. Rồi tab **? Tự kiểm tra** → mục WK1.
   <br><span class="en">**Then:** read "Common mistakes" and "Self-check" on both sides; answer before opening the answers. Then the **? Self-test** tab → section WK1.</span>
- **Bài tập nhỏ:** notebook trống, không nhìn bài mẫu: tỉ lệ dương, số giá trị `unknown` mỗi cột, point-biserial của mọi cột số với nhãn, và 5 việc cần làm cho WK2.
   <br><span class="en">**Small exercise:** blank notebook, no peeking: positive rate, `unknown` count per column, point-biserial of every numeric column with the label, and 5 to-dos for WK2.</span>

> [!tip]
> Xong WK1 khi nói được: vì sao `duration` phải bỏ, vì sao `pdays = -1` là dữ liệu thiếu ngụy trang, vì sao `day_of_week` thật ra là ngày trong tháng.
> <br><span class="en">WK1 is done when you can say why `duration` must go, why `pdays = -1` is disguised missing data, and why `day_of_week` is really the day of the month.</span>

## C. WK2 — Chuẩn bị dữ liệu, Pipeline, model nền - <span class="en">C. WK2 — Preparation, Pipeline, baselines</span>

Tuần này sửa từng vấn đề trong danh sách của WK1 và gói mọi bước biến đổi vào một Pipeline. Pipeline này được dùng lại nguyên vẹn ở WK3 và WK4, nên đây là tuần phải hiểu kỹ nhất. Trong file: `Lectures.ipynb` ô 99–247, `Practices.ipynb` ô 64–160.
<br><span class="en">This week fixes each issue on WK1's list and wraps every transformation in one Pipeline. That Pipeline is reused unchanged in WK3 and WK4, so this is the week to understand most thoroughly. In the files: `Lectures.ipynb` cells 99–247, `Practices.ipynb` cells 64–160.</span>

### Bước 11 — Tổng quan WK2 - <span class="en">Step 11 — WK2 overview</span>

- **Mở:** tab WK2 → Bài giảng → "Tổng quan"; rồi Thực hành → "Tổng quan" và "Những gì đã sửa và vì sao".
   <br><span class="en">**Open:** tab WK2 → Lecture → "Overview"; then Practice → "Overview" and "What was changed and why".</span>
- **Trong file:** `Lectures.ipynb` ô 99 · `Practices.ipynb` ô 64–66 (đọc, không có code): mục lục và lời giới thiệu tuần; ở `Practices.ipynb` có thêm ô "Grader's note".
   <br><span class="en">**In the files:** `Lectures.ipynb` cell 99 · `Practices.ipynb` cells 64–66 (read only, no code): the contents and the week's introduction; `Practices.ipynb` adds a "Grader's note" cell.</span>
- **Làm:** đọc bảng "Từng bước làm gì" ở cả hai bên.
   <br><span class="en">**Do:** read the "What each step does" table on both sides.</span>
- **Xong khi:** nói được sản phẩm của tuần: một Pipeline nhận dữ liệu thô và trả ra ma trận số cho model.
   <br><span class="en">**Done when:** you can state the week's output: a Pipeline that takes raw data and returns a numeric matrix for the model.</span>

### Bước 12 — Setup và Hiểu dữ liệu tóm tắt - <span class="en">Step 12 — Setup and Data Understanding in Short</span>

- **Mở:** WK2 → Bài giảng → "Setup", "Hiểu dữ liệu tóm tắt"; rồi Thực hành.
   <br><span class="en">**Open:** WK2 → Lecture → "Setup", "Data Understanding in Short"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 100–123 · `Practices.ipynb` ô 67–81 (heading "Setup → Data Understanding in Short").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 100–123 · `Practices.ipynb` cells 67–81 (heading "Setup → Data Understanding in Short").</span>
- **Làm:** bài giảng: Load All Functions có thêm hàm tải và chia dữ liệu, và `CustomFeatureCreator`; thực hành: hàm tải dữ liệu, tóm tắt cột, đánh giá model. "Findings about Data" nhắc lại danh sách việc của WK1.
   <br><span class="en">**Do:** lecture: Load All Functions adds load/split helpers and `CustomFeatureCreator`; practice: helpers to load data, summarise columns, assess models. "Findings about Data" recaps WK1's to-do list.</span>
- **Xong khi:** các ô Setup chạy không lỗi và anh kể lại được 3 việc lớn trong danh sách của WK1.
   <br><span class="en">**Done when:** the Setup cells run cleanly and you can recall 3 big items from WK1's list.</span>

### Bước 13 — Chuẩn bị dữ liệu 1–2: tách tập test trước - <span class="en">Step 13 — Data Preparation 1–2: split off the test set first</span>

- **Mở:** WK2 → Bài giảng → "Chuẩn bị dữ liệu" → mục 1 và 2; rồi Thực hành.
   <br><span class="en">**Open:** WK2 → Lecture → "Data Preparation" → items 1 and 2; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 124–141 · `Practices.ipynb` ô 82–91 (heading "Data Preparation → 2. Select Data").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 124–141 · `Practices.ipynb` cells 82–91 (heading "Data Preparation → 2. Select Data").</span>
- **Làm:** tạo ID cho từng dòng, rồi chia train/test với `stratify=y` TRƯỚC khi phân tích kỹ. Từ đây tập test được khóa lại. Thực hành bỏ `duration` ngay ở bước này.
   <br><span class="en">**Do:** give each row an ID, then split train/test with `stratify=y` BEFORE any deeper analysis. From here the test set stays locked. The practice drops `duration` at this step.</span>
- **Xong khi:** máy in ra 36,168 dòng train và 9,043 dòng test, cả hai có 11.7% yes; và anh nói được vì sao nhìn tập test khi quyết định là rò rỉ dữ liệu.
   <br><span class="en">**Done when:** your machine prints 36,168 train and 9,043 test rows, both at 11.7% yes; and you can say why looking at the test set while deciding is data leakage.</span>

### Bước 14 — Chuẩn bị dữ liệu 3–4: quyết định cho từng cột - <span class="en">Step 14 — Data Preparation 3–4: a decision per column</span>

- **Mở:** WK2 → Bài giảng → "3. Định dạng và làm sạch dữ liệu", "4. Tạo dữ liệu mới"; rồi Thực hành.
   <br><span class="en">**Open:** WK2 → Lecture → "3. Format & Clean Data", "4. Construct Data"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 142–214 · `Practices.ipynb` ô 92–127 (heading "3. Format & Clean Data → 4. Construct Data").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 142–214 · `Practices.ipynb` cells 92–127 (heading "3. Format & Clean Data → 4. Construct Data").</span>
- **Làm:** mỗi cột một ô phân tích và một quyết định: gộp nhóm hiếm, nhóm nghề theo dendrogram (tính trên train), log cho cột lệch, tạo cờ 0/1. Thực hành dùng log có dấu cho `balance` vì có số âm.
   <br><span class="en">**Do:** one analysis cell and one decision per column: merge rare levels, group jobs with a dendrogram (computed on train), log skewed columns, build 0/1 flags. The practice uses a signed log for `balance` because it has negatives.</span>
- **Xong khi:** giải thích được vì sao dendrogram phải tính trên train chứ không trên toàn bộ dữ liệu.
   <br><span class="en">**Done when:** you can explain why the dendrogram must be computed on train, not on all the data.</span>

### Bước 15 — Feature Engineering: dựng Pipeline - <span class="en">Step 15 — Feature Engineering: build the Pipeline</span>

- **Mở:** WK2 → Bài giảng → "Feature Engineering"; rồi Thực hành.
   <br><span class="en">**Open:** WK2 → Lecture → "Feature Engineering"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 215–224 · `Practices.ipynb` ô 128–134 (heading "Feature Engineering").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 215–224 · `Practices.ipynb` cells 128–134 (heading "Feature Engineering").</span>
- **Làm:** đọc thật kỹ phần giải thích từng dòng của `CustomFeatureCreator` và `build_feature_pipeline()`: bước tạo feature + `ColumnTransformer` (scale cột số, one-hot cột chữ) gói trong một Pipeline. Bài giảng dùng `remainder='passthrough'` (giữ lặng lẽ mọi cột bị quên), thực hành dùng `remainder='drop'` và liệt kê đủ từng cột.
   <br><span class="en">**Do:** study the line-by-line walkthrough of `CustomFeatureCreator` and `build_feature_pipeline()`: the feature step + `ColumnTransformer` (scale numeric, one-hot text) wrapped in one Pipeline. The lecture uses `remainder='passthrough'` (silently keeps any forgotten column); the practice uses `remainder='drop'` and lists every column.</span>
- **Xong khi:** ma trận ra 37 cột (bài giảng: 19), và anh nói được vì sao Pipeline chỉ được `fit` trên train.
   <br><span class="en">**Done when:** the matrix has 37 columns (lecture: 19), and you can say why the Pipeline may only be `fit` on train.</span>

### Bước 16 — Modelling: model nền - <span class="en">Step 16 — Modelling: baselines</span>

- **Mở:** WK2 → Bài giảng → "Modelling" (mục 1–5); rồi Thực hành, gồm cả "3.3 Ngưỡng quyết định (thêm)".
   <br><span class="en">**Open:** WK2 → Lecture → "Modelling" (items 1–5); then Practice, including "3.3 The decision threshold (added)".</span>
- **Chạy:** `Lectures.ipynb` ô 225–247 · `Practices.ipynb` ô 135–160 (heading "Modelling → Next Week").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 225–247 · `Practices.ipynb` cells 135–160 (heading "Modelling → Next Week").</span>
- **Làm:** Random Forest và Logistic Regression, báo cáo phân loại, kiểm định chéo (cross-validation, CV), độ quan trọng feature. Bài giảng: accuracy 83–84% nghe tốt nhưng chỉ bắt được khoảng 60% người >50K. Thực hành thêm model "luôn đoán no" (Dummy) làm mốc, và chọn ngưỡng trên dự đoán out-of-fold của train, không trên test.
   <br><span class="en">**Do:** Random Forest and Logistic Regression, classification reports, cross-validation (CV), feature importance. Lecture: 83–84% accuracy sounds good but catches only about 60% of the >50K people. The practice adds an "always no" model (Dummy) as the floor, and picks the threshold on train's out-of-fold predictions, not on test.</span>
- **Xong khi:** máy in ra: Dummy accuracy 0.883 nhưng AUPRC 0.117; Random Forest AUPRC 0.375, Logistic Regression 0.413.
   <br><span class="en">**Done when:** your machine prints: Dummy accuracy 0.883 but AUPRC 0.117; Random Forest AUPRC 0.375, Logistic Regression 0.413.</span>

### Bước 17 — Tự kiểm tra WK2 - <span class="en">Step 17 — WK2 self-check</span>

- **Làm:** đọc "Tuần sau", "Lỗi thường gặp", "Tự kiểm tra" ở cả hai bên; rồi tab **? Tự kiểm tra** → mục WK2.
   <br><span class="en">**Do:** read "Next Week", "Common mistakes", "Self-check" on both sides; then the **? Self-test** tab → section WK2.</span>
- **Bài tập nhỏ:** notebook trống, tự viết lại `CustomFeatureCreator` và `build_feature_pipeline()`, kiểm tra ma trận ra đúng 37 cột.
   <br><span class="en">**Small exercise:** in a blank notebook, rewrite `CustomFeatureCreator` and `build_feature_pipeline()` and check the matrix has exactly 37 columns.</span>

> [!tip]
> Xong WK2 khi giải thích được: vì sao luôn đoán "no" đã có accuracy 88% mà AUPRC chỉ 0.117, và vì sao Pipeline chỉ được `fit` trên train.
> <br><span class="en">WK2 is done when you can explain why always guessing "no" scores 88% accuracy yet only 0.117 AUPRC, and why the Pipeline may only be `fit` on train.</span>

## D. WK3 — So sánh model, XGBoost, mất cân bằng - <span class="en">D. WK3 — Model comparison, XGBoost, imbalance</span>

Tuần này đổi thước đo sang AUPRC, so 9 model trên cùng các fold, học sâu XGBoost và thử các cách xử lý mất cân bằng. Bài học lớn nhất của cả môn nằm ở Bước 22. Trong file: `Lectures.ipynb` ô 248–301, `Practices.ipynb` ô 161–236. Các ô CTGAN và Hyperopt chạy lâu, cứ để máy chạy.
<br><span class="en">This week switches the metric to AUPRC, compares 9 models on the same folds, studies XGBoost and tries ways to handle imbalance. The biggest lesson of the course is in Step 22. In the files: `Lectures.ipynb` cells 248–301, `Practices.ipynb` cells 161–236. The CTGAN and Hyperopt cells are slow; let them run.</span>

### Bước 18 — Tổng quan và Setup WK3 - <span class="en">Step 18 — WK3 overview and Setup</span>

- **Mở:** tab WK3 → Bài giảng → "Tổng quan", "Setup"; rồi Thực hành → "Tổng quan", "Những gì đã sửa và vì sao", "Setup".
   <br><span class="en">**Open:** tab WK3 → Lecture → "Overview", "Setup"; then Practice → "Overview", "What was changed and why", "Setup".</span>
- **Chạy:** `Lectures.ipynb` ô 248–259 · `Practices.ipynb` ô 161–174 (heading "Setup").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 248–259 · `Practices.ipynb` cells 161–174 (heading "Setup").</span>
- **Làm:** thư viện mới tuần này: xgboost, imbalanced-learn, Hyperopt, Keras, CTGAN. Load All Functions của thực hành chứa lại nguyên code feature của WK2, để notebook tự chạy một mình.
   <br><span class="en">**Do:** the new libraries this week: xgboost, imbalanced-learn, Hyperopt, Keras, CTGAN. The practice's Load All Functions carries WK2's feature code unchanged, so the notebook runs on its own.</span>
- **Xong khi:** Setup của WK3 chạy không lỗi ở cả hai file (có nạp `ctgan`).
   <br><span class="en">**Done when:** WK3's Setup runs cleanly in both files (it loads `ctgan`).</span>

### Bước 19 — Feature Engineering và Modelling Part I: thước đo AUPRC - <span class="en">Step 19 — Feature Engineering and Modelling Part I: the AUPRC metric</span>

- **Mở:** WK3 → Bài giảng → "Feature Engineering", "Modelling Part I"; rồi Thực hành.
   <br><span class="en">**Open:** WK3 → Lecture → "Feature Engineering", "Modelling Part I"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 260–280 · `Practices.ipynb` ô 175–197 (heading "Feature Engineering → Modelling Part I").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 260–280 · `Practices.ipynb` cells 175–197 (heading "Feature Engineering → Modelling Part I").</span>
- **Làm:** Pipeline của WK2 chạy lại y nguyên; điểm mới là AUPRC (diện tích dưới đường precision–recall). Model đoán bừa có AUPRC bằng tỉ lệ lớp dương: 0.24 ở bài giảng, 0.117 ở thực hành.
   <br><span class="en">**Do:** WK2's Pipeline reruns unchanged; what is new is AUPRC (the area under the precision–recall curve). A random guess scores AUPRC equal to the positive rate: 0.24 in the lecture, 0.117 in the practice.</span>
- **Xong khi:** giải thích được vì sao AUPRC hợp với lớp dương hiếm hơn accuracy và ROC-AUC.
   <br><span class="en">**Done when:** you can explain why AUPRC suits a rare positive class better than accuracy and ROC-AUC.</span>

### Bước 20 — Modelling Part II: so sánh 9 model - <span class="en">Step 20 — Modelling Part II: comparing 9 models</span>

- **Mở:** WK3 → Bài giảng → "So sánh 9 model khác nhau"; rồi Thực hành.
   <br><span class="en">**Open:** WK3 → Lecture → "Comparison of 9 Different Models"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 281–283 · `Practices.ipynb` ô 198–201 (heading "Comparison of 9 Different Models").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 281–283 · `Practices.ipynb` cells 198–201 (heading "Comparison of 9 Different Models").</span>
- **Làm:** 9 thuật toán chấm trên cùng các fold, cùng AUPRC. Đọc "Đọc bảng" để biết vì sao Decision Tree thấp nhất và AdaBoost yếu. Thực hành đặt mỗi model trong `Pipeline(prep → model)`.
   <br><span class="en">**Do:** 9 algorithms scored on the same folds with the same AUPRC. Read "Reading the table" for why Decision Tree is lowest and AdaBoost weak. The practice wraps each model in `Pipeline(prep → model)`.</span>
- **Xong khi:** nói được model nào dẫn đầu (bài giảng: XGBoost 0.7976, hai model boosting đứng đầu; thực hành: Gradient Boosting 0.4218, rồi Logistic Regression 0.4047).
   <br><span class="en">**Done when:** you can say which model leads (lecture: XGBoost 0.7976, the two boosting models on top; practice: Gradient Boosting 0.4218, then Logistic Regression 0.4047).</span>

### Bước 21 — XGBoost 1–2 - <span class="en">Step 21 — XGBoost 1–2</span>

- **Mở:** WK3 → Bài giảng → "XGBoost — 1." và "XGBoost — 2."; rồi Thực hành.
   <br><span class="en">**Open:** WK3 → Lecture → "XGBoost — 1." and "XGBoost — 2."; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 284–289 · `Practices.ipynb` ô 202–211 (heading "XGBoost 1–2").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 284–289 · `Practices.ipynb` cells 202–211 (heading "XGBoost 1–2").</span>
- **Làm:** `xgb.train` 100 vòng như bài giảng. Bài giảng chỉ theo dõi AUPRC trên chính dữ liệu train, nên đường cong tăng mãi. Thực hành chạy trong 10 fold và ghi AUPRC trên phần kiểm định sau từng vòng: đỉnh nằm ở vòng 9–46 (trung vị 17), sau đó model overfitting.
   <br><span class="en">**Do:** `xgb.train` for the lecture's 100 rounds. The lecture only watches AUPRC on its own training data, so the curve keeps rising. The practice runs inside 10 folds and records validation AUPRC after every round: the peak lies at rounds 9–46 (median 17), after which the model overfits.</span>
- **Xong khi:** máy in ra AUPRC kiểm định 0.386 sau 100 vòng và AUPRC test 0.398, và anh chỉ được trên đồ thị fold 1 chỗ đường train và đường kiểm định tách nhau.
   <br><span class="en">**Done when:** your machine prints a validation AUPRC of 0.386 after 100 rounds and a test AUPRC of 0.398, and you can point to where the training and validation curves part in the fold-1 plot.</span>

### Bước 22 — Mất cân bằng 1: bài học lớn nhất của môn - <span class="en">Step 22 — Imbalanced Data 1: the course's biggest lesson</span>

- **Mở:** WK3 → Bài giảng → "XGBoost cho dữ liệu mất cân bằng — 1."; rồi Thực hành.
   <br><span class="en">**Open:** WK3 → Lecture → "XGBoost for Imbalanced Data — 1."; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 290–292 · `Practices.ipynb` ô 212–215 (heading "XGBoost for Imbalanced Data → 1.").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 290–292 · `Practices.ipynb` cells 212–215 (heading "XGBoost for Imbalanced Data → 1.").</span>
- **Làm:** SMOTE, ADASYN, undersampling, CTGAN. Bài giảng resample TOÀN BỘ train rồi mới CV, nên điểm 0.95+ là ảo. Thực hành đo hai cách cho cùng model: SMOTE 0.978 (rò rỉ) so với 0.386 (đúng, sampler nằm trong Pipeline); CTGAN 0.9315 so với 0.3064. Ô này của thực hành chạy khoảng 5 phút vì CTGAN train một GAN cho mỗi fold.
   <br><span class="en">**Do:** SMOTE, ADASYN, undersampling, CTGAN. The lecture resamples ALL of train before CV, so its 0.95+ scores are illusory. The practice measures the same model two ways: SMOTE 0.978 (leaky) vs 0.386 (correct, sampler inside the Pipeline); CTGAN 0.9315 vs 0.3064. This practice cell takes about 5 minutes because CTGAN trains a GAN for every fold.</span>

> [!tip]
> Resample phải nằm BÊN TRONG từng fold: nếu làm trước, fold kiểm định chứa điểm giả nội suy từ điểm ở fold train, và tỉ lệ lớp thành 50/50, nên điểm tự cao lên.
> <br><span class="en">Resampling must happen INSIDE each fold: done beforehand, the validation fold holds synthetic points interpolated from training-fold points and a 50/50 class ratio, so the score inflates by itself.</span>

- **Xong khi:** giải thích được bằng lời vì sao cùng một model mà 0.978 và 0.386.
   <br><span class="en">**Done when:** you can explain in words why the same model scores 0.978 and 0.386.</span>

### Bước 23 — Mất cân bằng 2–3: Hyperopt - <span class="en">Step 23 — Imbalanced Data 2–3: Hyperopt</span>

- **Mở:** WK3 → Bài giảng → "XGBoost cho dữ liệu mất cân bằng — 2." và "— 3."; rồi Thực hành.
   <br><span class="en">**Open:** WK3 → Lecture → "XGBoost for Imbalanced Data — 2." and "— 3."; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 293–296 · `Practices.ipynb` ô 216–222 (heading "2. Hyperparameter Tunning with Hyperopt → 3."). Ô 294 của Cô chạy khoảng 7 phút trên máy anh (trên Colab của Cô mất 37 phút); ô Hyperopt của thực hành khoảng 5 phút.
   <br><span class="en">**Run:** `Lectures.ipynb` cells 293–296 · `Practices.ipynb` cells 216–222 (heading "2. Hyperparameter Tunning with Hyperopt → 3."). Her cell 294 runs about 7 minutes on your machine (37 minutes on her Colab); the practice's Hyperopt cell about 5 minutes.</span>
- **Làm:** Hyperopt tự tìm tham số tốt. Bài giảng: 50 lượt (37 phút trên Colab, khoảng 7 phút trên máy anh), AUPRC 0.959 lên 0.9635, nhưng tune trên dữ liệu SMOTE rò rỉ nên tối ưu đúng cái lỗi đo lường. Thực hành dùng đúng không gian tìm và 50 lượt của bài giảng, nhưng tune trên CV đúng.
   <br><span class="en">**Do:** Hyperopt searches good parameters. Lecture: 50 trials (37 minutes on Colab, about 7 on your machine), AUPRC 0.959 to 0.9635, but tuned on leaky SMOTE data, so it optimises the measurement error itself. The practice uses the lecture's search space and 50 trials, but tunes on correct CV.</span>
- **Xong khi:** máy in ra CV khoảng 0.426 và test 0.4307.
   <br><span class="en">**Done when:** your machine prints CV about 0.426 and test 0.4307.</span>

### Bước 24 — Deep Learning 1–2 và tổng kết test - <span class="en">Step 24 — Deep Learning 1–2 and the test summary</span>

- **Mở:** WK3 → Bài giảng → "Deep Learning — 1." và "— 2."; rồi Thực hành, thêm "Tổng kết trên tập test (thêm)".
   <br><span class="en">**Open:** WK3 → Lecture → "Deep Learning — 1." and "— 2."; then Practice, plus "Summary on the test set (added)".</span>
- **Chạy:** `Lectures.ipynb` ô 297–301 · `Practices.ipynb` ô 223–236 (heading "Deep Learning → Summary").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 297–301 · `Practices.ipynb` cells 223–236 (heading "Deep Learning → Summary").</span>
- **Làm:** mạng nơ-ron bằng Keras. Bài giảng: lớp ra `tanh` với `categorical_crossentropy` cho `loss: nan`, mạng chỉ đoán một lớp. Thực hành dùng 1 nơ-ron sigmoid. CTGAN sinh 27,706 khách yes giả nhưng làm mất tín hiệu mạnh nhất (chiến dịch trước thành công: 3.2% so với 18.4% thật).
   <br><span class="en">**Do:** a Keras neural network. Lecture: a `tanh` output with `categorical_crossentropy` gives `loss: nan` and the network predicts one class only. The practice uses one sigmoid neuron. CTGAN generates 27,706 fake yes clients but loses the strongest signal (previous campaign success: 3.2% vs 18.4% real).</span>
- **Xong khi:** máy in ra MLP test 0.4286 và bảng 9 model trên test trong khoảng 0.318–0.434.
   <br><span class="en">**Done when:** your machine prints MLP test 0.4286 and the 9-model test table within 0.318–0.434.</span>

### Bước 25 — Tự kiểm tra WK3 - <span class="en">Step 25 — WK3 self-check</span>

- **Làm:** "Lỗi thường gặp" và "Tự kiểm tra" ở cả hai bên; tab **? Tự kiểm tra** → mục WK3.
   <br><span class="en">**Do:** "Common mistakes" and "Self-check" on both sides; the **? Self-test** tab → section WK3.</span>
- **Bài tập nhỏ:** trên Bank Marketing, đo AUPRC của SMOTE theo hai cách (resample trước CV, và trong `imblearn` Pipeline), viết 3 câu giải thích vì sao hai số chênh nhau.
   <br><span class="en">**Small exercise:** on Bank Marketing, measure SMOTE's AUPRC both ways (resample before CV, and inside an `imblearn` Pipeline) and write 3 sentences on why the numbers differ.</span>

> [!tip]
> Xong WK3 khi giải thích được bằng lời vì sao resample phải nằm TRONG từng fold.
> <br><span class="en">WK3 is done when you can explain in words why resampling must happen INSIDE each fold.</span>

## E. WK4 — Chọn model, giải thích, công bằng, triển khai - <span class="en">E. WK4 — Selection, explainability, fairness, deployment</span>

Tuần dài nhất. Câu hỏi của tuần: con số tốt nhất có thật không, model dựa vào đâu, có công bằng không, và dùng nó thế nào. Trong file: `Lectures.ipynb` ô 302–459, `Practices.ipynb` ô 237–377.
<br><span class="en">The longest week. Its questions: is the best number real, what does the model rely on, is it fair, and how is it used. In the files: `Lectures.ipynb` cells 302–459, `Practices.ipynb` cells 237–377.</span>

### Bước 26 — Tổng quan, Setup, Part I–II - <span class="en">Step 26 — Overview, Setup, Part I–II</span>

- **Mở:** tab WK4 → Bài giảng → "Tổng quan", "Setup", "Feature Engineering", "Modelling Part I", "Modelling Part II"; rồi Thực hành, thêm "Những gì đã sửa và vì sao".
   <br><span class="en">**Open:** tab WK4 → Lecture → "Overview", "Setup", "Feature Engineering", "Modelling Part I", "Modelling Part II"; then Practice, plus "What was changed and why".</span>
- **Chạy:** `Lectures.ipynb` ô 302–354 · `Practices.ipynb` ô 237–305 (heading "Setup → Modelling Part II").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 302–354 · `Practices.ipynb` cells 237–305 (heading "Setup → Modelling Part II").</span>
- **Làm:** phần lớn là nhắc lại WK3. Điểm mới: XGBoost + CTGAN. Bài giảng: CV 0.9639 nhưng test chỉ 0.7951, còn thấp hơn 0.8024 khi không resample.
   <br><span class="en">**Do:** mostly a recap of WK3. New: XGBoost + CTGAN. Lecture: CV 0.9639 but test only 0.7951, even lower than 0.8024 without resampling.</span>
- **Xong khi:** nói được vì sao CV cao mà test thấp chính là bài học của Bước 22.
   <br><span class="en">**Done when:** you can say why high CV with low test is exactly Step 22's lesson.</span>

### Bước 27 — Modelling Part III: lưới model × chiến lược - <span class="en">Step 27 — Modelling Part III: the model × strategy grid</span>

- **Mở:** WK4 → Bài giảng → "Modelling Part III"; rồi Thực hành.
   <br><span class="en">**Open:** WK4 → Lecture → "Modelling Part III"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 355–360 · `Practices.ipynb` ô 306–311 (heading "Modelling Part III"). Ô lưới 308 của thực hành mất khoảng 15 phút.
   <br><span class="en">**Run:** `Lectures.ipynb` cells 355–360 · `Practices.ipynb` cells 306–311 (heading "Modelling Part III"). The practice grid (cell 308) takes about 15 minutes.</span>
- **Làm:** thử mọi tổ hợp model × cách xử lý mất cân bằng (9 model × 6 chiến lược = 54 tổ hợp, như bài giảng). Thực hành đo CV đúng, kèm CV rò rỉ cho SMOTE và CTGAN để thấy chọn theo CV rò rỉ sẽ chọn đúng tổ hợp tệ nhất.
   <br><span class="en">**Do:** try every model × imbalance-strategy combination (9 models × 6 strategies = 54, as in the lecture). The practice uses correct CV, with leaky CV for SMOTE and CTGAN alongside, to show that picking by leaky CV picks the worst combinations.</span>
- **Xong khi:** máy cho tổ hợp thắng Gradient Boosting + ORIGINAL (không resample) 0.4200, và anh nói được kết luận: trên dữ liệu này, cách xử lý mất cân bằng tốt nhất là giữ dữ liệu thật và chỉnh ngưỡng.
   <br><span class="en">**Done when:** your run shows the winner Gradient Boosting + ORIGINAL (no resampling) at 0.4200, and you can state the conclusion: on this data the best imbalance treatment is to keep real data and tune the threshold.</span>

### Bước 28 — Modelling Part IV: học không giám sát - <span class="en">Step 28 — Modelling Part IV: unsupervised learning</span>

- **Mở:** WK4 → Bài giảng → "Modelling Part IV" (PCA, t-SNE, K-Means · DBSCAN, phát hiện dị thường); rồi Thực hành.
   <br><span class="en">**Open:** WK4 → Lecture → "Modelling Part IV" (PCA, t-SNE, K-Means · DBSCAN, anomaly detection); then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 361–390 · `Practices.ipynb` ô 312–334 (heading "Modelling Part IV").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 361–390 · `Practices.ipynb` cells 312–334 (heading "Modelling Part IV").</span>
- **Làm:** xem dữ liệu có cấu trúc gì khi không nhìn nhãn: giảm chiều để vẽ, phân cụm, tìm điểm bất thường. Đọc khung cảnh báo về k=3 và k=10 trong bài giảng.
   <br><span class="en">**Do:** see what structure the data has without the label: reduce dimensions to plot, cluster, find outliers. Read the lecture warning about k=3 vs k=10.</span>
- **Xong khi:** nói được vì sao phát hiện dị thường thua model có giám sát (thực hành: Autoencoder 0.261 so với 0.429): khách gửi tiền không "bất thường", họ chỉ khác.
   <br><span class="en">**Done when:** you can say why anomaly detection loses to the supervised model (practice: Autoencoder 0.261 vs 0.429): clients who subscribe are not "abnormal", only different.</span>

### Bước 29 — AI Explainability: SHAP - <span class="en">Step 29 — AI Explainability: SHAP</span>

- **Mở:** WK4 → Bài giảng → "AI Explainability"; rồi Thực hành.
   <br><span class="en">**Open:** WK4 → Lecture → "AI Explainability"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 391–404 · `Practices.ipynb` ô 335–342 (heading "AI Explainability").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 391–404 · `Practices.ipynb` cells 335–342 (heading "AI Explainability").</span>
- **Làm:** SHAP toàn cục (feature nào quan trọng với cả model) và cục bộ (vì sao model chấm một khách cụ thể như vậy). Bài giảng tính SHAP trên dữ liệu đã CTGAN; thực hành tính trên tập test.
   <br><span class="en">**Do:** global SHAP (which features matter to the whole model) and local SHAP (why the model scores one client the way it does). The lecture computes SHAP on CTGAN data; the practice on the test set.</span>
- **Xong khi:** đọc được biểu đồ SHAP của thực hành và nói được hai feature đứng đầu (contact_missing, has_housing_loan) có hợp lý về nghiệp vụ không.
   <br><span class="en">**Done when:** you can read the practice's SHAP plot and say whether the top two features (contact_missing, has_housing_loan) make business sense.</span>

### Bước 30 — AI Fairness: FairLearn - <span class="en">Step 30 — AI Fairness: FairLearn</span>

- **Mở:** WK4 → Bài giảng → "AI Fairness"; rồi Thực hành.
   <br><span class="en">**Open:** WK4 → Lecture → "AI Fairness"; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 405–418 · `Practices.ipynb` ô 343–349 (heading "AI Fairness").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 405–418 · `Practices.ipynb` cells 343–349 (heading "AI Fairness").</span>
- **Làm:** `MetricFrame` đo chỉ số theo từng nhóm (bài giảng: giới tính, chủng tộc, hôn nhân; thực hành: nhóm tuổi trên tập test). Bài giảng đo trên train và chọn ngưỡng 0.3 / 0.7 bằng cảm tính; thực hành để `ThresholdOptimizer` học ngưỡng từng nhóm trên xác suất out-of-fold.
   <br><span class="en">**Do:** `MetricFrame` measures metrics per group (lecture: sex, race, marital status; practice: age group on the test set). The lecture measures on train and picks thresholds 0.3 / 0.7 by feel; the practice lets `ThresholdOptimizer` learn per-group thresholds on out-of-fold probabilities.</span>
- **Xong khi:** máy cho chênh lệch TPR giữa nhóm tuổi giảm 0.181 → 0.026, và anh nói được cái giá phải trả (precision giảm 0.695 → 0.286).
   <br><span class="en">**Done when:** your run shows the TPR gap across age groups falling 0.181 → 0.026, and you can name the cost (precision falls 0.695 → 0.286).</span>

### Bước 31 — Deployment 1–2: chọn và kiểm tra trên test - <span class="en">Step 31 — Deployment 1–2: select and check on test</span>

- **Mở:** WK4 → Bài giảng → "Deployment Pipeline" → mục 1 và 2; rồi Thực hành.
   <br><span class="en">**Open:** WK4 → Lecture → "Deployment Pipeline" → items 1 and 2; then Practice.</span>
- **Chạy:** `Lectures.ipynb` ô 419–439 · `Practices.ipynb` ô 350–360 (heading "Deployment Pipeline → 2. Selecting the Best Model").
   <br><span class="en">**Run:** `Lectures.ipynb` cells 419–439 · `Practices.ipynb` cells 350–360 (heading "Deployment Pipeline → 2. Selecting the Best Model").</span>
- **Làm:** chạy lại từ đầu như một notebook sản xuất. Đọc kỹ khung cảnh báo: code gốc dùng `max(results, key=lambda x: x[1])` trên dict nên chọn theo ký tự thứ hai của tên model. Tập test chỉ để kiểm tra lựa chọn của CV, không phải chọn lần hai.
   <br><span class="en">**Do:** a rerun from scratch as a production notebook. Read the warning carefully: the original `max(results, key=lambda x: x[1])` on a dict picks by the second letter of the model name. The test set only checks CV's choice; it is not a second selection.</span>
- **Xong khi:** giải thích được vì sao không đổi sang model cao nhất trên test.
   <br><span class="en">**Done when:** you can explain why you do not switch to whichever model is highest on test.</span>

### Bước 32 — Deployment 3–5: tune, chọn ngưỡng, lưu - <span class="en">Step 32 — Deployment 3–5: tune, pick the threshold, save</span>

- **Mở:** WK4 → Bài giảng → "3. Tuning", "4. Lưu model tốt nhất", "Build SHAP", "Fairness với FairLearn"; rồi Thực hành, gồm "4. Chọn ngưỡng quyết định (thêm)".
   <br><span class="en">**Open:** WK4 → Lecture → "3. Hyperparameter Tunning", "4. Saving the Best Model", "Build SHAP", "Fairness with FairLearn"; then Practice, including "4. Choosing the Decision Threshold (added)".</span>
- **Chạy:** `Lectures.ipynb` ô 440–459 · `Practices.ipynb` ô 361–377 (heading "3. Hyperparameter Tunning → hết file"). Ô 442 (Hyperopt) mất khoảng 5 phút và ô 454 (FairLearn) khoảng 25 phút: cứ để máy chạy; ô Hyperopt 362 của thực hành khoảng 50 phút, và ô 368 lưu Pipeline vào `practice/models/` cho app ở Bước 33.
   <br><span class="en">**Run:** `Lectures.ipynb` cells 440–459 · `Practices.ipynb` cells 361–377 (heading "3. Hyperparameter Tunning → end of file"). Cell 442 (Hyperopt) takes about 5 minutes and cell 454 (FairLearn) about 25: let them run; the practice's Hyperopt cell 362 takes about 50 minutes, and cell 368 saves the Pipeline to `practice/models/` for the app in Step 33.</span>
- **Làm:** tune model thắng bằng Hyperopt (50 lượt, CV 10 fold, như bài giảng), chọn ngưỡng trên out-of-fold, rồi lưu CẢ Pipeline (bước tạo feature + model) kèm ngưỡng bằng `joblib`. Bài giảng chỉ lưu model, nên app nhận dữ liệu thô sẽ không biết tạo feature.
   <br><span class="en">**Do:** tune the winner with Hyperopt (50 trials, 10-fold CV, as in the lecture), pick the threshold out-of-fold, then save the WHOLE Pipeline (feature step + model) with its threshold using `joblib`. The lecture saves the model only, so an app receiving raw data would not know how to build the features.</span>
- **Xong khi:** máy in ra AUPRC test 0.431 ở ngưỡng 0.2; thư mục `practice/models/` có file Pipeline; chênh TPR của model triển khai giảm 0.498 → 0.068.
   <br><span class="en">**Done when:** your run prints test AUPRC 0.431 at threshold 0.2; `practice/models/` holds the Pipeline file; the deployed model's TPR gap falls 0.498 → 0.068.</span>

### Bước 33 — Chạy app - <span class="en">Step 33 — Run the app</span>

- **Làm:** trong Terminal: `cd practice && streamlit run app.py` (cần đã chạy tới ô 368 của `Practices.ipynb` để có `practice/models/`). Nhập một khách, bấm Submit.
   <br><span class="en">**Do:** in Terminal: `cd practice && streamlit run app.py` (needs `Practices.ipynb` run through cell 368, so `practice/models/` exists). Enter a client and press Submit.</span>
- **Xong khi:** app hiện xác suất khách gửi tiền và lời khuyên "Call first" (gọi trước) hoặc "Lower priority" (để sau), theo ngưỡng 0.2.
   <br><span class="en">**Done when:** the app shows the client's probability of subscribing and the advice "Call first" or "Lower priority", based on the 0.2 threshold.</span>

### Bước 34 — Tự kiểm tra WK4 - <span class="en">Step 34 — WK4 self-check</span>

- **Làm:** "Lỗi thường gặp" và "Tự kiểm tra" ở cả hai bên; tab **? Tự kiểm tra** → mục WK4.
   <br><span class="en">**Do:** "Common mistakes" and "Self-check" on both sides; the **? Self-test** tab → section WK4.</span>
- **Bài tập nhỏ:** mở một notebook MỚI, nạp Pipeline đã lưu bằng `joblib` và dự đoán cho một khách tự nhập; tính TPR theo nhóm tuổi bằng `MetricFrame` trên tập test.
   <br><span class="en">**Small exercise:** open a NEW notebook, load the saved Pipeline with `joblib` and predict for a client you type in; compute TPR by age group with `MetricFrame` on the test set.</span>

### Bước 35 — Chốt WK4 - <span class="en">Step 35 — Close WK4</span>

> [!tip]
> Xong WK4 khi nói được vì sao phải lưu cả Pipeline (gồm bước tạo feature) chứ không chỉ model, và vì sao ngưỡng 0.2 chứ không 0.5.
> <br><span class="en">WK4 is done when you can say why the whole Pipeline (with the feature step) is saved, not just the model, and why the threshold is 0.2 rather than 0.5.</span>

## F. Ôn cả 4 tuần và gửi Cô - <span class="en">F. Review all 4 weeks and submit</span>

### Bước 36 — Nhìn 4 tuần thành một quy trình - <span class="en">Step 36 — See the 4 weeks as one workflow</span>

- **Mở:** tab **∑ Tổng hợp**.
   <br><span class="en">**Open:** the **∑ Synthesis** tab.</span>
- **Làm:** đọc bản đồ CRISP-DM, 4 sợi chỉ (thước đo, rò rỉ, mất cân bằng, họ model) và bảng số liệu bài giảng và thực hành cạnh nhau.
   <br><span class="en">**Do:** read the CRISP-DM map, the 4 threads (metric, leakage, imbalance, model families) and the side-by-side lecture and practice numbers.</span>
- **Xong khi:** tự vẽ lại không nhìn tài liệu: WK1 danh sách vấn đề → WK2 Pipeline → WK3 model ứng viên → WK4 model triển khai.
   <br><span class="en">**Done when:** you redraw without looking: WK1 issue list → WK2 Pipeline → WK3 candidate models → WK4 deployed model.</span>

### Bước 37 — Đọc file sẽ gửi Cô - <span class="en">Step 37 — Read the file going to her</span>

- **Mở:** tab **WK1–4** → Thực hành (tab "Notebook gộp `Practices.ipynb`"), và `practice/Practices.ipynb` trong Jupyter.
   <br><span class="en">**Open:** the **WK1–4** tab → Practice (the "combined notebook `Practices.ipynb`" tab), and `practice/Practices.ipynb` in Jupyter.</span>
- **Làm:** đọc "Cấu trúc dành cho người chấm", rồi đọc file từ Week 1 tới Week 4 như một bài liền mạch. Ghi ra giấy: mỗi tuần nhận gì từ tuần trước và giao gì cho tuần sau.
   <br><span class="en">**Do:** read "Structure for a reviewer", then read the file from Week 1 to Week 4 as one continuous piece. Write down what each week takes from the one before and hands to the next.</span>
- **Xong khi:** nói lại được ô đầu (mục lục) và 4 ô "Grader's note" ghi gì: Cô sẽ đọc các ô này đầu tiên.
   <br><span class="en">**Done when:** you can restate the first cell (the contents) and the 4 "Grader's note" cells: she reads these first.</span>

### Bước 38 — Tự kiểm tra tổng hợp - <span class="en">Step 38 — The cumulative self-test</span>

- **Mở:** tab **? Tự kiểm tra**, làm hết từ WK1 tới "Xuyên tuần", không mở đáp án trước.
   <br><span class="en">**Open:** the **? Self-test** tab and do everything from WK1 to "Across the weeks" without opening the answers first.</span>
- **Làm:** câu nào sai thì quay lại đúng bước của câu đó trong lộ trình này.
   <br><span class="en">**Do:** for any wrong answer, go back to that question's step in this path.</span>
- **Xong khi:** trả lời được không cần tra: "vì sao CV 0.98 mà test chỉ 0.40?", "vì sao lưu cả Pipeline chứ không chỉ model?", "khi nào accuracy là thước đo tệ?".
   <br><span class="en">**Done when:** you can answer without looking: "why is CV 0.98 but test only 0.40?", "why save the whole Pipeline, not just the model?", "when is accuracy a bad metric?".</span>

### Bước 39 — Chạy lại file gửi Cô - <span class="en">Step 39 — Rerun the file for her</span>

- **Làm:** mở `practice/Practices.ipynb` trong VS Code (kernel **AIDS_Maryam_Miradi**, như Bước 2), bấm **Restart** rồi **Run All** ở thanh trên cùng của notebook. Cả file chạy khoảng 1 tiếng 30 phút trên máy anh; cắm sạc để máy không ngủ. Lần chạy đầu tải dữ liệu UCI về `practice/data/`, các lần sau đọc từ máy.
   <br><span class="en">**Do:** open `practice/Practices.ipynb` in VS Code (kernel **AIDS_Maryam_Miradi**, as in Step 2), press **Restart** and then **Run All** on the notebook toolbar. The whole file takes about an hour and a half on your machine; keep it plugged in so it does not sleep. The first run downloads the UCI data into `practice/data/`; later runs read it from disk.</span>
- **Làm tiếp:** chọn ngẫu nhiên 5 ô code và tự giải thích ô đó làm gì, vì sao; ô nào chưa nói được thì quay lại bước tương ứng.
   <br><span class="en">**Then:** pick 5 code cells at random and explain what each does and why; for any you cannot, go back to its step.</span>
- **Xong khi:** không ô nào báo lỗi, và 5 ô ngẫu nhiên đều giải thích được.
   <br><span class="en">**Done when:** no cell fails, and all 5 random cells are explained.</span>

### Bước 40 — Gửi Cô chấm thử - <span class="en">Step 40 — Send it for her review</span>

1. File gửi: chỉ `Practices.ipynb`; thêm `app.py` nếu muốn Cô chạy thử app.
   <br><span class="en">Files: just `Practices.ipynb`; add `app.py` if you want her to try the app.</span>
2. Email: nói rõ file gộp 4 tuần (phần Setup trùng được bỏ, có ghi trong từng "Grader's note"), 4 file `wk1–wk4.ipynb` riêng vẫn có nếu Cô cần, và notebook được chỉnh sửa với sự hỗ trợ của AI.
   <br><span class="en">Email: say the file combines the 4 weeks (duplicate Setup left out, as each "Grader's note" says), the separate `wk1–wk4.ipynb` files are available if she wants them, and the notebooks were revised with AI assistance.</span>

> [!warning]
> Ghi rõ có dùng AI hỗ trợ là để minh bạch và để Cô góp ý đúng phần anh cần học. Vì vậy Bước 39 quan trọng nhất: Cô hỏi ô nào, anh phải trả lời được bằng hiểu biết của mình.
> <br><span class="en">Stating the AI assistance keeps things transparent and lets her comment on what you actually need to learn. That makes Step 39 the most important: whatever cell she asks about, you must answer from your own understanding.</span>

### Bước 41 — Sau khi gửi (tùy chọn): tự làm lại - <span class="en">Step 41 — After submitting (optional): redo it yourself</span>

- **Mở:** tab **▶ Làm lại từ đầu**.
   <br><span class="en">**Open:** the **▶ Start from scratch** tab.</span>
- **Làm:** chọn một dataset mới, viết 4 notebook theo khung trong tab, mỗi notebook tự chạy được. Chỉ xem bài mẫu khi bí quá 20 phút.
   <br><span class="en">**Do:** pick a new dataset and write 4 notebooks following the tab's skeleton, each running on its own. Only look at the worked example when stuck for more than 20 minutes.</span>
- **Xong khi:** đi hết "Danh sách kiểm tra cuối" ở cuối tab đó.
   <br><span class="en">**Done when:** every item of the "Final checklist" at the end of that tab is ticked.</span>

## Khi bí thì làm gì - <span class="en">When stuck</span>

| Gặp chuyện gì<br><span class="en">Problem</span> | Xem ở đâu<br><span class="en">Where to look</span> |
|---|---|
| Không hiểu một ý<br><span class="en">An idea is unclear</span> | mục tóm tắt của bước đó ở tab Bài giảng, rồi "Lỗi thường gặp" cuối tab<br><span class="en">the step's summary section in the Lecture tab, then "Common mistakes" at the end of the tab</span> |
| Không hiểu một dòng code<br><span class="en">A line of code is unclear</span> | "Giải thích code từng dòng" của tab đó, đúng heading<br><span class="en">that tab's "Line-by-line code walkthrough", under the same heading</span> |
| Code báo lỗi phiên bản thư viện<br><span class="en">A library-version error</span> | tab ∑ Tổng hợp → "Lỗi do phiên bản thư viện"<br><span class="en">the ∑ Synthesis tab → "Library-version pitfalls"</span> |
| Số trên máy khác số trong bước<br><span class="en">Your numbers differ from the step</span> | kiểm tra góc trên bên phải là AIDS_Maryam_Miradi và đã chạy đủ mọi ô phía trên (Execute Above Cells); bài giảng có thể lệch nhẹ ở ô ngẫu nhiên, thực hành thì phải khớp<br><span class="en">check the top right shows AIDS_Maryam_Miradi and that every cell above has run (Execute Above Cells); the lecture may differ slightly in random cells, the practice must match</span> |
| Báo lỗi `NameError` (biến chưa có)<br><span class="en">A `NameError` (variable not defined)</span> | một ô phía trên chưa chạy, hoặc kernel vừa khởi động lại: bấm vào ô đó → nút ⋯ → Execute Above Cells<br><span class="en">a cell above has not run, or the kernel restarted: click that cell → ⋯ button → Execute Above Cells</span> |
| CV cao bất thường (trên 0.9)<br><span class="en">CV suspiciously high (above 0.9)</span> | gần như chắc chắn là rò rỉ: xem lại Bước 22<br><span class="en">almost certainly leakage: revisit Step 22</span> |
| Bí quá 20 phút<br><span class="en">Stuck for over 20 minutes</span> | ghi vào sổ và đi tiếp, hoặc hỏi em<br><span class="en">note it and move on, or ask me</span> |

[[overview|Trang chủ]] · [[1-WK1-hieu-du-lieu/index|WK1 →]]
