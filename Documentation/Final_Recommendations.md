# Final Recommendations and Project Conclusion

## 1. Final Model Recommendation

Retain the Drift forecasting method as the preferred approach for this project.

The decision is supported by its final holdout performance:

| Target | MAE | RMSE | MAPE |
|---|---:|---:|---:|
| BEV | 5,832.04 | 6,069.48 | 2.50% |
| PHEV | 824.00 | 1,025.87 | 1.43% |
| Total EV | 5,459.47 | 5,620.00 | 1.89% |

Drift outperformed the evaluated Holt, ARIMA, Random Forest, and Gradient Boosting models on the final holdout for all three targets.

## 2. Forecast Outlook

Using observations through August 2026, the selected model projects:

- February 2027: 314,172 total registered EVs.
- August 2027: 328,639 total registered EVs.

These are conditional projections based on the historical average monthly increment. They should not be presented as guaranteed outcomes or official forecasts.

## 3. Business Interpretation

- BEVs account for the majority of the registered EV population and their share increased over the historical period.
- The total registered EV population continued to grow year over year as of August 2026, despite a small month-over-month decline in that month.
- The observed moderation in annual growth compared with the 2023 peak should be monitored in future data updates.
- Registration-population trends should not be interpreted as monthly sales or direct measures of consumer demand.

## 4. Monitoring Recommendations

When new monthly observations become available:

1. Append and validate the latest monthly data.
2. Recheck missing dates, duplicate records, negative counts, and the BEV + PHEV = Total relationship.
3. Compare actual registrations with the previous forecast.
4. Track MAE, RMSE, and MAPE over newly observed periods.
5. Reassess the model if forecast errors increase or the historical growth pattern changes materially.
6. Refit the selected model using the latest available history when a new forecast is required.

## 5. Limitations

- The historical series contains only 116 monthly observations.
- Drift extrapolates a long-term average monthly increment and may not adapt quickly to structural changes.
- Rolling-origin validation windows overlap and are not independent.
- The empirical error scenarios have only six observations per horizon and are not calibrated prediction intervals.
- The project does not establish causal drivers of EV registration growth.
- The underlying metric is registered population, not monthly sales.

## 6. Final Conclusion

This project demonstrates an end-to-end approach to EV registration analytics, from structured data extraction and validation through exploratory analysis and forecasting evaluation.

The modeling experiments show that more complex methods do not necessarily produce better forecasts on a small historical time series. Drift was selected because it delivered the strongest final holdout performance across BEV, PHEV, and Total EV.

The project should be presented as a data analytics and forecasting case study, with transparent validation, model comparison, and limitations.
