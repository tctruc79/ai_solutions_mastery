---
type: guide
title: "Lộ trình học A–Z — Bắt đầu ở đây"
tags: [guide]
created: 2026-12-09
updated: 2026-12-09
status: complete
source_file: "artifact/content/00-start.txt"
---

Học hết 4 tuần theo một thứ tự cố định: hiểu bài giảng của Cô, hiểu bài thực hành, ôn xuyên tuần, rồi tự làm lại cả 4 tuần trên một dataset mới. Mỗi bước ghi rõ mở tab nào, file nào, trang wiki nào, và thế nào là xong.
<br><span class="en">Work through the 4 weeks in a fixed order: understand her lectures, understand the practice, review across weeks, then redo all 4 weeks on a new dataset. Each step names the tab, file and wiki page to open, and what "done" looks like.</span>

## Ba mục tiêu - <span class="en">Three goals</span>

Lộ trình này dẫn tới ba việc anh làm được khi xong:
<br><span class="en">This path leads to three things you can do at the end:</span>

1. **Hiểu bài giảng:** nói lại được mỗi tuần của Cô làm gì, vì sao, và đọc hiểu từng ô code trong 4 notebook gốc, kể cả chỗ code gốc sai.
   <br><span class="en">**Understand the lectures:** explain what each of her weeks does and why, and read every code cell of the 4 original notebooks, including where the original code is wrong.</span>
2. **Hiểu bài thực hành:** giải thích được vì sao bản thực hành trên Bank Marketing làm khác bài giảng ở những chỗ nào, và vì sao số liệu khác.
   <br><span class="en">**Understand the practice:** explain where the Bank Marketing practice differs from the lecture, and why its numbers differ.</span>
3. **Tự làm lại:** tự viết 4 notebook cho một dataset mới, mỗi notebook tự chạy được và nộp riêng được.
   <br><span class="en">**Redo it yourself:** write 4 notebooks for a new dataset, each running on its own and submittable alone.</span>

**→** Chuẩn bị · Set up → Học từng tuần, WK1 tới WK4 · Study each week, WK1 to WK4 → Ôn xuyên tuần · Review across weeks → Tự làm lại · Redo on a new dataset

| | |
|---|---|
| **4** | tuần, mỗi tuần một vòng 5 bước<br><span class="en">weeks, one 5-step loop each</span> |
| **3** | nơi học cùng một nội dung: artifact, wiki, notebook<br><span class="en">places holding the same material: artifact, wiki, notebooks</span> |
| **8** | notebook cần đọc hiểu: 4 bài giảng + 4 thực hành<br><span class="en">notebooks to understand: 4 lectures + 4 practices</span> |
| **1** | dataset mới để tự làm lại ở cuối<br><span class="en">new dataset to redo at the end</span> |

> [!note]
> Muốn biết hôm nay học gì: tab **Học từng buổi** chia lộ trình này thành 15 buổi cụ thể, từ chuẩn bị tới lúc gửi Cô chấm thử `Practices.ipynb`.
> <br><span class="en">For what to study today: the **Session plan** tab splits this path into 15 concrete sessions, from set-up to sending her `Practices.ipynb` for review.</span>

## Bức tranh toàn cảnh một dự án - <span class="en">The big picture of a project</span>

Trước khi học chi tiết từng tuần, hãy nắm cả dự án data science từ A tới Z. Nó gồm 6 giai đoạn của CRISP-DM, và môn của Cô đi đúng thứ tự đó. Mỗi giai đoạn để lại một sản phẩm cụ thể mà giai đoạn sau dùng tiếp. Khi kết quả chưa đạt mục tiêu, quay lại giai đoạn 1 hoặc 3.
<br><span class="en">Before studying each week in detail, see the whole data science project from A to Z. It has the 6 CRISP-DM phases, and her course follows them in order. Each phase leaves a concrete product the next one builds on. When results miss the goal, loop back to phase 1 or 3.</span>

**→** 1. Hiểu bài toán · Business → 2. Hiểu dữ liệu · Data (WK1) → 3. Chuẩn bị dữ liệu · Prepare (WK2) → 4. Xây model · Model (WK2–3) → 5. Đánh giá, chọn · Evaluate (WK4) → 6. Triển khai · Deploy (WK4)

| Giai đoạn<br><span class="en">Phase</span> | Tuần<br><span class="en">Week</span> | Sản phẩm để lại<br><span class="en">What it leaves behind</span> |
|---|---|---|
| 1. Hiểu bài toán<br><span class="en">1. Business understanding</span> | trước WK1<br><span class="en">before WK1</span> | một đoạn mô tả: target, thước đo, mức "đủ tốt"<br><span class="en">a short brief: target, metric, the "good enough" bar</span> |
| 2. Hiểu dữ liệu<br><span class="en">2. Data understanding</span> | WK1 | danh sách vấn đề của dữ liệu, mỗi vấn đề kèm quyết định xử lý<br><span class="en">a list of data issues, each with a decision</span> |
| 3. Chuẩn bị dữ liệu<br><span class="en">3. Data preparation</span> | WK2 | một Pipeline biến dữ liệu thô thành ma trận số<br><span class="en">one Pipeline turning raw data into a numeric matrix</span> |
| 4. Xây model<br><span class="en">4. Modelling</span> | WK2–WK3 | bảng so sánh model × chiến lược, 1–2 model ứng viên<br><span class="en">a model × strategy table, 1–2 candidate models</span> |
| 5. Đánh giá và chọn<br><span class="en">5. Evaluation</span> | WK4 | model cuối, ngưỡng, báo cáo kèm giải thích và công bằng<br><span class="en">the final model, a threshold, a report with explanations and fairness</span> |
| 6. Triển khai<br><span class="en">6. Deployment</span> | WK4 | file model và một app chạy được<br><span class="en">a model file and a working app</span> |

### 1. Hiểu bài toán — trước WK1 - <span class="en">1. Business understanding — before WK1</span>

1. Viết bài toán thành một câu: dự đoán cái gì, cho ai, để làm gì. Ví dụ: "dự đoán khách nào sẽ gửi tiền kỳ hạn, để ngân hàng chỉ gọi những người có khả năng cao".
   <br><span class="en">Write the problem as one sentence: predict what, for whom, to do what. For example: "predict which clients will open a term deposit, so the bank only calls the likely ones".</span>
2. Xác định target, đơn vị dự đoán (một dòng là một khách hay một cuộc gọi) và thời điểm dự đoán: lúc đó mình đã biết những gì.
   <br><span class="en">Fix the target, the unit of prediction (is a row a client or a call?) and the moment of prediction: what is known at that point.</span>
3. Chọn thước đo theo chi phí sai lầm: bỏ sót khách tốn hơn hay gọi nhầm tốn hơn.
   <br><span class="en">Choose the metric from the cost of mistakes: is missing a client or a wasted call more expensive?</span>
4. Đặt mức "đủ tốt": tối thiểu phải hơn cách đoán ngây thơ.
   <br><span class="en">Set the "good enough" bar: at least better than a naive guess.</span>

### 2. Hiểu dữ liệu — WK1 - <span class="en">2. Data understanding — WK1</span>

1. **Collect:** tải dữ liệu, ghi lại nguồn, số dòng, số cột.
   <br><span class="en">**Collect:** load the data, record its source, rows and columns.</span>
2. **Describe:** kiểu từng cột, giá trị thiếu, phân bố, tỉ lệ lớp của target. Bank Marketing chỉ có 11.7% khách gửi tiền, tức dữ liệu mất cân bằng.
   <br><span class="en">**Describe:** each column's type, missing values, distributions, the target's class balance. Bank Marketing has only 11.7% subscribers: imbalanced data.</span>
3. **Explore:** vẽ quan hệ giữa từng feature và target, và giữa các feature với nhau.
   <br><span class="en">**Explore:** plot each feature against the target and against each other.</span>
4. **Verify Data Quality:** tìm giá trị lạ (`pdays = -1`), cột trùng nghĩa và cột rò rỉ (`duration` chỉ biết sau cuộc gọi).
   <br><span class="en">**Verify Data Quality:** find odd values (`pdays = -1`), redundant columns and leaking columns (`duration` is only known after the call).</span>

### 3. Chuẩn bị dữ liệu — WK2 - <span class="en">3. Data preparation — WK2</span>

1. Chia train/test ngay từ đầu, phân tầng theo target. Từ đây, tập test được khóa lại.
   <br><span class="en">Split train/test first, stratified on the target. From here the test set is locked away.</span>
2. Xử lý từng vấn đề trong danh sách: bỏ cột rò rỉ, điền giá trị thiếu, gộp nhóm hiếm.
   <br><span class="en">Work through the issue list: drop leaking columns, fill missing values, merge rare levels.</span>
3. Feature engineering: tạo feature mới có ý nghĩa nghiệp vụ.
   <br><span class="en">Feature engineering: build new features with business meaning.</span>
4. Gói mọi bước biến đổi vào một Pipeline (`ColumnTransformer`: scale cột số, one-hot cột phân loại); Pipeline chỉ học từ train.
   <br><span class="en">Wrap every transformation in one Pipeline (`ColumnTransformer`: scale numbers, one-hot categories); it learns from train only.</span>

### 4. Xây model — WK2–WK3 - <span class="en">4. Modelling — WK2–WK3</span>

1. Model nền: luôn đoán lớp đông nhất, rồi Logistic Regression. Đây là mức phải vượt.
   <br><span class="en">Baselines: always guess the majority class, then Logistic Regression. This is the bar to beat.</span>
2. So sánh nhiều họ model bằng kiểm định chéo (cross-validation) trên train: Random Forest, XGBoost…
   <br><span class="en">Compare several model families with cross-validation on train: Random Forest, XGBoost…</span>
3. Xử lý mất cân bằng (`class_weight`, SMOTE, undersampling), và resample BÊN TRONG từng fold. Resample trước khi chia làm CV đẹp giả: 0.978 so với 0.379 thật ở WK3.
   <br><span class="en">Handle imbalance (`class_weight`, SMOTE, undersampling) and resample INSIDE each fold. Resampling before the split gives a fake CV score: 0.978 against a true 0.379 in WK3.</span>
4. Tune hyperparameter cho 1–2 model tốt nhất (Hyperopt).
   <br><span class="en">Tune the hyperparameters of the best 1–2 models (Hyperopt).</span>

### 5. Đánh giá và chọn — WK4 - <span class="en">5. Evaluation — WK4</span>

1. Chọn model cuối theo CV, rồi đo trên tập test một lần duy nhất.
   <br><span class="en">Pick the final model on CV, then measure it on the test set exactly once.</span>
2. Chọn ngưỡng quyết định theo chi phí sai lầm, không mặc định 0.5.
   <br><span class="en">Choose the decision threshold from the cost of mistakes, not the default 0.5.</span>
3. Giải thích model bằng SHAP: feature nào quan trọng, có hợp lý về nghiệp vụ không.
   <br><span class="en">Explain the model with SHAP: which features matter, and do they make business sense?</span>
4. Kiểm tra công bằng bằng FairLearn: model có lệch theo nhóm tuổi, giới tính không; sửa nếu cần.
   <br><span class="en">Check fairness with FairLearn: is the model skewed by age group or sex? Fix it if needed.</span>
5. So với mức "đủ tốt" ở giai đoạn 1; chưa đạt thì quay lại giai đoạn 3.
   <br><span class="en">Compare with the bar from phase 1; if it falls short, go back to phase 3.</span>

### 6. Triển khai — WK4 - <span class="en">6. Deployment — WK4</span>

1. Ghép Pipeline và model thành một đối tượng đi từ cột thô tới xác suất, lưu bằng `joblib`.
   <br><span class="en">Join the Pipeline and model into one object from raw columns to probability; save it with `joblib`.</span>
2. Viết app (Streamlit) hoặc API nhận dữ liệu thô và trả về dự đoán.
   <br><span class="en">Write an app (Streamlit) or API that takes raw data and returns a prediction.</span>
3. Theo dõi sau khi chạy thật: dữ liệu mới có lệch so với lúc huấn luyện không, có cần huấn luyện lại không.
   <br><span class="en">Monitor it in use: does new data drift from the training data, and is retraining needed?</span>

### Ba nguyên tắc xuyên mọi giai đoạn - <span class="en">Three rules across every phase</span>

> [!tip]
> Đây cũng là ba lỗi hay gặp nhất trong môn.
> <br><span class="en">These are also the three most common mistakes in the course.</span>

1. **Không để thông tin của test hoặc của tương lai lọt vào lúc huấn luyện:** chia train/test trước; Pipeline và resample chỉ học từ train.
   <br><span class="en">**No test or future information may leak into training:** split first; the Pipeline and resampling learn from train only.</span>
2. **Thước đo phải hợp bài toán:** dữ liệu mất cân bằng thì accuracy đánh lừa, dùng AUPRC hoặc F1.
   <br><span class="en">**The metric must fit the problem:** on imbalanced data accuracy misleads; use AUPRC or F1.</span>
3. **Luôn so với model nền:** accuracy 88% chẳng có giá trị khi đoán bừa "no" cũng được 88%.
   <br><span class="en">**Always compare with a baseline:** 88% accuracy is worthless when always guessing "no" also scores 88%.</span>

> [!note]
> Đi vào chi tiết: các giai đoạn bên dưới cho thứ tự học; tab Làm lại từ đầu cho code từng bước trên dataset mới; tab WK1–4 · Thực hành cho cả 6 giai đoạn chạy thật trên Bank Marketing trong một file.
> <br><span class="en">Going into detail: the stages below give the study order; the Start-from-scratch tab gives the code for each step on a new dataset; the WK1–4 · Practice tab shows all 6 phases run on Bank Marketing in one file.</span>

## Giai đoạn 1 — Chuẩn bị - <span class="en">Stage 1 — Set up</span>

Mục tiêu: mở được mọi tài liệu và chạy được notebook trên máy trước khi học.
<br><span class="en">Goal: every resource opens and the notebooks run on your machine before you start studying.</span>

| Tài liệu<br><span class="en">Resource</span> | Ở đâu<br><span class="en">Where</span> | Dùng khi nào<br><span class="en">When to use it</span> |
|---|---|---|
| Artifact này (15 tab)<br><span class="en">This artifact (15 tabs)</span> | link đã chia sẻ<br><span class="en">the shared link</span> | học trên điện thoại hoặc máy; tab L/A có giải thích code từng dòng<br><span class="en">study on phone or computer; tabs L/A explain the code line by line</span> |
| Wiki (site Quartz)<br><span class="en">The wiki (Quartz site)</span> | trang chủ wiki [[overview]]<br><span class="en">the wiki home page [[overview]]</span> | đọc lý thuyết dài, khái niệm, quiz theo tuần<br><span class="en">longer theory, concepts, weekly quizzes</span> |
| Notebook gộp bài giảng<br><span class="en">Combined lecture notebook</span> | `lectures/Lectures.ipynb` | xem code và output của Cô, 4 tuần liền mạch<br><span class="en">her code and outputs, 4 weeks in one file</span> |
| 4 notebook thực hành<br><span class="en">4 practice notebooks</span> | `practice/wk1.ipynb` … `wk4.ipynb` | chạy, sửa, thử<br><span class="en">run, change, experiment</span> |
| Notebook gộp thực hành<br><span class="en">Combined practice notebook</span> | `practice/Practices.ipynb` | ôn 4 tuần thực hành một mạch<br><span class="en">review the 4 practice weeks in one pass</span> |
| 2 sách tham khảo<br><span class="en">2 reference books</span> | `raw/Free Materials/` | đọc thêm khi một khái niệm chưa rõ (xem bảng chương bên dưới)<br><span class="en">extra reading when a concept is unclear (chapter table below)</span> |

**Môi trường Python** · <span class="en">The Python environment</span>
```bash
conda activate AIDS_Maryam_Miradi      # pandas 3, scikit-learn, xgboost, imbalanced-learn,
                                       # hyperopt, tensorflow, shap, fairlearn, streamlit
# CTGAN (WK3-WK4 lectures AND practice) needs PyTorch and pandas < 3: a side env that
# reuses everything else from the main env, registered as its own Jupyter kernel
python -m venv --system-site-packages ~/venvs/ctgan
~/venvs/ctgan/bin/pip install ctgan "pandas<3"
~/venvs/ctgan/bin/python -m ipykernel install --user --name aids-ctgan \
    --display-name "Python (AIDS + CTGAN)"

cd "practice" && jupyter lab           # open wk1.ipynb -> kernel "Python (AIDS + CTGAN)"
                                       # -> Kernel -> Restart & Run All
```

Bốn notebook thực hành và `Practices.ipynb` đều chạy bằng kernel "Python (AIDS + CTGAN)" (WK3–WK4 dùng CTGAN thật như bài giảng). Trong code, `xgboost` được import TRƯỚC `ctgan`/`torch` và có `torch.set_num_threads(1)`: trên macOS hai thư viện mang hai bản OpenMP, thứ tự ngược lại làm kernel chết ("OMP: Error #179").
<br><span class="en">The four practice notebooks and `Practices.ipynb` all run on the "Python (AIDS + CTGAN)" kernel (WK3–WK4 use real CTGAN, as in the lecture). In the code `xgboost` is imported BEFORE `ctgan`/`torch`, followed by `torch.set_num_threads(1)`: on macOS both libraries bring their own OpenMP, and the other order kills the kernel ("OMP: Error #179").</span>

> [!tip]
> Xong giai đoạn 1 khi: `practice/wk1.ipynb` chạy "Restart & Run All" không lỗi, và anh mở được trang chủ wiki cùng tab L1 của artifact.
> <br><span class="en">Stage 1 is done when `practice/wk1.ipynb` runs "Restart & Run All" without errors, and the wiki home page and tab L1 of this artifact both open.</span>

> [!warning]
> Không cài `ctgan` vào môi trường chính: nó hạ pandas xuống 2.x cho mọi thứ khác. Môi trường phụ giữ việc hạ cấp đó ở riêng một chỗ.
> <br><span class="en">Do not install `ctgan` into the main environment: it downgrades pandas to 2.x for everything else too. The side env keeps the downgrade there.</span>

## Giai đoạn 2 — Mỗi tuần một vòng 5 bước - <span class="en">Stage 2 — One 5-step loop per week</span>

Học WK1 → WK2 → WK3 → WK4 theo đúng thứ tự, vì tuần sau dùng sản phẩm của tuần trước. Mỗi tuần đi qua 5 bước dưới đây; chỉ sang tuần sau khi bước 5 đạt.
<br><span class="en">Study WK1 → WK2 → WK3 → WK4 in order, because each week uses the previous week's output. Each week goes through the 5 steps below; move on only when step 5 passes.</span>

| Bước<br><span class="en">Step</span> | Làm gì<br><span class="en">What to do</span> | Mở ở đâu<br><span class="en">Where</span> | Xong khi<br><span class="en">Done when</span> |
|---|---|---|---|
| 1. Nắm khung<br><span class="en">1. Get the frame</span> | đọc "Tuần này ở đâu" và bảng "Từng bước làm gì"<br><span class="en">read "Where this week fits" and the "What each step does" table</span> | trang tuần trên wiki<br><span class="en">the week page on the wiki</span> | kể lại được tuần này làm gì trong 3 câu<br><span class="en">you can say what the week does in 3 sentences</span> |
| 2. Học lý thuyết<br><span class="en">2. Learn the theory</span> | đọc bài giảng L: định nghĩa, cơ chế, vì sao cần, rồi mới tới code<br><span class="en">read lecture L: definition, mechanism, why it is needed, then the code</span> | trang bài giảng + concept của tuần<br><span class="en">the lecture page + the week's concepts</span> | giải thích được từng khái niệm bằng lời, không cần code<br><span class="en">you can explain each concept in words, without code</span> |
| 3. Đọc code của Cô<br><span class="en">3. Read her code</span> | đọc tab L từ trên xuống, mở song song phần WK tương ứng trong `Lectures.ipynb`<br><span class="en">read tab L top to bottom with the matching week in `Lectures.ipynb` open alongside</span> | tab L + `lectures/Lectures.ipynb` | biết mỗi ô làm gì và chỉ ra được các lỗi trong code gốc<br><span class="en">you know what each cell does and can point out the bugs in the original code</span> |
| 4. Học thực hành<br><span class="en">4. Study the practice</span> | chạy `practice/wk{n}.ipynb`, đọc tab A, so từng bước với L<br><span class="en">run `practice/wk{n}.ipynb`, read tab A, compare each step with L</span> | tab A + `practice/wk{n}.ipynb` + trang thực hành<br><span class="en">tab A + `practice/wk{n}.ipynb` + the practice page</span> | giải thích được vì sao số của A khác số của L<br><span class="en">you can explain why A's numbers differ from L's</span> |
| 5. Tự kiểm tra<br><span class="en">5. Self-test</span> | trả lời quiz của tuần mà không mở đáp án, rồi làm bài tập nhỏ bên dưới<br><span class="en">answer the week's quiz without opening the answers, then do the small exercise below</span> | quiz tuần + tab Tự kiểm tra<br><span class="en">the week quiz + the Self-test tab</span> | đúng khoảng 4/5 câu và bài tập nhỏ chạy được<br><span class="en">about 4 in 5 correct and the small exercise runs</span> |

> [!note]
> Bước 3 và 4 là hai cột song song: heading của tab L và tab A giống nhau, nên đọc xong một mục bên L thì bấm nút "Thực hành" ở thanh trên để sang đúng mục đó bên A.
> <br><span class="en">Steps 3 and 4 run side by side: tabs L and A share their headings, so after a section in L, press "Practice" in the top bar to jump to the same section in A.</span>

### WK1 — Hiểu dữ liệu - <span class="en">WK1 — Data Understanding</span>

Mở: [[1-WK1-hieu-du-lieu/index|trang tuần WK1]] → [[wk1-data-understanding]] → tab L1 → tab A1 → [[wk1-quiz]].
<br><span class="en">Open: [[1-WK1-hieu-du-lieu/index|the WK1 week page]] → [[wk1-data-understanding]] → tab L1 → tab A1 → [[wk1-quiz]].</span>

- **Ý chính:** chưa sửa gì trong dữ liệu, chỉ tìm hiểu: có gì, thiếu gì, lệch ở đâu, cột nào liên quan tới nhãn. Sản phẩm là danh sách việc cho WK2.
   <br><span class="en">**Key idea:** nothing in the data is changed yet; you learn what is there, what is missing, where it is skewed and which columns relate to the label. The output is WK2's to-do list.</span>
- **Số cần nhớ:** UCI Adult 48,842 dòng, 23.9% dương; Bank Marketing 45,211 dòng, 11.7% dương.
   <br><span class="en">**Numbers to remember:** UCI Adult 48,842 rows, 23.9% positive; Bank Marketing 45,211 rows, 11.7% positive.</span>
- **Lỗi cần nhớ:** nhãn `>50K.` và `>50K` phải gộp trước khi tạo cột 0/1; dữ liệu thiếu "ngụy trang" như `?`, `unknown`, `-1`; tên cột có thể sai nghĩa (`day_of_week` thật ra là ngày 1–31).
   <br><span class="en">**Pitfalls:** merge `>50K.` and `>50K` before building the 0/1 column; disguised missing values such as `?`, `unknown`, `-1`; a column name can mislead (`day_of_week` is really day 1–31).</span>
- **Bài tập nhỏ:** không nhìn bài mẫu, tự viết lại trên Bank Marketing: tỉ lệ dương, số giá trị `unknown` mỗi cột, point-biserial của mọi cột số với nhãn, và một danh sách 5 việc cho WK2.
   <br><span class="en">**Small exercise:** without looking at the solution, rewrite on Bank Marketing: the positive rate, the `unknown` count per column, the point-biserial correlation of every numeric column with the label, and a 5-item to-do list for WK2.</span>
- **Đọc thêm:** Géron chương 2 (End-to-End ML Project), phần "Get the Data" và "Discover and Visualize".
   <br><span class="en">**Further reading:** Géron chapter 2 (End-to-End ML Project), the "Get the Data" and "Discover and Visualize" parts.</span>

### WK2 — Chuẩn bị dữ liệu, feature, model nền - <span class="en">WK2 — Data Preparation, Features, Baselines</span>

Mở: [[2-WK2-chuan-bi-du-lieu/index|trang tuần WK2]] → [[wk2-data-preparation-feature-engineering]] → [[sklearn-column-transformer-pipeline]] → tab L2 → tab A2 → [[wk2-quiz]].
<br><span class="en">Open: [[2-WK2-chuan-bi-du-lieu/index|the WK2 week page]] → [[wk2-data-preparation-feature-engineering]] → [[sklearn-column-transformer-pipeline]] → tab L2 → tab A2 → [[wk2-quiz]].</span>

- **Ý chính:** tách tập test TRƯỚC khi phân tích kỹ, rồi gói mọi bước biến đổi vào một Pipeline chỉ `fit` trên train. Pipeline này được dùng lại nguyên vẹn ở WK3–WK4.
   <br><span class="en">**Key idea:** split off the test set BEFORE close analysis, then wrap every transformation in one Pipeline fitted on train only. WK3–WK4 reuse this Pipeline unchanged.</span>
- **Số cần nhớ:** Bank Marketing: luôn đoán "no" đã được accuracy 88%, AUPRC 0.117; Random Forest AUPRC 0.422. Accuracy cao không nói lên gì khi dữ liệu mất cân bằng.
   <br><span class="en">**Numbers to remember:** Bank Marketing: always guessing "no" already scores 88% accuracy, AUPRC 0.117; Random Forest AUPRC 0.422. High accuracy means little on imbalanced data.</span>
- **Lỗi cần nhớ:** `fit` scaler hoặc gộp nhóm trên toàn bộ dữ liệu trước khi chia; `remainder="passthrough"` lặng lẽ giữ lại cột bị quên; báo accuracy mà không có mốc "luôn đoán lớp đa số".
   <br><span class="en">**Pitfalls:** fitting a scaler or grouping levels on all data before the split; `remainder="passthrough"` silently keeps forgotten columns; reporting accuracy without an "always the majority class" baseline.</span>
- **Bài tập nhỏ:** mở notebook trống, tự viết lại `CustomFeatureCreator` và `build_feature_pipeline()` theo mô tả trong tab A2, rồi kiểm tra ma trận ra đúng 37 cột như bài mẫu.
   <br><span class="en">**Small exercise:** in a blank notebook, rewrite `CustomFeatureCreator` and `build_feature_pipeline()` from the description in tab A2, then check that the matrix has the same 37 columns as the solution.</span>
- **Đọc thêm:** Géron chương 2 phần "Prepare the Data" (ColumnTransformer, Pipeline); chương 3 (precision, recall, PR curve); StatQuest chương 6 (Logistic Regression), 10 (Decision Trees).
   <br><span class="en">**Further reading:** Géron chapter 2, "Prepare the Data" (ColumnTransformer, Pipeline); chapter 3 (precision, recall, PR curve); StatQuest chapters 6 (Logistic Regression) and 10 (Decision Trees).</span>

### WK3 — So sánh model, XGBoost, mất cân bằng - <span class="en">WK3 — Model Comparison, XGBoost, Imbalance</span>

Mở: [[3-WK3-modelling/index|trang tuần WK3]] → [[wk3-modelling-imbalance-deep-learning]] → [[auprc]], [[xgboost]], [[imbalanced-data-resampling]], [[hyperopt-tpe]], [[ctgan]] → tab L3 → tab A3 → [[wk3-quiz]].
<br><span class="en">Open: [[3-WK3-modelling/index|the WK3 week page]] → [[wk3-modelling-imbalance-deep-learning]] → [[auprc]], [[xgboost]], [[imbalanced-data-resampling]], [[hyperopt-tpe]], [[ctgan]] → tab L3 → tab A3 → [[wk3-quiz]].</span>

- **Ý chính:** đổi thước đo sang AUPRC, so 9 model trên cùng các fold, học sâu XGBoost, thử các cách xử lý mất cân bằng. Bài học lớn nhất: resample phải nằm TRONG từng fold.
   <br><span class="en">**Key idea:** switch the metric to AUPRC, compare 9 models on the same folds, study XGBoost in depth, try imbalance fixes. The biggest lesson: resampling must happen INSIDE each fold.</span>
- **Số cần nhớ:** SMOTE trước CV cho AUPRC 0.978 (ảo), đặt SMOTE trong Pipeline chỉ còn 0.379 (thật); CTGAN 0.931 → 0.312 vì khách giả mất tín hiệu chiến dịch trước; XGBoost đã chỉnh đạt 0.434 trên test.
   <br><span class="en">**Numbers to remember:** SMOTE before CV gives AUPRC 0.978 (inflated); SMOTE inside the Pipeline gives 0.379 (real); CTGAN 0.931 → 0.312 because its synthetic clients lose the previous-campaign signal; tuned XGBoost scores 0.434 on test.</span>
- **Lỗi cần nhớ:** resample toàn bộ train rồi mới CV; lớp ra `tanh` với `categorical_crossentropy` cho loss NaN (bài nhị phân dùng 1 nơ-ron sigmoid); theo dõi tập train trong `xgb.train` nên early stopping không bao giờ dừng.
   <br><span class="en">**Pitfalls:** resampling all of train before CV; a `tanh` output with `categorical_crossentropy` gives NaN loss (binary tasks use one sigmoid neuron); monitoring the training set in `xgb.train`, so early stopping never fires.</span>
- **Bài tập nhỏ:** trên Bank Marketing, đo AUPRC của SMOTE theo hai cách (resample trước CV, và trong `imblearn` Pipeline) rồi viết 3 câu giải thích vì sao hai số chênh nhau.
   <br><span class="en">**Small exercise:** on Bank Marketing, measure SMOTE's AUPRC two ways (resample before CV, and inside an `imblearn` Pipeline), then write 3 sentences on why the two numbers differ.</span>
- **Đọc thêm:** Géron chương 7 (Ensemble Learning, boosting), chương 10–11 (Keras); StatQuest chương 2 (Cross Validation), 8 (Assessing Model Performance), 12 (Neural Networks).
   <br><span class="en">**Further reading:** Géron chapter 7 (Ensemble Learning, boosting), chapters 10–11 (Keras); StatQuest chapters 2 (Cross Validation), 8 (Assessing Model Performance), 12 (Neural Networks).</span>

### WK4 — Chọn model, giải thích, công bằng, triển khai - <span class="en">WK4 — Selection, Explainability, Fairness, Deployment</span>

Mở: [[4-WK4-danh-gia-trien-khai/index|trang tuần WK4]] → [[wk4-model-selection-explainability-fairness-deployment]] → [[pca-tsne-dimensionality-reduction]], [[kmeans-dbscan-clustering]], [[anomaly-detection]], [[shap]], [[fairlearn]] → tab L4 → tab A4 → [[wk4-quiz]].
<br><span class="en">Open: [[4-WK4-danh-gia-trien-khai/index|the WK4 week page]] → [[wk4-model-selection-explainability-fairness-deployment]] → [[pca-tsne-dimensionality-reduction]], [[kmeans-dbscan-clustering]], [[anomaly-detection]], [[shap]], [[fairlearn]] → tab L4 → tab A4 → [[wk4-quiz]].</span>

- **Ý chính:** con số tốt nhất có thật không, model dựa vào đâu, có công bằng không, và dùng nó thế nào. Đây là chỗ bài học của WK3 lộ ra: CV trên dữ liệu đã resample không phản ánh hiệu năng thật.
   <br><span class="en">**Key idea:** is the best number real, what drives the model, is it fair, and how is it used. This is where WK3's lesson shows: CV on resampled data does not reflect real performance.</span>
- **Số cần nhớ:** bài giảng: XGBoost + CTGAN có CV 0.9639 nhưng test 0.7951, thấp hơn 0.8024 khi không resample; thực hành: model thắng CV của lưới 9 × 6 (Extra Trees) tune xong đạt 0.424 trên test ở ngưỡng 0.18; chênh lệch TPR theo nhóm tuổi giảm từ 0.458 xuống 0.031.
   <br><span class="en">**Numbers to remember:** lecture: XGBoost + CTGAN has CV 0.9639 but test 0.7951, below 0.8024 without resampling; practice: the CV winner of the 9 × 6 grid (Extra Trees), tuned, scores 0.424 on test at threshold 0.18; the TPR gap across age groups falls from 0.458 to 0.031.</span>
- **Lỗi cần nhớ:** `max(results, key=lambda x: x[1])` trên dict chọn theo ký tự thứ hai của tên model; đo SHAP và fairness trên dữ liệu train đã resample; lưu model mà không kèm bước tạo feature.
   <br><span class="en">**Pitfalls:** `max(results, key=lambda x: x[1])` on a dict picks by the second character of the model name; measuring SHAP and fairness on resampled training data; saving the model without the feature step.</span>
- **Bài tập nhỏ:** lưu Pipeline bằng `joblib`, mở một notebook MỚI, nạp lại và dự đoán cho một khách hàng tự nhập; rồi tính TPR theo nhóm tuổi bằng `MetricFrame` trên tập test.
   <br><span class="en">**Small exercise:** save the Pipeline with `joblib`, open a NEW notebook, load it and predict for one customer you type in; then compute TPR by age group with `MetricFrame` on the test set.</span>
- **Đọc thêm:** Géron chương 8 (Dimensionality Reduction), chương 9 (Unsupervised Learning: K-Means, DBSCAN, anomaly detection).
   <br><span class="en">**Further reading:** Géron chapter 8 (Dimensionality Reduction), chapter 9 (Unsupervised Learning: K-Means, DBSCAN, anomaly detection).</span>

## Giai đoạn 3 — Ôn xuyên tuần - <span class="en">Stage 3 — Review across weeks</span>

Mục tiêu: thấy 4 tuần là MỘT quy trình, không phải 4 bài rời.
<br><span class="en">Goal: see the 4 weeks as ONE workflow, not 4 separate lessons.</span>

1. Đọc tab Tổng hợp: bản đồ CRISP-DM và 4 sợi chỉ (thước đo, rò rỉ, mất cân bằng, họ model).
   <br><span class="en">Read the Synthesis tab: the CRISP-DM map and the 4 threads (metric, leakage, imbalance, model families).</span>
2. Đọc `practice/Practices.ipynb` từ đầu tới cuối như một bài liền mạch (mở song song tab WK1–4 · Thực hành, nơi giải thích từng ô của file gộp theo đúng thứ tự), ghi ra giấy mỗi tuần nhận gì từ tuần trước và giao gì cho tuần sau.
   <br><span class="en">Read `practice/Practices.ipynb` top to bottom as one piece (with the WK1–4 · Practice tab open, which explains every cell of the combined file in order); note on paper what each week receives from the previous one and hands to the next.</span>
3. Làm [[cumulative-quiz]] và toàn bộ tab Tự kiểm tra, không mở đáp án trước.
   <br><span class="en">Do [[cumulative-quiz]] and the whole Self-test tab without opening answers first.</span>
4. Tự vẽ lại sơ đồ 4 tuần (WK1 danh sách vấn đề → WK2 Pipeline → WK3 model ứng viên → WK4 model triển khai) mà không nhìn tài liệu.
   <br><span class="en">Redraw the 4-week diagram (WK1 issue list → WK2 Pipeline → WK3 candidate models → WK4 deployed model) without looking.</span>

> [!tip]
> Xong giai đoạn 3 khi anh trả lời được không cần tra: "vì sao CV 0.97 mà test chỉ 0.38?", "vì sao lưu cả Pipeline chứ không chỉ model?", "khi nào accuracy là thước đo tệ?".
> <br><span class="en">Stage 3 is done when you can answer without looking: "why is CV 0.97 but test only 0.38?", "why save the whole Pipeline and not just the model?", "when is accuracy a bad metric?".</span>

## Giai đoạn 4 — Tự làm lại với dataset mới - <span class="en">Stage 4 — Redo on a new dataset</span>

Mở tab "Làm lại từ đầu" và làm theo thứ tự trong đó. Tab có tiêu chí chọn dataset, khung Setup giống Cô, việc cần làm, đoạn code khung và **Sản phẩm** của từng tuần.
<br><span class="en">Open the "Start from scratch" tab and follow its order. It has the dataset criteria, her Setup frame, the tasks, skeleton code and the **Deliverable** for each week.</span>

| Tuần<br><span class="en">Week</span> | Sản phẩm phải có<br><span class="en">Deliverable</span> | Tự đối chiếu với<br><span class="en">Check against</span> |
|---|---|---|
| WK1 | `wk1.ipynb`: mô tả, khám phá, danh sách việc cho WK2<br><span class="en">`wk1.ipynb`: description, exploration, the to-do list for WK2</span> | tab A1 |
| WK2 | `wk2.ipynb`: 4 hàm trong Load All Functions, Pipeline, model nền có mốc Dummy<br><span class="en">`wk2.ipynb`: the 4 functions in Load All Functions, the Pipeline, baselines with a Dummy floor</span> | tab A2 |
| WK3 | `wk3.ipynb`: so sánh model bằng AUPRC, resample trong Pipeline, bảng kết quả test<br><span class="en">`wk3.ipynb`: model comparison by AUPRC, resampling inside the Pipeline, the test results table</span> | tab A3 |
| WK4 | `wk4.ipynb`: lưới model, SHAP, fairness trên test, Pipeline đã lưu; `app.py` nếu muốn<br><span class="en">`wk4.ipynb`: model grid, SHAP, fairness on test, the saved Pipeline; `app.py` optionally</span> | tab A4 |

- Mỗi tuần một notebook, mỗi notebook tự chạy được ("Restart & Run All") và nộp riêng được.
   <br><span class="en">One notebook per week, each running on its own ("Restart & Run All") and submittable alone.</span>
- Viết code trước, chỉ mở bài mẫu (tab A) khi bí quá 20 phút, và ghi lại chỗ bí để ôn.
   <br><span class="en">Write the code first; open the solution (tab A) only after being stuck for 20 minutes, and note where you got stuck.</span>
- Trước khi coi là xong, đi hết "Danh sách kiểm tra cuối" ở cuối tab "Làm lại từ đầu".
   <br><span class="en">Before calling it done, go through the "Final checklist" at the end of the "Start from scratch" tab.</span>

## Khi bí thì xem ở đâu - <span class="en">Where to look when stuck</span>

| Gặp chuyện gì<br><span class="en">Problem</span> | Xem ở đâu<br><span class="en">Where to look</span> |
|---|---|
| Không hiểu một khái niệm<br><span class="en">A concept is unclear</span> | trang concept trên wiki (link trong trang tuần), rồi chương sách tương ứng<br><span class="en">the concept page on the wiki (linked from the week page), then the matching book chapter</span> |
| Không hiểu một dòng code<br><span class="en">A line of code is unclear</span> | tab L/A, mục giải thích từng dòng ở cuối tab<br><span class="en">tabs L/A, the line-by-line walkthrough at the end of the tab</span> |
| Code lỗi do phiên bản thư viện<br><span class="en">Code fails because of a library version</span> | tab Tổng hợp, mục lỗi phiên bản thư viện<br><span class="en">the Synthesis tab, the library-version errors section</span> |
| Số của mình khác bài mẫu<br><span class="en">My numbers differ from the solution</span> | kiểm tra `random_state`, cách chia train/test, và resample có nằm trong Pipeline không<br><span class="en">check `random_state`, the train/test split, and whether resampling sits inside the Pipeline</span> |
| CV cao bất thường (> 0.9)<br><span class="en">CV is suspiciously high (> 0.9)</span> | gần như chắc chắn là rò rỉ: xem sợi chỉ "rò rỉ" ở tab Tổng hợp<br><span class="en">almost certainly leakage: see the "leakage" thread in the Synthesis tab</span> |

## Sách đọc kèm - <span class="en">Companion reading</span>

| Chủ đề<br><span class="en">Topic</span> | Géron, Hands-On ML (2nd ed.) | StatQuest Illustrated Guide |
|---|---|---|
| Quy trình một dự án ML<br><span class="en">An ML project end to end</span> | ch. 2 | ch. 1 |
| Thước đo phân loại, PR curve<br><span class="en">Classification metrics, PR curve</span> | ch. 3 | ch. 8 |
| Logistic Regression | ch. 4 | ch. 6 |
| Cây quyết định, Random Forest, boosting<br><span class="en">Decision trees, Random Forest, boosting</span> | ch. 6–7 | ch. 10 |
| Kiểm định chéo (cross-validation)<br><span class="en">Cross-validation</span> | ch. 2 | ch. 2 |
| Mạng nơ-ron với Keras<br><span class="en">Neural networks with Keras</span> | ch. 10–11 | ch. 12 |
| Giảm chiều, học không giám sát<br><span class="en">Dimensionality reduction, unsupervised learning</span> | ch. 8–9 | — |

> [!note]
> Sách chỉ để đọc thêm khi một khái niệm chưa rõ; bài giảng và bài thực hành vẫn là phần chính.
> <br><span class="en">The books are extra reading for when a concept is unclear; the lectures and practice stay the core.</span>

Liên kết wiki: [[overview]], [[5-tong-hop/index|Tổng hợp]], [[6-lam-lai-tu-dau/index|Làm lại từ đầu]].
<br><span class="en">Wiki links: [[overview]], [[5-tong-hop/index|Synthesis]], [[6-lam-lai-tu-dau/index|Start from scratch]].</span>

[[overview|Trang chủ]] · [[1-WK1-hieu-du-lieu/index|WK1 →]]
