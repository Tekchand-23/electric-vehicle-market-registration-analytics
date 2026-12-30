# Data Analysis Findings

## 1. Dataset Scope

The historical monthly dataset contains 116 observations from January 2017 to August 2026. It tracks registered Battery Electric Vehicles (BEVs), Plug-in Hybrid Electric Vehicles (PHEVs), and their combined total in Washington State.

The measure is registered vehicle population (stock), not monthly sales (flow).

## 2. Data Quality and Validation

The extracted time series was checked for:

- Missing values.
- Duplicate dates.
- Missing monthly intervals.
- Negative registration counts.
- Consistency between total EVs and the sum of BEVs and PHEVs.

The validation work found no issues in these checks. The relationship `ev_total = bev_count + phev_count` held across the historical records.

## 3. Latest Observed Population

As of August 2026:

| Measure | Registrations | Share |
|---|---:|---:|
| BEV | 241,724 | 80.65% |
| PHEV | 57,981 | 19.35% |
| Total EV | 299,705 | 100.00% |

BEVs represented approximately four-fifths of the registered EV population at the latest observation.

## 4. Historical Growth

- Annual EV population growth peaked at 44.76% in 2023.
- Annual growth moderated to 22.81% in 2025.
- The August 2026 month-over-month change was -923 vehicles.
- Despite that one-month decline, year-over-year growth in August 2026 was +31,916 vehicles, or +11.92%.

A single month of decline should not be treated as proof that demand or the long-term registered EV population trend has reversed. Monthly changes can fluctuate, and the measure is a registered population stock.

## 5. BEV and PHEV Mix

The BEV share increased from 65.47% in 2017 to 80.65% in August 2026. This indicates that BEVs became a larger proportion of the registered EV population over the period.

## 6. Data Distribution and Outlier Review

The monthly-change analysis flagged two PHEV observations using the IQR-based outlier check. They were retained because the analysis did not establish that they were data errors. Statistical outlier flags are investigation signals; they are not, by themselves, grounds for deleting observations.

## 7. Interpretation and Business Considerations

1. The registered EV population continued to grow over the long term, although the growth rate moderated from its 2023 peak.
2. BEVs made up an increasing share of the total registered EV population.
3. A one-month decrease should be interpreted in the context of year-over-year and longer-term movement.
4. Historical registration patterns alone do not establish the causes of growth or decline.

## 8. Analytical Limitations

This analysis describes historical registered population patterns. It does not directly measure new sales, consumer demand, vehicle usage, charging availability, policy impact, or causal relationships. Any business interpretation should respect those boundaries.
