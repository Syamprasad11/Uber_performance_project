# Uber Ride Booking and Performance Analysis

## Project Overview

This project focuses on analyzing Uber ride booking data to understand booking trends, ride completion rates, cancellation patterns, customer behavior, vehicle performance, and revenue insights. Using Python, SQL (MySQL), and Power BI, this project transforms raw ride booking data into meaningful insights to support better operational and business decision-making.

## Business Problem

Ride-hailing platforms need to understand booking performance, customer demand, cancellation behavior, driver efficiency, and revenue patterns to improve service quality and operational performance.

This project analyzes Uber ride booking data to identify booking trends, investigate cancellation patterns, evaluate vehicle performance, understand customer behavior, and analyze revenue-related metrics.

## Project Objectives

- Analyze overall ride booking performance.
- Identify booking trends and ride completion patterns.
- Evaluate customer and driver cancellation behavior.
- Analyze ride performance across different vehicle types.
- Understand customer behavior and ride-related patterns.
- Analyze revenue and booking value.
- Identify factors affecting ride cancellations.
- Develop interactive Power BI dashboards for business insights.

## Technologies Used

- **Python:** Data cleaning, preprocessing, feature engineering, and exploratory data analysis.
- **SQL (MySQL):** Data querying, aggregation, and booking performance analysis.
- **Power BI:** Interactive dashboards, KPI tracking, and data visualization.
- **Python Libraries:** Pandas, NumPy, Matplotlib, Seaborn, SQLAlchemy.

## Dataset Description

The project uses an Uber ride booking dataset containing approximately 150,000 ride booking records with booking, customer, driver, and trip-related information.

Key attributes include:

- Booking ID
- Booking Status
- Customer ID
- Vehicle Type
- Pickup Location
- Drop Location
- Booking Value
- Ride Distance
- Payment Method
- Driver Rating
- Customer Rating
- Average VTAT
- Average CTAT

## Project Workflow

### 1. Data Cleaning and Preparation (Python)

- Inspected the dataset for missing values and duplicate records.
- Checked data types and inconsistencies.
- Handled missing values based on booking status and data availability.
- Removed columns with more than 50% missing values where appropriate.
- Created additional features for customer cancellations, driver cancellations, and incomplete rides.
- Converted date and time columns into appropriate formats.
- Prepared the dataset for further analysis.

### 2. Exploratory Data Analysis (Python)

- Analyzed overall booking distribution and ride status.
- Examined successful rides and cancellation patterns.
- Evaluated customer and driver cancellation trends.
- Analyzed booking performance across different vehicle types.
- Investigated ride distance and booking value patterns.
- Explored customer and driver ratings.
- Created visualizations to identify important trends and patterns.

### 3. SQL Analysis (MySQL)

- Connected Python with MySQL using SQLAlchemy.
- Imported and queried the cleaned dataset.
- Performed aggregations and data filtering.
- Analyzed booking status and ride completion rates.
- Evaluated customer and driver cancellation rates.
- Compared booking performance across vehicle types.
- Investigated ride distance and booking value patterns.

### 4. Power BI Dashboard

Developed an interactive Power BI dashboard consisting of a landing page and five analytical pages.

**Dashboard Pages:**

1. **Front Page**
   - Created a landing page with a dashboard navigation button.
   - Enabled users to navigate to the main dashboard through an interactive button.

2. **Overview Analysis**
   - Presented overall booking performance.
   - Displayed important KPIs and booking statistics.
   - Provided a summary of ride booking trends and performance.

3. **Vehicle Type Analysis**
   - Analyzed booking performance across different vehicle types.
   - Compared vehicle-wise bookings and cancellation patterns.
   - Evaluated vehicle category performance.

4. **Customer and Ride Analysis**
   - Analyzed customer-related booking behavior.
   - Explored ride distance and customer ratings.
   - Examined ride-related trends and patterns.

5. **Booking and Cancellation Analysis**
   - Analyzed booking distribution and booking status.
   - Evaluated customer and driver cancellation patterns.
   - Implemented Power BI Bookmarks and Selection Pane to create two interactive analytical views.
   - Enabled users to switch between Booking Analysis and Cancellation Analysis using buttons.

6. **Revenue Analysis**
   - Analyzed booking value and revenue-related metrics.
   - Explored revenue patterns across different categories.
   - Evaluated financial performance using interactive visualizations.

## Power BI Dashboard Screenshots

### 1. Front Page

![Front Page](./Dashboards/Screenshot%202026-11-27%20123350.png)

### 2. Overview Analysis

![Overview Analysis](./Dashboards/Screenshot%202026-11-27%20123135.png)

### 3. Vehicle Type Analysis

![Vehicle Type Analysis](./Dashboards/Screenshot%202026-11-27%20123155.png)

### 4. Customer and Ride Analysis

![Customer and Ride Analysis](./Dashboards/Screenshot%202026-11-27%20123211.png)

### 5. Booking and Cancellation Analysis

This page contains two interactive analytical views using Power BI Bookmarks and the Selection Pane. Users can switch between Booking Analysis and Cancellation Analysis by clicking the respective buttons.

**Booking Analysis**

![Booking Analysis](./Dashboards/Screenshot%202026-11-27%20123253.png)

**Cancellation Analysis**

![Cancellation Analysis](./Dashboards/Screenshot%202026-11-27%20123226.png)

### 6. Revenue Analysis

![Revenue Analysis](./Dashboards/Screenshot%202026-11-27%20123308.png)

## Key Business Findings

- Analyzed approximately **150,000 ride booking records**.
- Approximately **62% of bookings were successfully completed**.
- Identified that approximately **18% of bookings were cancelled by drivers**.
- Approximately **7% of bookings were cancelled by customers**.
- Evaluated cancellation patterns across different vehicle types.
- Analyzed ride completion and cancellation trends to understand operational performance.
- Investigated customer and driver ratings to understand service quality.

## Business Recommendations

Based on the ride booking and performance analysis, the following recommendations can help improve operational efficiency, customer satisfaction, and revenue performance.

- **Reduce Driver Cancellations:** Identify common patterns behind driver cancellations and improve driver availability and ride allocation strategies to minimize cancelled bookings.

- **Improve Customer Experience:** Analyze customer cancellation behavior and address potential issues related to waiting time, driver availability, and booking experience.

- **Optimize Vehicle Allocation:** Monitor booking demand and cancellation rates across different vehicle types to ensure better vehicle availability and resource utilization.

- **Improve Driver Performance:** Regularly monitor driver ratings, ride completion rates, and cancellation patterns to identify areas where driver performance can be improved.

- **Enhance Operational Efficiency:** Analyze average Vehicle Time of Arrival (VTAT) and Customer Time of Arrival (CTAT) to identify delays and improve pickup efficiency.

- **Optimize Revenue Performance:** Monitor booking value, ride distance, and revenue patterns to identify opportunities for improving financial performance.

- **Strengthen Booking Management:** Use booking trends and historical data to understand customer demand, improve ride allocation, and reduce incomplete bookings.

These recommendations can help ride-hailing platforms reduce cancellations, improve service quality, optimize resource utilization, and achieve better overall business performance.  

## Key Skills Demonstrated

Data Cleaning | Exploratory Data Analysis | Python Programming | SQL Querying | MySQL Database | Data Visualization | Feature Engineering | Power BI | Interactive Dashboards | Bookmarks | Selection Pane | Business Intelligence | Performance Analysis | Revenue Analysis

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from data cleaning and exploratory analysis to SQL-based investigation and interactive dashboard development.

The analysis provides insights into ride booking performance, cancellation behavior, vehicle-wise performance, customer experience, and revenue patterns, helping identify opportunities to improve operational efficiency and service quality.

---

**Author:** Syamprasad S

**Project Domain:** Transportation and Mobility Analytics

**Project Type:** End-to-End Data Analytics
