# Washington State EV Market & Registration Analytics

An end-to-end data analytics and forecasting project examining the registered electric vehicle population in Washington State.

## Project Overview

This project analyzes monthly Battery Electric Vehicle (BEV) and Plug-in Hybrid Electric Vehicle (PHEV) registration-population trends and forecasts future registered population levels.

**The dataset measures registered EV population (stock), not monthly vehicle sales (flow).**

## Objectives

- Extract monthly EV population history from MySQL.
- Validate data quality and monthly continuity.
- Analyze EV population trends, composition, and growth.
- Prepare time-based forecasting features.
- Compare baseline, statistical, and machine learning forecasting models.
- Select a model using chronological validation and a final holdout.
- Generate 6-month and 12-month projections and assess historical forecast errors.

## Latest Historical Snapshot

August 2026:

| Measure | Count |
|---|---:|
| BEV | 241,724 |
| PHEV | 57,981 |
| Total EV | 299,705 |

BEVs represented approximately 80.65% of the total and PHEVs 19.35%.

## Technology Stack

- Python
- Jupyter Notebook
- Pandas and NumPy
- Matplotlib and forecasting / machine learning libraries
- MySQL
- Excel
- Power BI

## Project Structure

The project workspace is organized into the following areas:

```text
Electric Vehicle Market & Registration Analytics/
├── Datasets/
├── Documentation/
│   ├── Phase_1_Data_Cleaning_Documentation.md
│   ├── Project_Overview.md
│   ├── Data_Analysis_Findings.md
│   ├── Forecasting_Results.md
│   └── Final_Recommendations.md
├── Excel/
├── Machine learning/
│   ├── 01_Business_Understanding.md
│   ├── 02_Data_Extraction/
│   ├── 03_EV_Exploratory_Data_Analysis.ipynb
│   ├── 04_Data_Preparation.ipynb
│   ├── 05_Baseline_Forecasting.ipynb
│   └── 06_ML_Forecasting.ipynb
├── MySQL/
├── PowerBI/
└── Python/
```

Adjust the tree if your actual local folder names or contents differ before publishing.

## Forecasting Approach

The project evaluates:

- Naïve and Seasonal Naïve baselines
- Drift
- Holt Linear Trend
- Holt Damped Trend
- ARIMA
- Random Forest Regressor
- Gradient Boosting Regressor

BEV and PHEV are forecast separately. Total EV is derived as the sum of their forecasts.

### Validation

- Statistical model training period: January 2017–August 2025.
- ML supervised training period: January 2018–August 2025, after lag-feature construction.
- Final holdout: September 2025–August 2026.
- Rolling-origin validation: six historical origins, 12-month horizons, 6-month steps.
- Metrics: MAE, RMSE, and MAPE.

The rolling-origin windows overlap; their errors should not be treated as independent observations.

## Final Model and Results

Drift was selected because it achieved the best final holdout results across all targets.

| Target | MAE | RMSE | MAPE |
|---|---:|---:|---:|
| BEV | 5,832.04 | 6,069.48 | 2.50% |
| PHEV | 824.00 | 1,025.87 | 1.43% |
| Total EV | 5,459.47 | 5,620.00 | 1.89% |

The tested machine learning models did not outperform Drift. This is an important finding: model complexity alone does not guarantee better forecasting accuracy.

## Future Projections

Using the full historical dataset through August 2026:

| Horizon | Month | BEV | PHEV | Total EV |
|---|---|---:|---:|---:|
| 6 months | February 2027 | 253,567 | 60,605 | 314,172 |
| 12 months | August 2027 | 265,409 | 63,229 | 328,639 |

These are model projections, not observed future registrations or guaranteed outcomes.

## Uncertainty and Limitations

Historical rolling-origin errors were used to create empirical lower, median, and upper scenarios by horizon. These are not calibrated prediction intervals. Each horizon has only six historical error observations, and the rolling windows overlap.

Other limitations:

- Only 116 monthly observations are available.
- Drift assumes the historical average monthly increment remains a reasonable approximation.
- The analysis does not identify causal drivers of EV registration growth.
- Registered population should not be confused with monthly sales or demand.

## Documentation

See the `Documentation/` folder for:

- [Project Overview](Documentation/Project_Overview.md)
- [Data Analysis Findings](Documentation/Data_Analysis_Findings.md)
- [Forecasting Results](Documentation/Forecasting_Results.md)
- [Final Recommendations](Documentation/Final_Recommendations.md)

## Disclaimer

This project is an independent analytical exercise using historical EV registration data. Forecasts are estimates based on the methods and data described in the project; they are not official forecasts or guarantees.
