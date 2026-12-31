# Uber Supply-Demand Gap Analysis

An analysis of cab requests between the City and the Airport to find when, where and why requests go unfulfilled, using Excel, SQL and Python.

## Problem
Riders often face cancellations or "No Cars Available". Each unfulfilled request is a lost trip and lost revenue.

## Dataset
6,745 requests from 11 to 15 July 2016.

Columns: Request id, Pickup point, Driver id, Status, Request timestamp, Drop timestamp.

## Tools
- **Excel:** data cleaning, pivot tables and charts
- **SQL (SQLite):** business queries
- **Python (Pandas, Matplotlib, Seaborn):** exploratory data analysis in Google Colab

## Key Findings
- Only 42% of requests ended in a completed trip.
- 39.3% had no cars available and 18.7% were cancelled.
- Airport, evening rush (17:00-21:59): 79% of requests failed, mostly due to no cars.
- City, morning rush (05:00-09:59): 72% of requests failed, mostly due to cancellations.
- These two windows account for about 67% of all lost requests.

## Recommendations
- Position more cabs at the Airport before the evening rush.
- Offer return-trip bonuses for City-to-Airport trips.
- Give night-shift incentives to drivers.
- Monitor hourly demand and failure rate daily.

## Files
| File | Description |
|---|---|
| `Uber Request Data.xlsx` | Cleaned data, pivot tables and charts |
| `uber_queries.sql` | SQL queries |
| `Uber_SQL_Queries_and_Outputs.docx` | Queries with output screenshots |
| `Uber_Supply_Demand_Gap_Analysis.ipynb` | Python analysis |
| `Uber_Supply_Demand_Gap_Insights.pdf` | Insights report |

## Limitation
The data covers only five weekdays, so weekend behaviour is unknown.

##Author
Srimithra S

## Author
Srimithra S.
