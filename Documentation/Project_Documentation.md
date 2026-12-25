# IPL Data Analysis – Project Documentation

## 1. Introduction

The IPL Data Analysis project explores Indian Premier League match and ball-by-ball delivery data to identify trends, team performance, player achievements, and match statistics.

The project uses Microsoft Excel, MySQL, and Power BI.

## 2. Project Objectives

- Analyze IPL match and player performance.
- Identify top-performing teams and players.
- Understand toss decisions and match outcomes.
- Compare batting first and chasing performance.
- Build interactive dashboards to communicate insights.

## 3. Dataset Information

The project uses two datasets:

| Dataset | Description |
|---|---|
| matches.csv | Match-level information |
| deliveries.csv | Ball-by-ball delivery information |

Dataset summary:
- 1,095 matches
- 260,920 delivery records
- 19 unique teams
- 58 venues
- 17 seasons

## 4. Tools Used

- Microsoft Excel
- MySQL Workbench
- Power BI Desktop
- Power Query
- DAX

## 5. Project Workflow

### Stage 1 – Excel Analysis

- Checked data quality and missing values.
- Checked duplicate match IDs.
- Created PivotTables and PivotCharts.
- Analyzed season-wise matches, team wins, toss decisions, venues, and player awards.
- Developed an Excel dashboard.

### Stage 2 – MySQL Analysis

- Imported matches and deliveries datasets into MySQL.
- Created analysis queries.
- Completed 41 SQL queries.
- Used aggregate functions, joins, subqueries, CTEs, CASE statements, and other SQL concepts.
- Performed data integrity checks.

### Stage 3 – Power BI

- Connected Power BI to MySQL.
- Transformed data using Power Query.
- Created a relationship between matches and deliveries.
- Developed DAX measures and calculated columns.
- Built a two-page interactive dashboard.
- Added season and winning team filters.

## 6. Data Validation

The following checks were completed:

| Validation | Result |
|---|---:|
| Total matches | 1,095 |
| Delivery records | 260,920 |
| Unmatched delivery records | 0 |
| Unique teams | 19 |
| Unique venues | 58 |

## 7. Key Findings

- Fielding was selected in 704 tosses.
- Chasing teams won 590 matches.
- Teams batting first won 500 matches.
- Average runs per match: 317.59.
- Mumbai Indians recorded 144 wins in the team-win analysis.

## 8. Final Outcome

Successfully developed an end-to-end IPL analytics project using Excel, MySQL, and Power BI.

The project demonstrates practical skills in data analysis, SQL querying, data validation, data modeling, DAX, and dashboard development.

## 9. Author
Rajesh Aavula

Aspiring Data Analyst

Skills: Excel | MySQL | Power BI | Python
