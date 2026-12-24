# Customer Churn & Retention Analysis

## Project Overview

Customer churn is a major challenge for telecommunications companies. Losing existing customers can affect revenue and business growth.

This project analyses customer churn patterns to identify customer segments with higher churn rates and provide actionable recommendations to improve customer retention.

## Project Objectives

- Calculate the overall customer churn rate.
- Identify customer segments with higher churn rates.
- Analyse churn based on contract type, tenure, payment method, internet service and monthly charges.
- Identify patterns associated with customer churn.
- Provide business recommendations to improve customer retention.

## Tools & Technologies

- Microsoft Excel: Data cleaning, validation and preliminary analysis.
- MySQL: Data analysis, aggregations and customer segmentation.
- Power BI: Data modelling, DAX measures, interactive visualisations and dashboard development.

## Dataset Overview

- Total records: 7,043 customers.
- Original columns: 21.
- Target variable: Churn.
- Key attributes: Tenure, Contract, Payment Method, Internet Service, Monthly Charges, Total Charges and additional services.

## Data Cleaning & Preparation

- Checked missing values and duplicate customer IDs.
- Reviewed data types and categorical values.
- Cleaned text fields.
- Created customer tenure groups.
- Created monthly charge categories.
- Prepared the dataset for analysis and visualisation.

## Key Business Findings

| Business Factor | Churn Rate |
|---|---:|
| Month-to-month contract | 42.71% |
| One-year contract | 11.27% |
| Two-year contract | 2.83% |
| Electronic check payment | 45.29% |
| Fiber optic internet | 41.89% |
| Customer tenure: 0–1 year | 47.44% |
| High monthly charges | 35.36% |

Overall Customer Churn Rate: 26.54%

## Business Insights

1. Month-to-month customers show substantially higher churn than customers with longer-term contracts.
2. Customers in their first year have the highest churn rate.
3. Electronic-check customers show higher churn than customers using automatic payment methods.
4. Fiber-optic customers have a higher churn rate than DSL and customers without internet service.
5. Customers in the high monthly-charge group show higher churn than customers in the low and medium groups.

These findings indicate associations and do not independently establish the causes of customer churn.

## Business Recommendations

- Introduce retention offers for month-to-month customers.
- Improve onboarding and engagement during the first year.
- Investigate why electronic-check customers have higher churn.
- Examine service quality and customer experience among fiber-optic customers.
- Review pricing and perceived value for customers with higher monthly charges.
- Monitor customer churn regularly through an interactive dashboard.

## Power BI Dashboard

The interactive dashboard includes:

- Total Customers
- Churned Customers
- Retained Customers
- Overall Churn Rate
- Churn by Contract Type
- Churn by Payment Method
- Churn by Internet Service
- Churn by Customer Tenure
- Churn by Monthly Charges
- Churn by Online Security
- Churn by Contract and Tenure
- Interactive slicers for Contract Type, Internet Service and Senior Citizen Status

### Dashboard Preview

![Customer Churn Power BI Dashboard](Dashboard.png)

## Project Files

- `Churn_cleaned1.csv` – Cleaned dataset.
- `telco_churn.sql` – SQL analysis queries.
- `churn_dashboard1.pbix` – Interactive Power BI dashboard.
- `Dashboard.png` – Dashboard screenshot.

## Conclusion

This project demonstrates how Excel, SQL and Power BI can be used together to analyse customer churn, identify high-risk customer segments and communicate actionable business insights through an interactive dashboard.
