# Last-Mile Delivery Performance Analysis

## About the Project

I analysed 100,000 delivery records across six Indian cities to understand where delivery delays occur and what patterns are associated with them.

I also used dark-store data to compare delivery performance across locations and examine whether factors such as distance, traffic and store capacity could help explain the differences.

## Data Used

| Dataset | Records | Details |
|---|---:|---|
| Last-Mile Deliveries | 100,000 | Order details, delivery times, distance, traffic, weather and vehicle type |
| Dark-Store Locations | 36 | Store locations, rider count, storage capacity and packing time |

The data covers January to June 2026 across Mumbai, Bengaluru, Delhi NCR, Pune, Hyderabad and Chennai.

## Data Preparation

- Inspected both datasets in Excel for missing values, duplicates and inconsistent entries.
- Checked delivery delay calculations against actual and promised delivery times.
- Imported the datasets into PostgreSQL.
- Joined deliveries with dark-store information using `dark_store_id`.
- Checked record counts and unmatched store references.

## What I Found

### Overall Performance

Out of 100,000 orders, 77.77% were delivered on time or early. However, 22.23% experienced delays, including 6.75% severe delays.

Average delivery time was 10.11 minutes, and average delivery delay was -3.64 minutes (deliveries were early on average).

### Distance and Traffic

This was one of the clearest patterns in the analysis.

Long-distance deliveries under high traffic had an 82.90% severe-delay rate. The rate was 52.55% for long-distance deliveries under medium traffic.

Short-distance deliveries had no severe delays across the three traffic categories.

### Peak Hours

Morning and evening peak periods had severe-delay rates of around 10%, compared with 4.36% during other hours.

The evening period also had the highest order volume, with 22,784 orders.

### City and Store Performance

Mumbai had the highest city-level severe-delay rate at 8.69%, while Chennai had the lowest at 5.62%.

At store level, all five Mumbai stores were among the six stores with the highest severe-delay rates. Lower Parel (DS-110) recorded the highest rate at 9.39%.

### Weather and Surge

Monsoon Heavy Rain had a severe-delay rate of 23.42%. Fog/Smog also showed a higher rate than clear weather.

An interesting data pattern was that every high-surge order occurred during Monsoon Heavy Rain. This means the separate effects of weather and surge cannot be established from this dataset.

## What Could Be Improved

Based on these findings, I would focus on:

- Reviewing long-distance routes that operate under heavy traffic.
- Checking rider availability and order allocation during peak hours.
- Investigating why Mumbai stores have higher severe-delay rates.
- Monitoring delivery performance more closely during heavy rain and poor visibility.

These are recommendations from the analysis, not changes implemented in a live operation.

## Tools

- Excel
- PostgreSQL / pgAdmin
- GitHub

## Limitations

- The analysis covers six months of data.
- Available rider counts do not show actual rider availability during individual shifts.
- The results show relationships between variables, not proof of what caused a delay.
- Weather and high-surge conditions overlap in this dataset.
