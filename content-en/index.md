---
aliases: ['overview']
type: overview
title: "AI Solutions Mastery"
tags: [overview, crisp-dm]
created: 2026-08-14
updated: 2026-12-10
status: complete
---

## What this course is

**AI Solutions Mastery / AI Practitioner Program** by [[maryam-miradi|Dr. Maryam Miradi]] teaches applied Machine Learning through 4 Jupyter notebooks, following [[crisp-dm]] from data understanding to deployment. The lectures use UCI Adult (income above $50K, 23.9% positive); the practice redoes the same steps on UCI Bank Marketing (term-deposit subscription, 11.7% positive).

## Where to start

New here: open [[0-lo-trinh-hoc/index|the A–Z study path]] first. Each week has a **week page** (goals, what each step does, lecture vs practice numbers, pitfalls). From the week page read in order: lecture → original notebook → practice → self-test.

| Week | Week page | Lecture (L) | Original notebook | Practice (A) | Self-test |
|---|---|---|---|---|---|
| **A–Z** | [[0-lo-trinh-hoc/index\|Study path — start here]] | 41 steps in order, lecture and practice side by side section by section, each step saying what to open, what to do and when it is done; up to sending it for her review | | | |
| **WK1** | [[1-WK1-hieu-du-lieu/index\|Data understanding]] | [[wk1-data-understanding\|L1]] | [[wk1-notebook\|notebook]] | [[wk1-practice\|A1]] | [[wk1-quiz\|quiz]] |
| **WK2** | [[2-WK2-chuan-bi-du-lieu/index\|Data preparation, features, baselines]] | [[wk2-data-preparation-feature-engineering\|L2]] | [[wk2-notebook\|notebook]] | [[wk2-practice\|A2]] | [[wk2-quiz\|quiz]] |
| **WK3** | [[3-WK3-modelling/index\|Model comparison, XGBoost, imbalance]] | [[wk3-modelling-imbalance-deep-learning\|L3]] | [[wk3-notebook\|notebook]] | [[wk3-practice\|A3]] | [[wk3-quiz\|quiz]] |
| **WK4** | [[4-WK4-danh-gia-trien-khai/index\|Selection, explainability, fairness, deployment]] | [[wk4-model-selection-explainability-fairness-deployment\|L4]] | [[wk4-notebook\|notebook]] | [[wk4-practice\|A4]] | [[wk4-quiz\|quiz]] |
| **∑** | [[5-tong-hop/index\|Cross-week synthesis]] | [[crisp-dm]] · [[unified-pipeline]] | | | [[cumulative-quiz\|cumulative quiz]] |
| **▶** | [[6-lam-lai-tu-dau/index\|Start from scratch]] | a 4-week skeleton for a new dataset | | | |

## How the four weeks connect

```mermaid
flowchart LR
    W1["WK1 · Data understanding<br/>Collect → Describe →<br/>Explore → Verify"]
    W2["WK2 · Data preparation<br/>feature Pipeline<br/>+ baselines"]
    W3["WK3 · Modelling<br/>9 models, XGBoost,<br/>imbalance, Keras"]
    W4["WK4 · Evaluation & deployment<br/>model grid, unsupervised,<br/>SHAP, FairLearn, joblib"]
    W1 -->|"issue list"| W2 -->|"Pipeline + AUPRC"| W3 -->|"candidate models"| W4
```

- **WK1 → WK2:** the data-quality issue list becomes a decision per column.
- **WK2 → WK3:** the feature Pipeline is reused unchanged; accuracy looks high but means little, so WK3 switches to [[auprc]].
- **WK3 → WK4:** the very high CV scores after resampling are rechecked on the test set and turn out to be leakage; WK4 selects properly, explains, checks fairness and saves for deployment.

## Companion material

| Material | Where | Use |
|---|---|---|
| "AI Solutions Mastery" artifact | https://claude.ai/artifact/WSkgpMqK2pwK1EEsWDq6Ws | 14 tabs: the A–Z study path (41 steps), L1–L4, A1–A4 (line-by-line code walkthrough of every notebook), All 4 weeks for lectures and practice (walkthroughs of the 2 combined notebooks), Synthesis, Self-test, Start from scratch |
| Her 4 original notebooks | `raw/Lectures/` | the lectures, never edited |
| Combined lecture notebook | `lectures/Lectures.ipynb` | read the 4 lecture weeks in one pass; re-run locally with 9 patches, no failing cell |
| 4 runnable lecture notebooks | `lectures/wk1.ipynb` … `wk4.ipynb` | copies of the original notebooks with the same patches and local outputs, original cell numbering kept |
| 4 practice notebooks | `practice/wk1.ipynb` … `wk4.ipynb` | each runs on its own and can be submitted alone |
| Combined practice notebook | `practice/Practices.ipynb` | the 4 practice weeks in one pass, executed top to bottom; its outputs are copied back into wk1–wk4 |
| App | `practice/app.py` + `practice/models/` | `streamlit run app.py` |

> [!note]
> The artifact's public link shows a new version only after it is updated from the Share menu.

## How the wiki is organised

`0-lo-trinh-hoc/` is the study path; one folder per week (`1-WK1-…` to `4-WK4-…`) holds the week page, lecture, original notebook, practice, self-test and that week's `concepts/`; `5-tong-hop/` is the cross-week part; `6-lam-lai-tu-dau/` is the skeleton; `people/` is the instructor.
