<p align="center">
  <img src="outputs/XYNZ_banner.jpeg" alt="XYNZ_bank" width="100%">
</p>

# XYNZ Bank: Customer Segmentation & Value Drivers

>### Which customers create the most value for the bank, what drives that value, and what strategies should the bank take?

>#### Tools: R Studio · silhouette score · K-means clustering · Linear regression · Predictive modeling · CART Model

---

## 1. Business problem

XYNZ Bank wants to understand its customers better in order to grow customer lifetime value (CLV). The analysis answers three questions:

1. Can the customer data be trusted, and how should unusual records (outliers) be handled?
2. What distinct customer groups exist, and which are the most and least profitable customer segments?
3. Which customer characteristics drive CLV, and what actions follow?

## 2. Data

10,000 customer records with 7 variables: products held, income, transactions, age, age category, yield and CLV. There were no missing values and no customer ID in the dataset. Data investigation is required for records with Income = 0;  whether these are true zeros, missing values or whether something else applies. CLV is a derived value from other attributes, but the true definition is unknown in the case context.

>###### ⚠️ Raw customer data is not included in this repository.

## 3. Approach

| Step | Method | Output |
|---|---|---|
| 1. Data quality | Missing data, duplicate data, validity and 1st-99th percentile outlier checks | Clean, trusted dataset (all records retained) |
| 2. Exploration | Correlation, t-tests, ANOVA | Link between CLV and income, activity, products and age |
| 3. Segmentation | K-means on 4 standardized variables (products, income, transactions, age); silhouette scores to compare 4, 6 and 8 clusters | six customer segments, profiled on yield and CLV |
| 4. Prediction | Multiple linear regression with standardized coefficients and sensitivity checks | Ranked drivers of CLV |

<p align="center">
  <img src="outputs/cluster_process.jpeg" alt="cluster_process" width="100%">
</p>

## 4. Key findings

- **Zero income is not inactivity.** 16.9% of customers report zero income, yet 93.3% of them still transact. All records were kept.
- **Activity matters more than age.** Correlation with CLV: income 0.78, transactions 0.65, yield 0.56, products 0.46, age 0.05.
- **Under-30s have lower CLV** ($1,246 vs $2,079), but this reflects lower income and activity, not proven undervaluation.
- **Six segments with substantially different value profiles:**

  | Segment | Size | Avg CLV | Note |
  |---|---|---|---|
  | Elite Earners | 469 | $4,365 | Highest CLV and income |
  | Multi-Product Core | 1,270 | $3,311 | Holds the most products |
  | Single Product Earners | 2,000 | $2,229 | One product, solid activity |
  | Senior Stalwarts | 2,380 | $1,421 | Highest yield, 43% of total yield |
  | Mid-Life Balancers | 1,290 | $1,963 | Lower income, more products |
  | Young Starters | 2,591 | $935 | Lowest value on every measure |

- **Four-predictor linear regression estimates CLV = - 348.3 (intercept)+ 0.59 Income + 2.21 Transaction_Count + 5.16 Age + 519.5 Product holding. However, income is found as the strongest CLV driver** (standardized beta 0.62), ahead of transactions (0.28), products (0.25) and age (0.07). One extra product is linked to about $519 more CLV. The model explains 86% (R²) of CLV variation in-sample.

## 5. Recommendations

1. **Cross-sell to Elite Earners.** Offer a savings account or credit card to this small, high-value group.
2. **Retain Senior Stalwarts.** Priority banking for the top quarter by yield, plus mutual fund or savings offers.
3. **Engage Mid-Life Balancers.** Short-term fee relief, discounts for adding a product and rewards for regular transactions.

Success for each action should be measured net of programme costs.

## 6. Assumptions & limitations

- Findings are associations, not proof of cause and effect.
- R² is in-sample; it is not prediction accuracy. Two extreme CLV records were removed (R² 0.86, or 0.72 with them).
- The CLV formula is unknown, so under-valuation of any group cannot be established.
- The same inputs explain only 14% of yield variation, so CLV was chosen as the main outcome.

## 7. Repository structure

```
├── scripts/       # R code: quality checks, clustering, regression
├── report/        # Presentation (PDF)
├── outputs/       # Charts: silhouette plots, cluster profiles, model fit
└── README.md
```
---
>Please take consent from the author before reusing this.

>**Author:** Tahsin Taher · [LinkedIn](https://www.linkedin.com/in/tahsintaher)
