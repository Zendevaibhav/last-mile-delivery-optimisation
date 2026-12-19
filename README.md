# Last-Mile Delivery Performance Analysis

Analysis of last-mile delivery performance, SLA adherence, dark-store operations and delivery delays.

## Problem Statement

Last-mile delivery operations need to balance timely deliveries, order volumes and hub capacity. This project analyses delivery and dark-store data to identify delay patterns, compare operational performance across locations and highlight areas that may need improvement.

## Dataset Overview

- **Delivery records:** 100,000
- **Dark stores:** 36
- **Cities:** 6
- **Analysis period:** January–June 2026

## Business Questions

- How often are deliveries late or severely delayed?
- How do distance, traffic, weather and order time relate to delays?
- Which cities and dark stores have higher delay rates?
- What do order volumes and store-level operational metrics reveal?

## Key Findings

- **22.23%** of orders were delivered late, while **6.75%** had severe delays.
- Long-distance orders under high traffic had an **82.90% severe-delay rate**.
- Severe delays were higher during morning and evening peak periods.
- Heavy rain had a **23.42% severe-delay rate**.
- Mumbai had the highest city-level severe-delay rate at **8.69%**.
- Lower Parel dark store had the highest severe-delay rate at **9.39%**.

## Power BI Dashboard

The dashboard is organised into two pages:

### Page 1 – Delivery Performance Overview

- Overall delivery KPIs.
- Severe-delay patterns by order hour.
- Delay rates by distance and traffic.
- City-level performance comparison.
- Dark-store performance and operational metrics.

### Page 2 – Weekly Performance Tracker

- Weekly order volumes.
- Weekly late and severe-delay percentages.
- Average delivery time by week.
- Week-on-week performance trends.

## Tools Used

- **PostgreSQL:** Data validation, joins and SQL analysis.
- **Excel:** Initial data checks.
- **Power BI:** Data modelling, DAX measures and dashboard development.

## Recommendations

- Review delivery planning for long-distance orders in high-traffic areas.
- Examine delivery capacity during peak hours.
- Investigate dark stores with higher severe-delay rates.
- Consider weather conditions when planning delivery operations.

These are suggested improvements based on the analysis, not changes implemented in a live operation.

## Limitations

- The analysis covers January to June 2026.
- Findings show patterns and associations, not proof of causation.
- Rider workload is estimated using total orders divided by listed active riders. It does not represent actual daily workload.
- The analysis is limited to the factors available in the dataset.
