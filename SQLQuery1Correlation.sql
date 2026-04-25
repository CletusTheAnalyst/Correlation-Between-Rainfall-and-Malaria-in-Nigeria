CREATE DATABASE PortfolioProjects

Select *
FROM gf_malaria

Select *
FROM Rainfall1

SELECT 
    r.Country,
    r.Year,
    r.Ranfall_Index,
    m.Result
FROM Rainfall1 r
INNER JOIN gf_malaria m
    ON r.Country = m.Country
    AND r.Year = m.Year;


SELECT TOP 50
    r.Country,
    r.Year,
    r.Ranfall_Index,
    m.Result
FROM Rainfall1 r
JOIN gf_malaria m
    ON r.country = m.country
    AND r.year = m.year;


    SELECT 
    r.Country,
    r.Year,
    r.Ranfall_Index,
    m.Result
INTO merged_data1
FROM Rainfall1 r
JOIN gf_malaria m
    ON r.country = m.country
    AND r.year = m.year;

SELECT COUNT(*) 
FROM merged_data1;

SELECT *
FROM merged_data1
WHERE country = 'Nigeria'
ORDER BY year;


SELECT country, year, COUNT(*) as count_rows
FROM merged_data1
GROUP BY country, year
HAVING COUNT(*) > 1;

SELECT TOP 10 * FROM merged_data1;