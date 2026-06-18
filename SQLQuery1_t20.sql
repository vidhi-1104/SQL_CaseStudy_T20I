Use Case_study;

--Q1 Identify matches played between two specific team in 2024 and their result 

SELECT *
FROM T20I
WHERE ((Team1 = 'South Africa' AND Team2 = 'India') OR (Team2 = 'South Africa' AND Team1 = 'India'))
AND YEAR (MatchDate) = 2024;


--Q2 Find the team with the hightest number of  wins in 2024 and total match it won.

SELECT TOP 1 Winner, COUNT(Winner) AS 'No of Wins'
FROM T20I
GROUP BY Winner
ORDER BY 'No of Wins' DESC;


--Q3 Rank the team based on total number of wins in 2024.


SELECT  Winner , COUNT(*) AS 'No of Wins',
       DENSE_RANK () OVER (ORDER BY COUNT(*) DESC) AS Rank_Assigned
FROM T20I
WHERE YEAR(MatchDate) = 2024 AND Winner NOT IN ('tied','no result')
GROUP BY Winner;


--Q4 Which team had the hightest average winning margin (in runs), and what was the average margin?

SELECT TOP 1 Winner, AVG(CAST(SUBSTRING(Margin, 1, CHARINDEX(' ',Margin)  - 1 ) AS INT)) AS AVG_Margin
FROM T20I
WHERE Margin LIKE '%runs'
GROUP BY Winner
ORDER BY AVG_Margin DESC;

--Q5 List all the matches where the winning margin  was greater than the average margin across all matches. 

WITH CTE_AvgMargin AS (
    SELECT AVG(CAST(SUBSTRING(Margin, 1, CHARINDEX(' ',Margin)  - 1 ) AS INT)) AS AVG_OverallMargin
    FROM T20I
    WHERE Margin LIKE '%runs'
)
SELECT T.Team1,T.Team2,T.Winner,T.Margin
FROM T20I T
LEFT JOIN CTE_AvgMargin A ON 1 = 1
WHERE T.Margin LIKE '%runs'
AND CAST(SUBSTRING(Margin, 1, CHARINDEX(' ',Margin)  - 1 ) AS INT) > A.AVG_OverallMargin


--Q6 Find the team with the most wins when chasing a target (win by wickets). 

SELECT *
FROM T20I

SELECT Winner, WinWhileChasing
FROM(

        SELECT Winner, COUNT(*) AS WinWhileChasing,
           RANK () OVER( ORDER BY COUNT(*) DESC) AS rk 
        FROM T20I
        WHERE Margin LIKE '%wickets'
        AND Winner NOT IN ('tied', 'no result')
        GROUP BY Winner
) t
WHERE rk = 1 


--Q7 Head-to-head record between two selcted team (e.g., England vs Australia) 

DECLARE @TeamA VARCHAR(25) = 'England';
DECLARE @TeamB VARCHAR(25) = 'Australia';

SELECT Winner, COUNT(*) AS Matches 
FROM T20I
WHERE (Team1 = @TeamA AND Team2 = @TeamB) OR (Team1 = @TeamB AND Team2 = @TeamA)
GROUP BY Winner 

--Q8 Identify the month in 2024 with the hightest number of T2OI matches played 

SELECT YEAR(MatchDate) AS YearPlayed,
       Month(MatchDate) AS MonthNumber,
       DATENAME(MONTH,MatchDate) AS MonthName,
       COUNT(*) AS MatchesPlayed 
FROM T20I
WHERE YEAR(MatchDate) = 2024
GROUP BY YEAR(MatchDate), Month(MatchDate), DATENAME(MONTH,MatchDate)
ORDER BY MatchesPlayed DESC


--Q9 For each team, find how many matches they played in 2024 and their win percentage. 

WITH CTE_MatchesPlayed(
    SELECT Team, COUNT(*) AS MatchesPlayed 
    FROM (
            SELECT  Team1 AS Team 
            FROM T20I
            WHERE YEAR(MatchDate) = 2024 
            UNION ALL
            SELECT  Team2 AS Team 
            FROM T20I
            WHERE YEAR(MatchDate) = 2024 
         ) t
GROUP BY Team
),
CTE_Wins AS (
    SELECT Winner AS Team, COUNT(*) AS Wins 
    FROM T20I
    WHERE YEAR(MatchDate) = 2024 AND Winner NOT IN ('tied', 'no result')
    GROUP BY Winner
    )

SELECT 
      m.Team, m.Matchesplayed, w.Wins
FROM CTE_MatchesPlayed m
LEFT JOIN CTE_Wins w
ON m.Team = w.Team