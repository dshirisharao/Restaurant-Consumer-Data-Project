# 🍔 Restaurant Consumer Behavior Analysis SQL Project

This repository contains a comprehensive SQL project designed to analyze a dataset focused on consumer ratings and restaurant characteristics. The project utilizes various SQL concepts, ranging from basic filtering and joins to advanced techniques like Common Table Expressions (CTEs), Window Functions, and Stored Procedures, to extract meaningful insights from the data.

## 💾 Database Schema

The analysis is built upon a relational database schema designed for tracking consumers, restaurants, and their interactions.

The key tables and their relationships are as follows:

* **`consumers`**: Stores consumer personal and preference details (ID, Age, City, Occupation, Marital\_Status, etc.).
* **`restaurants`**: Stores static restaurant details (ID, Name, City, Alcohol\_Service, Price, Parking, etc.).
* **`ratings`**: A core transaction table, linking **`consumers`** to **`restaurants`** and storing the **Overall\_Rating**, **Food\_Rating**, and **Service\_Rating**.
* **`restaurant_cuisines`**: A mapping table defining which cuisines (e.g., 'Mexican', 'Italian') each restaurant serves.
* **`consumer_preferences`**: A mapping table defining the preferred cuisines for each consumer.

The structure is visualized in the Entity-Relationship Diagram (ERD) provided.

## 📂 Project Files

* `sql project.sql`: Contains all the SQL setup (CREATE DATABASE) and analytical queries.
* `image_a5015b.jpg`: The Entity-Relationship Diagram (ERD) illustrating the database schema.

## ✨ SQL Query Highlights

The `sql project.sql` file is organized by complexity and purpose, demonstrating proficiency in various areas of SQL.

### 1. Basic Data Retrieval and Filtering

* Filtering consumers by simple attributes (e.g., city, occupation, smoker status).
* Filtering restaurants by service and price (e.g., 'Wine & Beer' with 'Medium' price).
* Retrieving distinct lists (e.g., names and cities of all restaurants with an `Overall_Rating` of 2).

### 2. Aggregation, Grouping, and Conditional Filtering (WHERE/HAVING)

* **Average Rating per Restaurant**: Calculation of average `Overall_Rating` for restaurants in a specific city (`'Cuernavaca'`) and applying a filter to the aggregate result (`HAVING AVG(Overall_Rating) > 1.0`).
* **Consumer Engagement**: Counting the number of rated restaurants per consumer and filtering for high-engagement users (e.g., students who rated more than 2 restaurants).

### 3. Subqueries and Set Operations

* Identifying consumers who rated restaurants in specific cities (`'San Luis Potosi'`).
* Listing restaurants that have received a `Food_Rating` lower than the calculated **average Food\_Rating across all restaurants**.
* Finding consumers who have rated restaurants but have **NOT** rated any serving 'Italian' cuisine (using the `NOT IN` clause).

### 4. Advanced Features (CTEs, Window Functions, Views, Procedures)

| Feature | Query Description |
| :--- | :--- |
| **CTE (Common Table Expression)** | Used to find consumers in 'San Luis Potosi' and then join the result with ratings to identify Mexican restaurants they rated highly. |
| **Window Functions** | Used for two main purposes:<br>- **`RANK()`**: Ranking individual ratings within a restaurant (e.g., in 'Cuernavaca').<br>- **`AVG() OVER (PARTITION BY...)`**: Calculating the average `Overall_Rating` for a consumer across all their ratings, displayed next to each individual rating. |
| **Views** | Creation of permanent virtual tables for simplified querying:<br>- `HighlyRatedMexicanRestaurants`<br>- `ConsumerAverageRatings` |
| **Stored Procedures** | Encapsulated logic for complex business requests:<br>- `GetRestaurantRatingsAboveThreshold`: Retrieves specific ratings meeting a minimum `Overall_Rating`.<br>- `GetConsumerSegmentAndRestaurantPerformance`: A complex procedure that determines a consumer's **Spending Segment** based on their budget and compares their individual ratings against the **restaurant's average performance** with a **Performance\_Flag**. |

## 🚀 Getting Started

1.  **Clone the repository:**
    ```bash
    git clone [your-repo-link]
    ```
2.  **Set up the Database:**
    * Connect to your MySQL or equivalent database management system.
    * Execute the setup commands at the top of the `sql project.sql` file:
        ```sql
        CREATE database restaurant;
        use restaurant;
        -- Assuming table creation and data insertion scripts would follow here.
        ```
3.  **Run the Queries:**
    * Execute the queries in `sql project.sql` sequentially to observe the analysis and see the results of the advanced features (CTEs, Window Functions, Views, and Stored Procedures).
