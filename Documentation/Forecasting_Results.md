# Forecasting Results

## 1. Forecasting Objective

The forecasting work estimates monthly registered BEV and PHEV populations for Washington State. Total EV is calculated as the sum of the two component forecasts.

The dataset contains 116 monthly observations from January 2017 through August 2026.

## 2. Evaluation Design

### Final chronological holdout

- Training period for the principal statistical models: January 2017–August 2025 (104 observations).
- Final holdout: September 2025–August 2026 (12 observations).

For the ML supervised dataset, lag features reduce the usable sample to 104 rows:

- ML training: January 2018–August 2025 (92 rows).
- ML final holdout: September 2025–August 2026 (12 rows).

The final holdout was kept separate from model selection and used for final evaluation.

### Rolling-origin validation

Six historical origins were evaluated, each with a 12-month forecast horizon and a 6-month step. The windows overlap by six months, so their errors are not statistically independent.

### Metrics

- **MAE:** Mean Absolute Error.
- **RMSE:** Root Mean Squared Error; gives greater weight to larger errors.
- **MAPE:** Mean Absolute Percentage Error.

## 3. Baseline Models

Three baselines were tested: Naïve, Seasonal Naïve, and Drift.

Drift performed best among the baseline methods on the final holdout and across the baseline rolling-origin averages.

Final holdout Drift metrics:

| Target | MAE | RMSE | MAPE |
|---|---:|---:|---:|
| BEV | 5,832.04 | 6,069.48 | 2.50% |
| PHEV | 824.00 | 1,025.87 | 1.43% |
| Total EV | 5,459.47 | 5,620.00 | 1.89% |

## 4. Statistical Models

Holt Linear Trend, Holt Damped Trend, and ARIMA were evaluated.

### Final holdout comparison

| Target | Model | MAE | RMSE | MAPE |
|---|---|---:|---:|---:|
| BEV | Drift | 5,832.04 | 6,069.48 | 2.50% |
| BEV | Holt Damped Trend | 6,388.47 | 8,004.65 | 2.70% |
| BEV | Holt Linear Trend | 7,058.39 | 8,858.40 | 2.98% |
| BEV | ARIMA | 7,268.13 | 9,120.14 | 3.07% |
| PHEV | Drift | 824.00 | 1,025.87 | 1.43% |
| PHEV | Holt Damped Trend | 2,383.54 | 3,074.87 | 4.13% |
| PHEV | Holt Linear Trend | 2,513.74 | 3,243.87 | 4.35% |
| PHEV | ARIMA | 2,778.64 | 3,543.26 | 4.81% |
| Total EV | Drift | 5,459.47 | 5,620.00 | 1.89% |
| Total EV | Holt Damped Trend | 8,759.17 | 11,056.90 | 2.97% |
| Total EV | Holt Linear Trend | 9,558.88 | 12,081.95 | 3.24% |
| Total EV | ARIMA | 10,033.20 | 12,643.96 | 3.40% |

ARIMA performed best on average in the statistical rolling-origin comparison, but Drift performed best on the final holdout. This difference is important: rolling validation and the final holdout represent different historical periods and can produce different model rankings.

## 5. Machine Learning Models

Random Forest Regressor and Gradient Boosting Regressor were evaluated using a reduced set of 10 time-based features and recursive 12-month forecasting.

### Rolling-origin average results

| Target | Model | MAE | RMSE | MAPE |
|---|---|---:|---:|---:|
| BEV | Drift | 14,486.51 | 16,565.02 | 10.93% |
| BEV | Gradient Boosting | 28,899.18 | 31,321.29 | 22.12% |
| BEV | Random Forest | 29,483.51 | 31,792.36 | 22.67% |
| PHEV | Drift | 2,414.47 | 2,792.46 | 6.12% |
| PHEV | Gradient Boosting | 6,096.19 | 6,588.91 | 16.03% |
| PHEV | Random Forest | 6,116.23 | 6,590.38 | 16.12% |
| Total EV | Drift | 16,900.98 | 19,342.95 | 9.83% |
| Total EV | Gradient Boosting | 34,995.37 | 37,905.45 | 20.72% |
| Total EV | Random Forest | 35,599.74 | 38,377.44 | 21.17% |

Drift outperformed both ML models on rolling-origin average metrics for every target.

### Final holdout results

| Target | Model | MAE | RMSE | MAPE |
|---|---|---:|---:|---:|
| BEV | Drift | 5,832.04 | 6,069.48 | 2.50% |
| BEV | Random Forest | 30,619.60 | 31,643.78 | 13.12% |
| BEV | Gradient Boosting | 33,917.53 | 34,868.93 | 14.55% |
| PHEV | Drift | 824.00 | 1,025.87 | 1.43% |
| PHEV | Random Forest | 5,187.70 | 5,245.23 | 9.04% |
| PHEV | Gradient Boosting | 6,160.62 | 6,220.32 | 10.74% |
| Total EV | Drift | 5,459.47 | 5,620.00 | 1.89% |
| Total EV | Random Forest | 35,807.29 | 36,846.72 | 12.32% |
| Total EV | Gradient Boosting | 40,078.15 | 41,047.45 | 13.80% |

Random Forest performed better than Gradient Boosting on the final holdout, although Gradient Boosting was marginally better on rolling-origin averages. Neither ML model approached Drift's holdout accuracy.

## 6. Selected Model

Drift was retained as the preferred forecasting method because it achieved the lowest MAE, RMSE, and MAPE across BEV, PHEV, and Total EV on the final holdout.

The model uses the average monthly change between the first and last observations in its training history. It is a simple extrapolation method and does not guarantee that the same increment will continue.

## 7. Future Forecasts

The final Drift model was refitted using all 116 observations through August 2026.

### Forecast summary

| Forecast horizon | Forecast month | BEV | PHEV | Total EV |
|---|---|---:|---:|---:|
| 6 months | February 2027 | 253,567 | 60,605 | 314,172 |
| 12 months | August 2027 | 265,409 | 63,229 | 328,639 |

These values are model projections, not observed registrations.

## 8. Uncertainty Analysis

Historical rolling-origin forecast errors were used to construct empirical lower, median, and upper error scenarios by forecast horizon.

At August 2027, the empirical scenarios were:

| Target | Lower scenario | Median scenario | Upper scenario |
|---|---:|---:|---:|
| BEV | 282,591 | 296,317 | 296,908 |
| PHEV | 65,105 | 68,858 | 69,239 |
| Total EV | 347,697 | 365,189 | 366,012 |

**Interpretation caution:** These are empirical historical error scenarios, not calibrated or guaranteed prediction intervals. There are only six historical error observations per horizon, and the rolling windows overlap. The scenario ranges may not capture future structural changes or market shocks.

## 9. Main Forecasting Conclusion

The simpler Drift method outperformed the tested Holt, ARIMA, Random Forest, and Gradient Boosting approaches on the final holdout. The results support selecting a model based on measured performance rather than complexity.
