# Email Marketing Performance Dashboard

## Project Overview

An interactive email marketing analytics dashboard designed to evaluate campaign performance, monitor customer engagement trends, and compare email effectiveness across countries.

The project was originally developed as part of the Mate Academy Data Analytics programme and subsequently enhanced with improved visual design, dynamic rankings, interactive filtering, and business insights.

**Reporting period:** November 2020 – February 2021.

## Dashboard Preview

![Email Marketing Performance Dashboard](Email%20Metrics.png)

## Project Resources

- [Interactive Tableau Dashboard](https://public.tableau.com/app/profile/daniel.opiela/viz/EmailMetrics_17865249497550/EmailMetrics)
- [Dashboard PDF](Email%20Metrics.pdf)
- [SQL Query](email_metrics.sql)

## Business Objectives

- Monitor email marketing performance using key engagement metrics.
- Analyse changes in customer engagement over time.
- Compare campaign performance across geographical markets.
- Identify high-performing countries and potential areas for campaign optimisation.
- Evaluate the relationship between email volume and engagement effectiveness.

## Key Performance Indicators

| KPI | Result | Definition |
|---|---:|---|
| Emails Sent | 527,656 | Total reported email volume |
| Open Rate | 35.49% | Opened emails / Sent emails |
| Click-to-Open Rate (CTOR) | 10.86% | Clicked emails / Opened emails |
| Click Rate | 3.85% | Clicked emails / Sent emails |

## Dashboard Features

- Interactive country, date range, and year filters.
- Dynamic Top 10 country ranking based on email volume.
- Daily engagement trends.
- Dynamic reference lines reflecting selected KPI values.
- Geographical performance comparison.
- Independent ranking filter that preserves overall dashboard metrics.
- Business insights based on the full reporting period.

## Data Preparation & SQL

The analytical dataset was prepared using Google BigQuery and SQL.

The SQL query combines email activity and account data into a consolidated dataset aggregated by date and country.

### SQL techniques

- Common Table Expressions (CTEs)
- LEFT JOIN and INNER JOIN
- UNION ALL
- COUNT(DISTINCT)
- GROUP BY
- DATE_ADD
- Aggregate functions

### Data Workflow

```
Mate Academy Dataset
        |
        v
Google BigQuery / SQL
        |
        v
Data Aggregation
        |
        v
Tableau Calculated Fields
        |
        v
Interactive Dashboard
        |
        v
Business Insights
```

## Key Business Insights

- Email engagement generally declined over the analysed period.
- The United States accounted for approximately 44.25% of total email volume, with 233,503 reported emails sent.
- China achieved the highest Open Rate (41.22%) among the ten countries with the largest email volume.
- The United Kingdom recorded the highest CTOR (13.83%) and Click Rate (4.65%) among the top ten countries.
- Higher email volume did not necessarily translate into higher engagement rates.

## Business Recommendations

- Investigate the factors contributing to declining engagement.
- Evaluate campaign content and audience segmentation strategies.
- Analyse high-performing markets to identify potentially transferable practices.
- Monitor engagement rates alongside email volume rather than evaluating campaign success through volume alone.

## Data Quality & Validation

Dashboard functionality was tested to verify:

- Consistency between KPI cards and dynamic reference lines.
- Correct behaviour of country and time-based filters.
- Dynamic recalculation of the Top 10 country ranking.
- Independence of the ranking filter from overall KPI calculations.

## Data Limitations

This project uses an educational dataset provided by Mate Academy.

The original database is no longer accessible. Consequently, the recovered course SQL query could be reviewed structurally but could not be re-executed or independently validated against the original source tables.

Potential duplicate attribution across sessions and the relationship between email opening and clicking events remain unverified.

The dashboard insights should therefore be interpreted within the limitations of the available educational dataset.

## Tools & Technologies

- SQL
- Google BigQuery
- Tableau Public
- GitHub

## Skills Demonstrated

- Data preparation and aggregation
- SQL querying
- Marketing analytics
- KPI development
- Tableau calculated fields
- Table calculations and dynamic ranking
- Interactive dashboard development
- Functional validation
- Business-oriented data interpretation

## Author

**Daniel Opiela**

Data Analytics & Data Engineering

[GitHub Profile](https://github.com/daniel-opiela)
