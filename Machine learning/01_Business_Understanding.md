# Phase 4 – Machine Learning
## Step 1: Business Understanding

**Project:** Electric Vehicle Market & Registration Analytics

**ML Project:** Washington State EV Market Growth Forecasting & Predictive Analytics

### 1. Business Problem

Historical Washington State EV registration data describes past electric vehicle market growth. However, historical analysis alone does not provide estimates of future EV population.

This project aims to use historical monthly registration data to forecast future EV population and understand BEV and PHEV adoption patterns.

### 2. Business Objectives

| ID | Objective |
|---|---|
| BO-01 | Forecast total EV population |
| BO-02 | Forecast BEV population |
| BO-03 | Forecast PHEV population |
| BO-04 | Compare BEV and PHEV adoption trends |

### 3. Business Questions

1. What will the total EV population look like after six months?
2. What will the total EV population look like after twelve months?
3. How will BEV and PHEV populations change?
4. Which vehicle category is expected to grow faster?
5. How reliable are the predictions?
6. What business insights can be derived from the forecasts?

### 4. Stakeholders

- Automotive manufacturers
- EV infrastructure providers
- Government and policymakers
- Automotive market analysts
- Business strategists

### 5. Prediction Targets

| Target | Description | Problem Type |
|---|---|---|
| Total EV Population | Total registered EVs | Regression |
| BEV Population | Total registered BEVs | Regression |
| PHEV Population | Total registered PHEVs | Regression |

Prediction grain: One calendar month.

### 6. Dataset Information

| Property | Description |
|---|---|
| Database | electric_vehicle_analytics |
| Vehicle table | ev_population |
| Historical table | ev_population_size_history |
| Current vehicle records | Approximately 299,705 |
| Historical observations | 116 monthly snapshots |
| Historical period | January 2017 – August 2026 |
| Geographic coverage | Washington State |
| Vehicle categories | BEV and PHEV |

### 7. Forecasting Requirements

- Forecasting frequency: Monthly
- Forecast horizon: 6 months
- Forecast horizon: 12 months
- Six-month forecast: September 2026 – February 2027
- Twelve-month forecast: September 2026 – August 2027

### 8. Success Criteria

- Evaluate models using MAE and RMSE.
- Use suitable percentage-based evaluation metrics.
- Compare performance against baseline forecasting methods.
- Apply chronological and rolling-origin validation.
- Verify forecast consistency.
- Provide understandable business interpretations.
- Maintain reproducibility and documentation.

### 9. Assumptions and Limitations

- Historical trends may change.
- External economic and policy factors may influence EV adoption.
- Historical data ends in August 2026.
- The dataset contains limited monthly observations.
- Registered EV population is not equivalent to monthly vehicle sales.
- Initial forecasting will primarily use historical registration patterns.

### 10. Project Scope

**Included:** EV population forecasting, BEV and PHEV forecasting, EDA, feature engineering, statistical models, selected ML models, model evaluation and business interpretation.

**Excluded:** Individual purchase prediction, EV pricing prediction, charging station demand prediction and individual customer behaviour prediction.

### 11. Expected Business Outcome

Develop a validated and interpretable forecasting solution that estimates future Washington State EV population over six and twelve months and provides insights into BEV and PHEV adoption patterns.

**Status:** Step 1 – Business Understanding completed.

**Next:** Step 2 – Data Extraction and Data Understanding.