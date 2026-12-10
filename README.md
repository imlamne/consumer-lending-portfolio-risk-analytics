# Consumer Lending Portfolio Risk Analytics

**Optimizing Profitable Lending Growth within Risk Appetite**

`SQL Server` · `T-SQL` · `Python` · `Credit Risk Analytics` · `Decision Intelligence`

**Author: Nguyen Thanh Lam**

Data Analyst | Credit Risk & Portfolio Management | Decision Intelligence

[GitHub](https://github.com/imlamne) · [Portfolio](https://thanhlamnguyen-portfolio.vercel.app)

[Project Introduction](#01-project-introduction) · [Project Navigation](#02-project-navigation) · [Project Showcase](#03-project-showcase)

## 01. Project Introduction

### Project Overview

An end-to-end consumer lending portfolio risk analytics project that transforms historical lending data into evidence-based management insights, integrating business understanding, data engineering, credit risk analytics and interactive visualization.

### Business Problem & Objectives

Financial institutions must optimize profitable lending growth while keeping credit risk and potential losses within their risk appetite.

**Where should a lending institution GROW, MAINTAIN, OPTIMIZE or RESTRICT its portfolio across segments, products and distribution channels?**

The analytical objectives are to:

- Quantify, decompose and monitor portfolio risk accumulation.
- Identify growth opportunities and prioritize risk interventions.
- Evaluate growth–risk trade-offs.
- Establish a framework for measuring decision effectiveness.

### Project Scope & Workflow

| Stage | Key Activities |
|---|---|
| Business Understanding | Business problem definition and analytical requirements |
| Data Preparation | Data profiling, quality assessment and eligibility validation |
| Analytical Design | Business rules, metric definitions and analytical methodology |
| Data Engineering | SQL Server implementation, data modeling and reconciliation |
| Risk Analytics | Portfolio segmentation, delinquency migration, risk modeling and scenario analysis |
| Decision Intelligence | Management recommendations, interactive dashboard and executive reporting |

### Dataset

**Source:** [Home Credit Default Risk — Kaggle](https://www.kaggle.com/competitions/home-credit-default-risk/data)

| Data Component | Volume |
|---|---:|
| Source records profiled | 25.28 million |
| Previous application records | 1,670,214 |
| POS loan-month observations | 10,001,358 |
| Eligible adjacent-month migration pairs | 8,636,080 |

## 02. Project Navigation

### Repository Structure

```text
consumer-lending-portfolio-risk-analytics/
├── README.md
├── sql/          # Database schema, metric views and validation
├── dashboard/    # Standalone interactive dashboard
├── reports/      # Business and technical documentation
└── images/       # Dashboard previews
```

### Project Deliverables

| Deliverable | Description |
|---|---|
| [Project Overview](reports/01_Project_Overview_EN.pdf) | Business context, objectives and project scope |
| [Business Analytical Report](reports/02_Business_Analytical_Report_EN.pdf) | Methodology, findings and management recommendations |
| [Executive Presentation](reports/03_Executive_Presentation_EN.pdf) | Strategic insights and decision-oriented communication |
| [Technical Appendix](reports/04_Technical_AI_Engineering_Appendix_EN.pdf) | Data architecture, implementation and quality assurance |
| [SQL Scripts](sql/) | Database schema, risk metrics and baseline reconciliation |
| [Interactive Dashboard](dashboard/Portfolio_Risk_Intelligence_V25_Standalone.html) | Portfolio monitoring and management decision support |

### Technology Stack

| Category | Technologies & Methods |
|---|---|
| Database & Querying | Microsoft SQL Server, T-SQL |
| Data Processing & Analytics | Python |
| Visualization | Interactive web-based dashboard |
| Analytical Methods | Portfolio segmentation, risk contribution, roll-rate analysis, Markov modeling, scenario and sensitivity analysis |
| AI-assisted Development | AI-assisted analytical engineering, documentation and quality review |

### Usage & Reproducibility

Explore the reports for business context and methodology, review the SQL scripts for metric calculations and validation logic, or download the standalone HTML dashboard and open it locally in a web browser. GitHub's file view does not execute the dashboard.

Full SQL reproduction requires authorized source data, the appropriate loading workflow and a dedicated SQL Server environment. The SQL scripts alone do not constitute a complete data-loading pipeline.

## 03. Project Showcase

### Interactive Portfolio Risk Dashboard

![Interactive Consumer Lending Portfolio Risk Dashboard](images/dashboard_preview.png)

**[View Live Interactive Dashboard](https://imlamne.github.io/consumer-lending-portfolio-risk-analytics/dashboard/Portfolio_Risk_Dashboard.html)** | [Download HTML](dashboard/Portfolio_Risk_Dashboard.html)

Explore portfolio performance, growth opportunities, risk concentration, delinquency migration and intervention priorities within an integrated management decision framework.

**GROW · MAINTAIN · OPTIMIZE · RESTRICT**

### Key Findings & Business Recommendations

| Analytical Finding | Management Recommendation |
|---|---|
| Two Cash Loan channels account for **83.79% of observed application cancellations**. | Investigate conversion improvement before relaxing credit policies. |
| Two Consumer Loan channels account for **87.63% of portfolio DPD90+ loan-month observations**. | Prioritize monitoring resources based on risk concentration and intensity. |
| Historical month-to-month deterioration rates reach **59.96% for DPD30–59**, compared with 7.21% for DPD10–29. | Evaluate earlier intervention strategies through controlled pilots and break-even analysis. |
| Markov transition modeling achieves a **9.59% lower holdout Brier score** than a persistence benchmark. | Support forward-looking risk assessment within the evaluated dataset. |

The findings support differentiated portfolio management strategies rather than uniform growth and risk-control policies.

### Analytical Reliability

- **12** standardized risk metrics.
- **58/58** baseline reconciliation cells matched during SQL migration validation.
- Standardized SQL architecture, metric definitions and explicit data eligibility rules.

### Release Scope & Limitations

**V1.0 — Portfolio Risk Decision Intelligence**

This independent case study covers portfolio risk analytics, SQL implementation, interactive visualization and management decision support.

Delinquency metrics represent eligible loan-month observations rather than unique-borrower default rates, exposure-weighted NPL ratios or realized financial losses. Management recommendations require operational validation; no realized commercial gains or implemented credit policy changes are claimed.

Future development includes AI-assisted portfolio analytics, comparative productivity evaluation and native Power BI implementation.

Dataset use and distribution remain subject to the applicable source terms. Publication of data-derived findings and related artifacts requires separate rights clearance.

---
