# Last-Mile Delivery Performance & Operational Optimisation

## 1. Problem Statement
Last-mile delivery operations need to balance timely deliveries, order volumes and hub capacity. This analysis uses delivery and dark-store data to evaluate delivery performance, identify patterns behind delays, compare operational performance across hubs and locations, and recommend data-driven improvements.

## 2. Dataset Understanding
- ### Delivery Dataset Overview
- Records: 100,000
- Columns: 21
- Date coverage: 1 January 2026 – 30 June 2026
- Unique identifier: `order_id`
- Hub reference: `dark_store_id`
- Timestamp validation: Excel recognises `order_timestamp` as a valid date-time value.

- ### Categorical Data Overview
- Cities covered: 6
- Weather categories: 7
- Vehicle types: 4
- Delay categories: 3
No obvious spelling inconsistencies were identified during the initial filter inspection.

### Additional Numeric Column Checks
| Column | Minimum | Maximum |
|---|---:|---:|
| Order surge multiplier | 1 | 1.8 |
| Traffic congestion index | 1 | 10 |
| Delivery partner experience (months) | 1 | 36 |
| Order hour | 0 | 23 |
| Implied speed (km/h) | 3.2 | 21.9 |

No immediately invalid ranges identified during the initial inspection.
- Unique customer zones: 540.

- ### Dark Store Dataset Overview
- Records: 36
- Columns: 10
- Cities covered: 6
- Missing values: None found.
- Duplicate dark store IDs: None found.
- Numeric fields inspected for minimum and maximum values.
The dataset includes hub location, storage capacity, active rider count, EV charging infrastructure, average packing time and service radius.

- Imported both datasets into PostgreSQL.
- Delivery records: 100,000.
- Dark-store records: 36.
- Validated the relationship using a LEFT JOIN on dark_store_id.
- Checked for unmatched delivery records.
- Compared city values between both datasets.
- City mismatches: 0.

## 3. Data Cleaning & Preparation
### PostgreSQL Data Import & Validation
- [x] Imported both datasets into PostgreSQL.
- [x] Validated record counts.
- [x] Checked dark_store_id relationships using a LEFT JOIN.
- [x] Confirmed no unmatched delivery records.
- [x] Confirmed zero city mismatches.
- [ ] Complete further data-quality checks.
- [ ] Prepare the analysis dataset.
- [ ] - Handle missing and duplicate records where necessary.
- Correct data types and inconsistent values.
- Create required calculated fields.
- Join delivery data with dark-store data.
- Validate the prepared dataset.
- Imported both datasets into PostgreSQL.

## 4. Delivery Performance Analysis
- Total deliveries and delivery completion rate.
- On-time delivery and SLA breach rate, if supported by the data.
- Average delivery time.
- Delivery volume trends.

## 5. Operational Analysis
- Daily and weekly delivery trends.
- Peak delivery periods.
- City-wise delivery performance.
- Dark-store-wise performance.
- Hub capacity and order-volume analysis, where possible.

## 6. Root Cause Analysis
- Investigate patterns associated with delivery delays.
- Compare performance across cities, hubs and time periods.
- Examine relevant factors such as distance, order timing and hub capacity, where available.

## 7. Dashboard
- Build a dashboard to monitor delivery KPIs.
- Present delivery trends and hub/city comparisons.
- Highlight important performance gaps.

## 8. Findings & Recommendations
- Document the actual findings from the analysis.
- Identify operational improvement opportunities.
- Recommend practical actions supported by the data.

## 9. Limitations
- Document data gaps and unavailable metrics.
- Clearly mention assumptions and any simulated analysis.

## 10. Tools Used
- Microsoft Excel — initial dataset inspection and validation.
- PostgreSQL / pgAdmin — data import and relational validation.
- GitHub — project documentation and version control.
