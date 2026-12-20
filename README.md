# Last-Mile Delivery Performance Analysis

Analysis of last-mile delivery performance, SLA adherence, dark-store operations and delivery delays.

## Problem Statement

Last-mile delivery operations need to maintain timely deliveries while managing order volumes and store-level operations. This project analyses delivery and dark-store data to identify patterns behind delivery delays, compare performance across locations and highlight operational areas that may need attention.

## Dataset Overview

- **Delivery records:** 100,000
- **Dark stores:** 36
- **Cities:** 6
- **Analysis period:** January–June 2026

## Business Questions

- How often are deliveries late or severely delayed?
- How do distance, traffic, weather and order time relate to delays?
- Which cities and dark stores have higher delay rates?
- How do order volumes and store-level operational metrics vary across locations?

## Key Findings

- **22.24%** of orders were delivered late, while **6.75%** had severe delays.
- Long-distance orders under high traffic had an **82.90% severe-delay rate**.
- Morning and evening peak periods had higher severe-delay rates than other hours.
- Heavy rain had a **23.42% severe-delay rate**.
- Mumbai had the highest city-level severe-delay rate at **8.69%**.
- Lower Parel dark store had the highest severe-delay rate at **9.39%**.

## Power BI Dashboard

**Explore the dashboard:** [Download Power BI Dashboard (.pbix)](Last_mile_delivery_Dashboard.pbix)

The dashboard is organised into two pages:

### **Page 1 – Delivery Performance Overview**

Provides an overview of delivery KPIs and analyses severe-delay patterns by order hour, distance, traffic, city, dark-store location and weather condition. It helps identify where delivery delays are concentrated and which operational conditions and locations may need further investigation.

![Delivery Performance Overview](screenshots/last_min_delivery-dash1.png)

### **Page 2 – Weekly Delivery Performance**

Tracks delivery performance across years, months and weeks using order volume, late and severe-delay rates, and average delivery time. It allows users to examine performance over different periods and identify changes in weekly delivery trends.

![Weekly Delivery Performance](screenshots/last_min_delivery-dash2.png)

## Tools Used

- **PostgreSQL:** Data validation, joins and SQL analysis.
- **Excel:** Initial data checks.
- **Power BI:** Data modelling, DAX measures and dashboard development.

## Recommendations

- Delivery planning: Review long-distance orders in high-traffic areas, where severe delays are particularly concentrated.
- Peak-hour operations: Examine order volumes and delivery capacity during morning and evening peak periods.
- Store performance: Investigate dark stores with consistently higher severe-delay rates and review their operating conditions.
- Weather planning: Consider additional delivery buffers or contingency planning during heavy rain.

## Limitations

- The analysis covers January to June 2026.
- Findings show patterns and associations, not proof of causation.
- Rider workload is estimated using total orders divided by listed active riders. It does not represent actual daily workload.
- The analysis is limited to the factors available in the dataset.
