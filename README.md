# ✈️ Airline Flight Delay and Operational Performance Analysis

### A SQL-Based Data Analytics Case Study

![SQL](https://img.shields.io/badge/SQL-Database%20Analysis-blue)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![Domain](https://img.shields.io/badge/Domain-Airline%20Analytics-green)

## 1. Project Overview

This project focuses on analyzing flight delays, airline operations, passenger occupancy, airport connectivity and estimated ticket revenue in the aviation industry using MySQL.

A relational database consisting of three interconnected tables is developed using manually generated synthetic data to simulate domestic and international airline operations.

The analysis explores flight schedules, departure and arrival delays, passenger demand, seating capacity, airline distribution and revenue patterns across different flight routes.

The project demonstrates the practical application of SQL in evaluating operational performance and supporting data-driven business decision-making.

## Project Highlights

- 90 synthetic records across 3 relational tables
- 15 airlines and 25 airports
- 50 flight records analyzed
- 92% flight completion rate
- 10 SQL business questions solved
- Flight delay, occupancy and revenue analysis

## 2. Business Objectives

- Analyze flight departure and arrival delay patterns.
- Evaluate operational performance across different airlines.
- Analyze passenger occupancy and aircraft capacity utilization.
- Identify flights and routes generating higher estimated ticket revenue.
- Analyze the geographical distribution of airlines and airports.
- Evaluate airport connectivity and airline competition.
- Provide meaningful insights to support operational efficiency and revenue optimization.

## 3. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| SQL | Data querying and business analysis |
| MySQL | Relational database management |
| MySQL Workbench | Query execution and result visualization |
| Synthetic Dataset | Simulation of airline operations |
| GitHub | Project documentation and version control |

## 4. Dataset Description

This project uses manually generated airline, airport and flight datasets designed to simulate airline operations.

### Airlines Dataset

| Parameter | Description |
|---|---|
| Table Name | airlines |
| Data Source | Manually generated data |
| Total Records | 15 |
| Total Attributes | 7 |
| Primary Key | airline_id |

The airlines dataset contains airline names, airline codes, countries, airline types, founding years and operating regions.

### Airports Dataset

| Parameter | Description |
|---|---|
| Table Name | airports |
| Data Source | Manually generated data |
| Total Records | 25 |
| Total Attributes | 7 |
| Primary Key | airport_id |

The airports dataset contains airport names, airport codes, cities, states, countries and airport types.

### Flights Dataset

| Parameter | Description |
|---|---|
| Table Name | flights |
| Data Source | Manually generated simulated data |
| Total Records | 50 |
| Total Attributes | 16 |
| Primary Key | flight_id |
| Foreign Keys | airline_id, origin_airport, destination_airport |
| Analysis Period | January–February 2026 |

The flights dataset contains flight schedules, departure and arrival delays, passenger counts, seating capacity, ticket prices, flight status and delay reasons.

**Note:** The dataset is created for educational and analytical purposes. The simulated flight records do not represent actual airline operational or financial performance.

## 5. Database Schema

**Database Name:** `airline_analytics`

The relational database consists of three interconnected tables:

| Table Name | Description | Records |
|---|---|---:|
| airlines | Stores airline information, airline types and operating regions | 15 |
| airports | Stores airport details, geographical locations and airport types | 25 |
| flights | Stores flight schedules, delays, passenger occupancy, ticket prices and flight status | 50 |
| **Total** | | **90** |

### Table Relationships

- The `airline_id` column acts as the primary key in the `airlines` table.
- The `airport_id` column acts as the primary key in the `airports` table.
- The `flight_id` column acts as the primary key in the `flights` table.
- The `airline_id` foreign key connects flights with their respective airlines.
- The `origin_airport` and `destination_airport` foreign keys connect flights with their departure and arrival airports.
- All three relationships are one-to-many relationships.

### Database Schema Diagram

![Database Schema](./Screenshots/database_schema.png)

## 6. Data Preparation and Validation

The airline, airport and flight datasets were prepared and validated before performing SQL-based business analysis.

The following data preparation steps were performed:

- Created the relational database.
- Defined table structures using appropriate data types.
- Applied primary key, foreign key and unique constraints.
- Inserted manually generated airline, airport and flight records.
- Validated passenger counts against aircraft seating capacity.
- Checked flight routes and table relationships.
- Verified completed and cancelled flight records.

### Data Validation Summary

| Validation Parameter | Result |
|---|---:|
| Total Airline Records | 15 |
| Total Airport Records | 25 |
| Total Flight Records | 50 |
| Completed Flight Records | 46 |
| Cancelled Flight Records | 4 |
| Invalid Passenger Counts | 0 |
| Invalid Flight Routes | 0 |
| Final Total Records | 90 |

## 7. SQL Concepts Implemented

- Data Definition Language (DDL)
- Data Manipulation Language (DML)
- CREATE and INSERT Statements
- Primary Key and Foreign Key
- UNIQUE and NOT NULL Constraints
- AUTO_INCREMENT
- Aggregate Functions – COUNT(), SUM() and AVG()
- WHERE and HAVING Clauses
- GROUP BY and ORDER BY
- INNER JOIN and Multiple Table Joins
- Subqueries
- Date Functions – MONTHNAME()
- Mathematical Functions – ROUND()
- DISTINCT and LIMIT
- Arithmetic Operations
- Data Validation

## 8. SQL Business Questions

| No. | Business Question | SQL Concepts |
|---:|---|---|
| 1 | Find the top 5 completed flights with the highest estimated ticket revenue. | WHERE, ORDER BY, LIMIT |
| 2 | Find monthly average departure and arrival delays for completed flights. | MONTHNAME, AVG, GROUP BY |
| 3 | Display completed flights having passenger occupancy above 90%. | ROUND, WHERE, Arithmetic Operations |
| 4 | Find countries having more than one airline and display their total number of airlines. | COUNT, GROUP BY, HAVING |
| 5 | Find airlines established before the average founding year of all airlines. | AVG, Subquery |
| 6 | Find Indian states having more than one airport. | COUNT, WHERE, HAVING |
| 7 | Display the number of international airports in each country in descending order. | COUNT, GROUP BY, ORDER BY |
| 8 | Find airlines whose average departure delay is greater than the overall average departure delay. | JOIN, AVG, HAVING, Subquery |
| 9 | Find airports where more than one airline operates departing flights. | JOIN, COUNT(DISTINCT), HAVING |
| 10 | Calculate total estimated ticket revenue generated by each airline on different flight routes. | Multiple JOINs, SUM, GROUP BY |

The complete SQL queries, output screenshots, explanations and key findings are available in the project documentation.

## 9. Key Findings

### Flight Operational Performance

| Key Performance Indicator | Result |
|---|---:|
| Total Flights | 50 |
| Completed Flights | 46 |
| Cancelled Flights | 4 |
| Flight Completion Rate | 92% |
| Flight Cancellation Rate | 8% |

### Monthly Flight Delay Analysis

| Month | Average Departure Delay | Average Arrival Delay |
|---|---:|---:|
| January | 16.67 minutes | 14.38 minutes |
| February | 19.55 minutes | 16.36 minutes |

February recorded higher average departure and arrival delays compared to January in the simulated dataset.

### Passenger Occupancy Analysis

- Multiple completed flights recorded passenger occupancy above 90%.
- High passenger occupancy indicates efficient utilization of aircraft seating capacity.
- Passenger occupancy analysis can support flight scheduling and capacity planning.

### Airline Operational Performance

| Airline | Average Departure Delay |
|---|---:|
| SpiceJet | 52.50 minutes |
| British Airways | 48.33 minutes |

SpiceJet and British Airways recorded the highest average departure delays in the simulated dataset.

### Estimated Ticket Revenue Analysis

| Flight Number | Estimated Ticket Revenue |
|---|---:|
| AI202 | 20,475,000 |
| BA203 | 13,965,000 |
| AF403 | 13,630,000 |
| BA201 | 13,200,000 |
| BA202 | 13,160,000 |

- Flight AI202 recorded the highest estimated ticket revenue.
- Air India generated the highest estimated route revenue of 20,475,000 on the Mumbai–New York route.
- Estimated ticket revenue was calculated by multiplying passenger counts by ticket prices.
- The revenue figures are estimates based on the synthetic dataset and do not represent actual airline earnings.

### Airline Distribution by Country

| Country | Total Airlines |
|---|---:|
| India | 6 |
| UAE | 2 |

### Airport Distribution by Indian State

| Indian State | Total Airports |
|---|---:|
| Maharashtra | 4 |
| Madhya Pradesh | 2 |

### International Airport Distribution

| Country | International Airports |
|---|---:|
| India | 11 |
| UAE | 2 |

- India recorded the highest number of airlines and international airports in the dataset.
- Maharashtra recorded the highest number of airports among the included Indian states.
- Mumbai and Delhi were identified as airports with multiple airlines operating departing flights.

**Note:** All findings are based on the manually generated dataset and should not be interpreted as actual airline performance statistics.

## 10. Business Recommendations

- **Reduce Flight Delays:** Improve flight scheduling, aircraft maintenance and operational planning.
- **Optimize Passenger Occupancy:** Adjust flight frequency and seating capacity based on passenger demand.
- **Improve Revenue Generation:** Prioritize high-revenue flight routes and evaluate effective ticket pricing strategies.
- **Improve Airport Connectivity:** Strengthen airport infrastructure and resource management where multiple airlines operate.
- **Monitor Monthly Performance:** Regularly monitor monthly departure and arrival delays.
- **Strengthen Operational Planning:** Implement preventive maintenance and contingency plans to minimize flight delays and cancellations.
- **Improve Data Collection:** Collect actual airline operational data to validate the simulated findings.

## 11. Repository Structure

| Folder / File | Description |
|---|---|
| [SQL](./SQL/) | Database setup, DDL, DML and business analysis scripts |
| [Documentation](./Documentation/) | Complete airline case study report in PDF format |
| [Screenshots](./Screenshots/) | Database schema and SQL query output screenshots |
| README.md | Project overview and documentation |

The complete synthetic dataset is included in the database setup SQL script. No external CSV dataset is required.

## 12. How to Run the Project

1. Download or clone this repository.
2. Install MySQL Server and MySQL Workbench.
3. Open the database setup SQL script from the SQL folder.
4. Create and select the `airline_analytics` database if it is not already created by the script.
5. Execute the database setup statements to create the airlines, airports and flights tables.
6. Execute the INSERT statements to populate all three tables with the simulated dataset.
7. Execute the business analysis SQL script.
8. Refer to the Documentation and Screenshots folders for expected outputs and detailed explanations.

## 13. Project Documentation

The complete case study report includes:

- Introduction and business problem
- Business objectives and requirements
- Dataset description
- Database schema and table structure
- DDL and DML implementation
- Data insertion and validation summary
- 10 practical SQL questions and solutions
- Query output screenshots
- Business recommendations
- Conclusion

[View Complete Project Documentation](./Documentation/)

[View Database Schema](./Screenshots/database_schema.png)

[View SQL Scripts](./SQL/)

[View Query Output Screenshots](./Screenshots/)

## 14. Conclusion

This project demonstrates the practical application of SQL in analyzing airline operations, flight delays, passenger occupancy, airport connectivity and estimated ticket revenue.

The analysis identifies high-revenue flight routes, airlines with higher departure delays, passenger occupancy patterns and geographical distribution of airlines and airports.

The project strengthens practical skills in relational database design, SQL querying, data validation and business-oriented data analysis.

Overall, this case study highlights the importance of SQL and data analytics in supporting operational planning, resource utilization and data-driven decision-making within the aviation industry.

## 15. Author

**Rohit Wankar**

- [GitHub Profile](https://github.com/RohitWankar01)
- [LinkedIn Profile](https://www.linkedin.com/in/rohit-wankar-71989a252)

---

If you find this project useful, consider giving the repository a star.
