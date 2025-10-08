CREATE database restaurant;
use restaurant;
-- List all details of consumers who live in the city of 'Cuernavaca'.
select * from consumers where city = 'Cuernavaca';
-- Find the Consumer_ID, Age, and Occupation of all consumers who are 'Students' AND are 'Smokers'.
select ï»¿Consumer_ID,age,occupation from consumers where occupation="student" and smoker ="yes";
-- List the Name, City, Alcohol_Service, and Price of all restaurants that serve 'Wine & Beer' and have a 'Medium' price level.
select Name, City, Alcohol_Service,price from restaurants where alcohol_service= 'Wine & Beer' and price='Medium';
-- Find the names and cities of all restaurants that are part of a 'Franchise'.
select name,city from restaurants where Franchise="yes";

-- Show the Consumer_ID, Restaurant_ID, and Overall_Rating for all ratings where the Overall_Rating was 'Highly Satisfactory'(which corresponds to a value of 2, according to the data dictionary).
select  ï»¿Consumer_ID, Restaurant_ID, Overall_Rating from ratings where  Overall_Rating = 2 ;
-- List the names and cities of all restaurants that have an Overall_Rating of 2 (Highly Satisfactory) from at least one consumer.
SELECT DISTINCT Name AS Restaurant_Name,City
FROM restaurants JOIN
ratings rt ON Restaurant_ID = rt.Restaurant_ID
WHERE rt.Overall_Rating = 2;



-- Find the Consumer_ID and Age of consumers who have rated restaurants located in 'San Luis Potosi'.
SELECT DISTINCT c.ï»¿Consumer_ID, c.Age
FROM consumers c
JOIN ratings r ON c.ï»¿Consumer_ID = r.ï»¿Consumer_ID
JOIN Restaurants res ON r.Restaurant_ID = res.ï»¿Restaurant_ID
WHERE res.City = 'San Luis Potosi';
-- List the names of restaurants that serve 'Mexican' cuisine and have been rated by consumer 'U1001'.
SELECT DISTINCT r.Name
FROM restaurants r
JOIN restaurant_cuisines rc ON r.ï»¿Restaurant_ID = rc.ï»¿Restaurant_ID
JOIN ratings rt ON r.ï»¿Restaurant_ID = rt.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
  AND rt.ï»¿Consumer_ID = 'U1001';
  -- Find all details of consumers who prefer 'American' cuisine AND have a 'Medium' budget.
  SELECT DISTINCT c.*
FROM Consumers c
JOIN Consumer_Preferences p
    ON c.ï»¿Consumer_ID = p.ï»¿Consumer_ID
WHERE p.Preferred_Cuisine = 'American'
  AND c.Budget = 'Medium';
  
  -- List restaurants (Name, City) that have received a Food_Rating lower than the average Food_Rating across all rated restaurants.
  SELECT DISTINCT r.Name, r.City
FROM Restaurants r
JOIN Ratings rt
    ON r.ï»¿Restaurant_ID = rt.Restaurant_ID
WHERE rt.Food_Rating < (
    SELECT AVG(Food_Rating)
    FROM Ratings
);
-- Find consumers (Consumer_ID, Age, Occupation) who have rated at least one restaurant but have NOT rated any restaurant that serves 'Italian' cuisine.
SELECT DISTINCT c.ï»¿Consumer_ID, c.Age, c.Occupation
FROM Consumers c
JOIN Ratings rt
    ON c.ï»¿Consumer_ID = rt.ï»¿Consumer_ID
WHERE c.ï»¿Consumer_ID NOT IN (
    SELECT DISTINCT r2.ï»¿Consumer_ID
    FROM Ratings r2
    JOIN Restaurant_Cuisines rc
        ON r2.Restaurant_ID = rc.ï»¿Restaurant_ID
            WHERE rc.Cuisine = 'Italian'
);

-- List restaurants (Name) that have received ratings from consumers older than 30.
SELECT DISTINCT r.Name
FROM Restaurants r
JOIN Ratings rt
    ON r.ï»¿Restaurant_ID = rt.Restaurant_ID
JOIN Consumers c
    ON rt.ï»¿Consumer_ID = c.ï»¿Consumer_ID
WHERE c.Age > 30;

-## Find the Consumer_ID and Occupation of consumers whose preferred 
-- cuisine is 'Mexican' and who have given an Overall_Rating of 0 to 
-- at least one restaurant (any restaurant).
SELECT DISTINCT c.ï»¿Consumer_ID, c.Occupation
FROM Consumers c
JOIN Consumer_Preferences p
    ON c.ï»¿Consumer_ID = p.ï»¿Consumer_ID
JOIN Ratings rt
    ON c.ï»¿Consumer_ID = rt.ï»¿Consumer_ID
WHERE p.Preferred_Cuisine = 'Mexican'
  AND rt.Overall_Rating = 0;

-- List the names and cities of restaurants that serve 'Pizzeria' cuisine and are located in a city where at least one 'Student' consumer lives.
SELECT DISTINCT r.Name, r.City
FROM restaurants r
JOIN restaurant_cuisines rc ON r.ï»¿Restaurant_ID = rc.ï»¿Restaurant_ID
WHERE rc.Cuisine = 'Pizzeria'
  AND r.City IN (
    SELECT DISTINCT c.City
    FROM consumers c
    WHERE c.Occupation = 'Student'
  );




-- Find consumers (Consumer_ID, Age) who are 'Social Drinkers' and have rated a restaurant that has 'No' parking.
SELECT DISTINCT c.ï»¿Consumer_ID, c.Age
FROM consumers c
JOIN ratings r ON c.ï»¿Consumer_ID = r.ï»¿Consumer_ID
JOIN restaurants res ON r.Restaurant_ID = res.ï»¿Restaurant_ID
WHERE c.Drink_Level = 'Social Drinker'
  AND res.Parking = 'No';

-- Questions Emphasizing WHERE Clause and Order of Execution

-- List Consumer_IDs and the count of restaurants they've rated, but only for consumers who are 'Students'. Show only students who have rated more than 2 restaurants.
SELECT c.ï»¿Consumer_ID, COUNT(r.Restaurant_ID) AS Num_Ratings
FROM consumers c
JOIN ratings r ON c.ï»¿Consumer_ID = r.ï»¿Consumer_ID
WHERE c.Occupation = 'Student'
GROUP BY c.ï»¿Consumer_ID
HAVING COUNT(r.Restaurant_ID) > 2
LIMIT 0, 1000;

-- We want to categorize consumers by an 'Engagement_Score' which is their Age divided by 10 (integer division). List the Consumer_ID, Age, and this calculated Engagement_Score, but only for consumers whose Engagement_Score would be exactly 2 and who use 'Public' transportation.

SELECT 
  ï»¿Consumer_ID AS Consumer_ID,
  Age,
  FLOOR(Age / 10) AS Engagement_Score
FROM consumers
WHERE FLOOR(Age / 10) = 2
  AND Transportation_Method = 'Public';

    
    /*For each restaurant, calculate its average Overall_Rating
    . Then, list the restaurant Name, City, and its calculated average 
    Overall_Rating, but only for restaurants located in 'Cuernavaca' AND 
    whose calculated average Overall_Rating is greater than 1.0.
    */
    SELECT
    r.Name,
    r.City,
    AVG(rt.Overall_Rating) AS Average_Overall_Rating
FROM
    restaurants r
JOIN
    ratings rt ON r.ï»¿Restaurant_ID = rt.Restaurant_ID
WHERE
    r.City = 'Cuernavaca'
GROUP BY
    r.Name,
    r.City
HAVING
    AVG(rt.Overall_Rating) > 1.0;



    
   /* 
    Find consumers (Consumer_ID, Age) who are 'Married' and whose 
    Food_Rating for any restaurant is equal to their Service_Rating for 
    that same restaurant, but only consider 
    ratings where the Overall_Rating was 2.
    */
    SELECT DISTINCT
    c.ï»¿Consumer_ID,
    c.Age
FROM
    consumers c
JOIN
    ratings rt ON c.ï»¿Consumer_ID = rt.ï»¿Consumer_ID
WHERE
    c.Marital_Status = 'Married'
    AND rt.Overall_Rating = 2
    AND rt.Food_Rating = rt.Service_Rating;
    
    /*List Consumer_ID, Age, and the Name of any restaurant they 
    rated, but only for consumers who are 'Employed' and have given
    a Food_Rating of 0 to at least one restaurant 
    located in 'Ciudad Victoria'.
    */
    SELECT DISTINCT
    c.ï»¿Consumer_ID,
    c.Age,
    r.Name AS Restaurant_Name
FROM
    consumers c
JOIN
    ratings rt ON c.ï»¿Consumer_ID = rt.ï»¿Consumer_ID
JOIN
    restaurants r ON rt.Restaurant_ID = r.ï»¿Restaurant_ID
WHERE
    c.Occupation = 'Employed'
    AND rt.Food_Rating = 0
    AND r.City = 'Ciudad Victoria';

-- Advanced SQL Concepts: Derived Tables, CTEs, Window Functions, Views, Stored Procedures
  
  ## Using a CTE, find all consumers who live in 'San Luis Potosi'. Then, list their Consumer_ID, Age, and the Name of any Mexican restaurant they have rated with an Overall_Rating of 2.
 WITH SanLuisPotosiConsumers AS (
  SELECT c.ï»¿Consumer_ID, c.Age
  FROM consumers c
  WHERE c.City = 'San Luis Potosi'
)
SELECT s.ï»¿Consumer_ID, s.Age, r.Name AS Restaurant_Name
FROM SanLuisPotosiConsumers s
JOIN ratings rt ON s.ï»¿Consumer_ID = rt.ï»¿Consumer_ID
JOIN restaurants r ON rt.Restaurant_ID = r.ï»¿Restaurant_ID
JOIN restaurant_cuisines rc ON r.ï»¿Restaurant_ID = rc.ï»¿Restaurant_ID
WHERE rt.Overall_Rating = 2
  AND rc.Cuisine = 'Mexican';


-- For each Occupation, find the average age of consumers. Only consider consumers who have made at least one rating. (Use a derived table to get consumers who have rated).
SELECT c.Occupation, AVG(c.Age) AS Average_Age
FROM consumers c
JOIN (
  SELECT DISTINCT ï»¿Consumer_ID
  FROM ratings
) r ON c.ï»¿Consumer_ID = r.ï»¿Consumer_ID
GROUP BY c.Occupation;

-- Using a CTE to get all ratings for restaurants in 'Cuernavaca', rank these ratings within each restaurant based on Overall_Rating (highest first). Display Restaurant_ID, Consumer_ID, Overall_Rating, and the RatingRank.
WITH CuernavacaRatings AS (
  SELECT rt.Restaurant_ID, rt.ï»¿Consumer_ID, rt.Overall_Rating
  FROM ratings rt
  JOIN restaurants r ON rt.Restaurant_ID = r.ï»¿Restaurant_ID
  WHERE r.City = 'Cuernavaca'
)
SELECT
  Restaurant_ID,
  ï»¿Consumer_ID AS Consumer_ID,
  Overall_Rating,
  RANK() OVER (PARTITION BY Restaurant_ID ORDER BY Overall_Rating DESC) AS RatingRank
FROM CuernavacaRatings;

-- 4For each rating, show the Consumer_ID, Restaurant_ID, Overall_Rating, and also display the average Overall_Rating given by that specific consumer across all their ratings.
SELECT 
  rt.ï»¿Consumer_ID AS Consumer_ID,
  rt.Restaurant_ID,
  rt.Overall_Rating,
  AVG(rt.Overall_Rating) OVER (PARTITION BY rt.ï»¿Consumer_ID) AS Avg_Overall_Rating_By_Consumer
FROM ratings rt;

-- Using a CTE, identify students who have a 'Low' budget. Then, for each of these students, list their top 3 most preferred cuisines based on the order they appear in the Consumer_Preferences table (assuming no explicit preference order, use Consumer_ID, Preferred_Cuisine to define order for ROW_NUMBER).
WITH LowBudgetStudents AS (
  SELECT ï»¿Consumer_ID
  FROM consumers
  WHERE Occupation = 'Student'
    AND Budget = 'Low'
),
RankedPreferences AS (
  SELECT 
    cp.ï»¿Consumer_ID,
    cp.Preferred_Cuisine,
    ROW_NUMBER() OVER (PARTITION BY cp.ï»¿Consumer_ID ORDER BY cp.Preferred_Cuisine) AS PreferenceRank
  FROM consumer_preferences cp
  JOIN LowBudgetStudents lbs ON cp.ï»¿Consumer_ID = lbs.ï»¿Consumer_ID
)
SELECT ï»¿Consumer_ID AS Consumer_ID, Preferred_Cuisine, PreferenceRank
FROM RankedPreferences
WHERE PreferenceRank <= 3
ORDER BY Consumer_ID, PreferenceRank;

-- Consider all ratings made by 'Consumer_ID' = 'U1008'. For each rating, show the Restaurant_ID, Overall_Rating, and the Overall_Rating of the next restaurant they rated (if any), ordered by Restaurant_ID (as a proxy for time if rating time isn't available). Use a derived table to filter for the consumer's ratings first.
WITH LowBudgetStudents AS (
  SELECT ï»¿Consumer_ID
  FROM consumers
  WHERE Occupation = 'Student'
    AND Budget = 'Low'
),
RankedPreferences AS (
  SELECT 
    cp.ï»¿Consumer_ID,
    cp.Preferred_Cuisine,
    ROW_NUMBER() OVER (PARTITION BY cp.ï»¿Consumer_ID ORDER BY cp.Preferred_Cuisine) AS PreferenceRank
  FROM consumer_preferences cp
  JOIN LowBudgetStudents lbs ON cp.ï»¿Consumer_ID = lbs.ï»¿Consumer_ID
)
SELECT ï»¿Consumer_ID AS Consumer_ID, Preferred_Cuisine, PreferenceRank
FROM RankedPreferences
WHERE PreferenceRank <= 3
ORDER BY Consumer_ID, PreferenceRank;

-- Create a VIEW named HighlyRatedMexicanRestaurants that shows the Restaurant_ID, Name, and City of all Mexican restaurants that have an average Overall_Rating greater than 1.5.
CREATE VIEW HighlyRatedMexicanRestaurants AS
SELECT r.ï»¿Restaurant_ID, r.Name, r.City
FROM restaurants r
JOIN restaurant_cuisines rc ON r.ï»¿Restaurant_ID = rc.ï»¿Restaurant_ID
JOIN ratings rt ON r.ï»¿Restaurant_ID = rt.Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
GROUP BY r.ï»¿Restaurant_ID, r.Name, r.City
HAVING AVG(rt.Overall_Rating) > 1.5;


/*Create a stored procedure GetRestaurantRatingsAboveThreshold 
that accepts a Restaurant_ID and a minimum Overall_Rating as input.
 It should return the Consumer_ID, Overall_Rating, Food_Rating, and
 Service_Rating for that restaurant where the Overall_Rating meets or exceeds the threshold.
*/

DELIMITER $$

CREATE PROCEDURE GetRestaurantRatingsAboveThreshold(
    IN input_Restaurant_ID INT,
    IN min_Overall_Rating DECIMAL(3,1)
)
BEGIN
    SELECT 
        ï»¿Consumer_ID,
        Overall_Rating,
        Food_Rating,
        Service_Rating
    FROM Ratings
    WHERE Restaurant_ID = input_Restaurant_ID
      AND Overall_Rating >= min_Overall_Rating
    ORDER BY Overall_Rating DESC;
END$$

DELIMITER ;


/*Identify the top 2 highest-rated (by Overall_Rating) 
restaurants for each cuisine type. If there are ties in rating, include all tied restaurants. 
Display Cuisine, Restaurant_Name, City, and Overall_Rating.
*/

WITH RestaurantRatings AS (
    SELECT 
        rc.Cuisine,
        r.Name AS Restaurant_Name,
        r.City,
        AVG(rt.Overall_Rating) AS Avg_Overall_Rating
    FROM Restaurants r
    JOIN Ratings rt
        ON r.ï»¿Restaurant_ID = rt.Restaurant_ID
    JOIN Restaurant_Cuisines rc
        ON r.ï»¿Restaurant_ID = rc.ï»¿Restaurant_ID
    GROUP BY rc.Cuisine, r.Name, r.City
),
RankedRestaurants AS (
    SELECT 
        Cuisine,
        Restaurant_Name,
        City,
        Avg_Overall_Rating,
        DENSE_RANK() OVER (
            PARTITION BY Cuisine 
            ORDER BY Avg_Overall_Rating DESC
        ) AS Rating_Rank
    FROM RestaurantRatings
)
SELECT 
    Cuisine,
    Restaurant_Name,
    City,
    ROUND(Avg_Overall_Rating, 2) AS Overall_Rating
FROM RankedRestaurants
WHERE Rating_Rank <= 2
ORDER BY Cuisine, Avg_Overall_Rating DESC;

/*First, create a VIEW named ConsumerAverageRatings that lists
 Consumer_ID and their average Overall_Rating. Then, using this 
 view and a CTE, find the top 5 consumers by their average 
 overall rating. For these top 5 consumers, list their Consumer_ID,
 their average rating, and the number of 'Mexican' restaurants they have rated.
 */
CREATE VIEW ConsumerAverageRatings AS
SELECT 
    ï»¿Consumer_ID,
    AVG(Overall_Rating) AS Avg_Overall_Rating
FROM Ratings
GROUP BY ï»¿Consumer_ID;

WITH TopConsumers AS (
    SELECT 
        c.ï»¿Consumer_ID,
        c.Avg_Overall_Rating
    FROM ConsumerAverageRatings c
    ORDER BY c.Avg_Overall_Rating DESC
    LIMIT 5
)
SELECT 
    tc.ï»¿Consumer_ID,
    tc.Avg_Overall_Rating,
    COUNT(DISTINCT rt.Restaurant_ID) AS Mexican_Restaurants_Rated
FROM TopConsumers tc
JOIN Ratings rt
    ON tc.ï»¿Consumer_ID = rt.ï»¿Consumer_ID
JOIN Restaurant_Cuisines rc
    ON rt.Restaurant_ID = rc.ï»¿Restaurant_ID
WHERE rc.Cuisine = 'Mexican'
GROUP BY tc.ï»¿Consumer_ID, tc.Avg_Overall_Rating
ORDER BY tc.Avg_Overall_Rating DESC;

/*  
Create a stored procedure named GetConsumerSegmentAndRestaurantPerformance that accepts a Consumer_ID as input.

The procedure should:
Determine the consumer's "Spending Segment" based on their Budget:
'Low' -> 'Budget Conscious'
'Medium' -> 'Moderate Spender'
'High' -> 'Premium Spender'
NULL or other -> 'Unknown Budget'


For all restaurants rated by this consumer:
List the Restaurant_Name.
The Overall_Rating given by this consumer.
The average Overall_Rating this restaurant has received from all consumers (not just the input consumer).
A "Performance_Flag" indicating if the input consumer's rating for that restaurant is 'Above Average', 'At Average', or 'Below Average' compared to the restaurant's overall average rating.
Rank these restaurants for the input consumer based on the Overall_Rating they gave (highest rating = rank 1).


*/

DELIMITER $$

CREATE PROCEDURE GetConsumerSegmentAndRestaurantPerformance(IN input_Consumer_ID INT)
BEGIN
    -- Step 1: Determine the consumer's Spending Segment
    DECLARE spending_segment VARCHAR(50);

    SELECT 
        CASE 
            WHEN Budget = 'Low' THEN 'Budget Conscious'
            WHEN Budget = 'Medium' THEN 'Moderate Spender'
            WHEN Budget = 'High' THEN 'Premium Spender'
            ELSE 'Unknown Budget'
        END
    INTO spending_segment
    FROM Consumers
    WHERE Consumer_ID = input_Consumer_ID;

    -- Display consumer info and spending segment
    SELECT 
        c.Consumer_ID,
        c.Occupation,
        c.Budget,
        spending_segment AS Spending_Segment
    FROM Consumers c
    WHERE c.Consumer_ID = input_Consumer_ID;

    -- Step 2: List restaurant ratings and performance comparison
    SELECT 
        r.Name AS Restaurant_Name,
        rt.Overall_Rating AS Consumer_Rating,
        ROUND(AVG(rt_all.Overall_Rating), 2) AS Avg_Restaurant_Rating,
        CASE 
            WHEN rt.Overall_Rating > AVG(rt_all.Overall_Rating) THEN 'Above Average'
            WHEN rt.Overall_Rating = AVG(rt_all.Overall_Rating) THEN 'At Average'
            ELSE 'Below Average'
        END AS Performance_Flag,
        RANK() OVER (ORDER BY rt.Overall_Rating DESC) AS Rating_Rank
    FROM Ratings rt
    JOIN Restaurants r 
        ON rt.Restaurant_ID = r.Restaurant_ID
    JOIN Ratings rt_all 
        ON rt_all.Restaurant_ID = r.Restaurant_ID
    WHERE rt.Consumer_ID = input_Consumer_ID
    GROUP BY r.Restaurant_ID, r.Name, rt.Overall_Rating
    ORDER BY rt.Overall_Rating DESC;

END$$

DELIMITER ;
