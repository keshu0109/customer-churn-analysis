# Customer Churn, Retention & Lifetime Value Analysis

## Business problem
A subscription company is losing customers and revenue. This project finds who is leaving and what can be done.

## Dataset
[Telco Customer Churn](https://www.kaggle.com/datasets/blastchar/telco-customer-churn), a public sample of 7,043 customers.

## Tools
MySQL, SQL, Python, Pandas, NumPy, Matplotlib, Seaborn, SciPy, Jupyter

## Key findings
- Overall churn rate: 26.5%
- Churn in the first 12 months: 47.4%, after 48 months: 9.5%
- Month-to-month fiber optic customers: about 72% of lost monthly revenue

![Churn by contract](images/churn_by_Contract.png)
![Churn by tenure](images/churn_by_tenure_group.png)

## Recommendations
- Encourage yearly plans
- Improve first-year onboarding
- Investigate fiber optic price and service quality
- Trial free tech support
- Encourage automatic payments

## Limitations
Results show associations, not causes. Lifetime value is a simple estimate.

## How to run
Put the dataset in `data/`, install the libraries, start MySQL and run `notebooks/churn_analysis.ipynb`.