# Washington State Electric Vehicle Market & Registration Analytics

## 1. Project Overview

This project analyzes the growth and composition of the registered electric vehicle (EV) population in Washington State and develops monthly forecasts for Battery Electric Vehicles (BEVs) and Plug-in Hybrid Electric Vehicles (PHEVs).

The work follows an end-to-end analytics workflow covering data extraction, validation, exploratory analysis, data preparation, statistical forecasting, machine learning experiments, model comparison, and future projections.

## 2. Business Problem

Understanding the size and evolution of the registered EV population can support market monitoring and planning. The project investigates how the registered EV population has changed over time, how BEVs and PHEVs contribute to the total, and what the historical trend suggests about the next 6 and 12 months.

**Important definition:** The dataset represents the registered EV population (a stock measure), not monthly vehicle sales (a flow measure). Changes in the registered population should therefore not be described as monthly sales.

## 3. Objectives

- Analyze historical monthly EV registrations in Washington State.
- Examine BEV and PHEV population trends and their contribution to total EVs.
- Validate the completeness and consistency of the historical time series.
- Prepare time-based features for forecasting experiments.
- Establish baseline forecasting performance.
- Evaluate statistical and machine learning forecasting approaches.
- Select a forecasting approach using chronological validation and a final holdout.
- Produce 6-month and 12-month projections with an explanation of uncertainty and limitations.

## 4. Data

The forecasting dataset contains 116 monthly observations from January 2017 through August 2026.

| Field | Description |
|---|---|
| `date` | Monthly observation date |
| `bev_count` | Registered Battery Electric Vehicle population |
| `phev_count` | Registered Plug-in Hybrid Electric Vehicle population |
| `ev_total` | Total registered EV population, equal to BEV plus PHEV |

The historical data was extracted from the MySQL table `ev_population_size_history` in the `electric_vehicle_analytics` database.

Latest observed values (August 2026):

| Measure | Value |
|---|---:|
| BEV | 241,724 |
| PHEV | 57,981 |
| Total EV | 299,705 |

## 5. Tools and Technologies

- Python and Jupyter Notebook for extraction support, analysis, preparation, and forecasting.
- Pandas and NumPy for data manipulation.
- Matplotlib and statistical/ML libraries for analysis and modeling.
- MySQL for structured data storage and extraction.
- Excel and Power BI as supporting project components in the wider project workspace.

The exact implementation details and outputs are recorded in the project notebooks.

## 6. Project Workflow

1. Business understanding and scope definition.
2. MySQL data extraction.
3. Data quality checks and exploratory data analysis.
4. Feature engineering and chronological data preparation.
5. Baseline forecasting.
6. Statistical forecasting (Drift, Holt methods, and ARIMA).
7. Machine learning experiments (Random Forest and Gradient Boosting).
8. Rolling-origin validation and final holdout evaluation.
9. Final model selection, future forecasting, and uncertainty analysis.

## 7. Forecasting Design

- BEV and PHEV are modeled as separate targets.
- Total EV is derived as `BEV + PHEV`; it is not independently forecast.
- Forecast horizons are 6 and 12 months.
- The final holdout covers September 2025 through August 2026.
- Model evaluation uses chronological splits and MAE, RMSE, and MAPE.
- Recursive forecasting is used for the tree-based ML models so that actual values from future holdout months are not used as lag features.

## 8. Scope and Interpretation

The project is a historical registration-population analysis and forecasting exercise. It does not estimate vehicle sales, explain causal drivers, or guarantee future registration levels. Forecasts are conditional projections based on historical patterns and should be interpreted alongside the documented limitations.
