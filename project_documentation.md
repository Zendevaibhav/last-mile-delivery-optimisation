# Last-Mile Delivery Performance & Operational Optimisation

## 1. Business Problem

Last-mile delivery operations need to balance delivery speed, order demand and operational capacity.

This project analyses delivery and dark-store data to identify factors associated with delivery delays, evaluate operational performance across locations and uncover opportunities to improve delivery efficiency.

## 2. Dataset Overview

The analysis uses two datasets:

| Dataset | Records | Purpose |
|---|---:|---|
| Last-Mile Deliveries | 100,000 | Order-level delivery performance |
| Dark-Store Locations | 36 | Store capacity and operational details |

**Data coverage:** January – June 2026  
**Cities covered:** Mumbai, Bengaluru, Delhi NCR, Pune, Hyderabad and Chennai.

The datasets were connected using `dark_store_id` to compare delivery performance with dark-store operational attributes.

## 3. Data Preparation

Initial data inspection and validation were performed using Microsoft Excel and PostgreSQL.

- Checked missing values and duplicate identifiers.
- Validated delivery timestamps and numeric ranges.
- Verified delivery delay calculations against promised and actual delivery times.
- Imported both datasets into PostgreSQL.
- Validated record counts and store relationships.
- Confirmed no unmatched delivery records or city mismatches.

## 4. Overall Delivery Performance

| Metric | Result |
|---|---:|
| Total Orders | 100,000 |
| Average Delivery Time | 10.11 minutes |
| Average Delivery Delay | -3.64 minutes |
| Average Customer Rating | 4.77 / 5 |
| On-Time / Early Deliveries | 77.77% |
| Minor Delays | 15.49% |
| Severe Delays | 6.75% |

**Key observation:** Although most deliveries were completed on time or early, 22.23% experienced delays, including 6.75% classified as severe.

## 5. Key Business Insights

### 5.1 Distance and Traffic

Delivery distance and traffic congestion showed a strong relationship with severe delays.

- Short-distance deliveries recorded no severe delays across traffic categories.
- Long-distance deliveries under medium traffic had a 52.55% severe-delay rate.
- Long-distance deliveries under high traffic recorded an 82.90% severe-delay rate.

**Insight:** Longer routes under congested conditions represent a particularly high-risk delivery segment.

### 5.2 Peak-Hour Performance

| Time Period | Orders | Severe Delay Rate |
|---|---:|---:|
| Morning Peak (08:00–10:00) | 18,940 | 10.12% |
| Evening Peak (18:00–21:00) | 22,784 | 10.06% |
| Other Hours | 58,276 | 4.36% |

**Insight:** Peak periods had approximately 2.3 times the severe-delay rate of other hours, highlighting the need to review operational capacity during busy periods.

### 5.3 City and Dark-Store Performance

- Mumbai recorded the highest city-level severe-delay rate at 8.69%.
- Chennai recorded the lowest at 5.62%.
- All five Mumbai dark stores ranked among the six stores with the highest severe-delay rates.
- DS-110 (Lower Parel) recorded the highest store-level rate at 9.39%.
- DS-119 (Gachibowli) recorded the lowest at 5.06%.

**Insight:** Delivery performance varies across locations, making city and store-level monitoring important.

### 5.4 Weather and Surge Conditions

- Monsoon Heavy Rain recorded a 23.42% severe-delay rate.
- Fog/Smog recorded a 12.97% severe-delay rate.
- High-surge orders also recorded a 23.42% severe-delay rate.

**Data limitation:** All high-surge orders occurred during Monsoon Heavy Rain. Their individual effects cannot be separated using the available data.

## 6. Business Recommendations

Based on the observed patterns, potential operational improvements include:

| Opportunity | Suggested Action | KPI to Monitor |
|---|---|---|
| High-risk delivery routes | Review long-distance routes under heavy congestion | Severe Delay Rate |
| Peak-hour operations | Review rider availability and order allocation during peak periods | Peak-Hour Delay Rate |
| Store-level performance | Investigate operational differences across high-delay stores | Store-wise Severe Delay Rate |
| Adverse weather | Introduce additional monitoring during heavy rain and poor visibility | Weather-wise Delay Rate |

These are proposed actions based on the analysis, not implemented operational changes.

## 7. Tools & Limitations

**Tools Used**
- Microsoft Excel – Initial data inspection and validation.
- PostgreSQL / pgAdmin – Data import, joins and analytical queries.
- GitHub – Project documentation and version control.

**Limitations**
- The dataset covers a six-month period.
- Rider workload is estimated using total orders and listed active riders, not actual shift-level allocation.
- The analysis identifies associations, not proven causes of delivery delays.
- High surge and monsoon heavy rain overlap completely in the available data.

---

*Project status: Analysis completed; dashboard development and final presentation are the next stages.*
