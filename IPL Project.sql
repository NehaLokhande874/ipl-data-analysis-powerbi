create database IPL_Analysis;
use IPL_Analysis;

# Step 3 Verify Database
show databases;

use ipl_analysis;

CREATE TABLE matches_clean (
    ID VARCHAR(20),
    City VARCHAR(100),
    Date VARCHAR(30),
    Season VARCHAR(20),
    MatchNumber VARCHAR(50),
    Team1 VARCHAR(100),
    Team2 VARCHAR(100),
    Venue VARCHAR(200),
    TossWinner VARCHAR(100),
    TossDecision VARCHAR(30),
    SuperOver VARCHAR(10),
    WinningTeam VARCHAR(100),
    WonBy VARCHAR(50),
    Margin VARCHAR(30),
    method VARCHAR(50),
    Player_of_Match VARCHAR(100),
    Team1Players TEXT,
    Team2Players TEXT,
    Umpire1 VARCHAR(100),
    Umpire2 VARCHAR(100)
);


USE ipl_analysis;

LOAD DATA LOCAL INFILE
'C:/Users/Admin/IPL Project/matches_mysql.csv'
INTO TABLE matches_clean
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


select count(*) from matches_clean;



# check both tables
show tables;

# Check the number of records
select count(*) from matches_clean;
select count(*) from deliveries_clean;


USE ipl_analysis;

CREATE TABLE deliveries_clean (
    ID INT,
    Inning INT,
    Overs INT,
    BallNumber INT,
    Batter VARCHAR(100),
    Bowler VARCHAR(100),
    NonStriker VARCHAR(100),
    ExtraType VARCHAR(50),
    BatsmanRun INT,
    ExtrasRun INT,
    TotalRun INT,
    NonBoundary INT,
    IsWicket INT,
    PlayerOut VARCHAR(100),
    Kind VARCHAR(100),
    FieldersInvolved TEXT
);




describe deliveries_clean;
select * from deliveries_clean ;
USE ipl_analysis;

LOAD DATA LOCAL INFILE
'C:/Users/Admin/IPL Project/deliveries_clean.csv'
INTO TABLE deliveries_clean
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;



# QUESTION 1 : 
# FIND THE TOP 10 BATSMEN BY TOTAL RUNS 

select batter,sum(batsmanrun) as total_runs from deliveries_clean
group by batter
order by total_runs desc
limit 10;


# QUESTION 2: FIND THE TOP 10 BOWLERS WITH THE MOST WICKETS IN IPL
SELECT BOWLER,SUM(ISWICKET) AS MOST_WICKETS FROM DELIVERIES_CLEAN
GROUP BY BOWLER
ORDER BY MOST_WICKETS DESC
LIMIT 10;



# QUESTION 3: wHICH IPL TEAM HAS WON THE MOST MATCHES 
SELECT WINNINGTEAM,COUNT(*) AS TOTAL_WINS FROM MATCHES_CLEAN
WHERE WINNINGTEAM IS NOT NULL                                          # Excludes missing winning teams
GROUP BY WINNINGTEAM                                                   # Groups matches by teams 
ORDER BY TOTAL_WINS DESC                                               # Highest wins first 
LIMIT 10;


# Question 4 : Does Winning a Toss hels a team Win a Match ??
SELECT
    COUNT(*) AS total_matches,
    SUM(
        CASE
            WHEN TossWinner = WinningTeam THEN 1
            ELSE 0
        END
    ) AS toss_and_match_wins
FROM matches_clean
WHERE WinningTeam IS NOT NULL;

# step 2: Calculate the percentage 
SELECT
    ROUND(
        SUM(CASE WHEN TossWinner = WinningTeam THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS toss_win_percentage
FROM matches_clean
WHERE WinningTeam IS NOT NULL;




# ############################ IPL DATA ANALYSIS ##############################
# FROM BASIC TO ADVANCED 

# SECTION 1 ******* BASIC SQL ANALYSIS *****************

# 1) DISPLAY ALL MATH RECORDES
SELECT * FROM MATCHES_CLEAN;

# 2) DISPLAY THE FIRST 10 MATCHES??
SELECT * FROM MATCHES_CLEAN
LIMIT 10;

# 3) fIND THE TOTAL NUMBER OF MATCHES 
SELECT COUNT(*) AS TOTAL_MATCHES
FROM MATCHES_CLEAN;


# 4) FIND THE TOTAL NUMBER OF DELIVERIES
SELECT COUNT(*) AS TOTAL_DELIVERIES 
FROM DELIVERIES_CLEAN;

# 5) fIND ALL UNIQUE IPL TEAMS 
SELECT DISTINCT BATTINGTEAM FROM MATCHES_CLEAN;



# 6) FIND ALL UNIQUE IPL VENUES
SELECT DISTINCT VENUE FROM MATCHES_CLEAN;

# SECTION 2 *********** pLAYER PERFORMANCE ANALYSIS ********************88

# 1) fIND THE TOP 10 BATSMAN BY TOTAL RUNS 
SELECT BATTER ,
SUM(BATSMANRUN) AS TOTAL_RUNS
FROM DELIVERIES_CLEAN
GROUP BY BATTER 
ORDER BY TOTAL_RUNS DESC
LIMIT 10 ;

# 2) fIND THE TOP 10 BOWLERS BY WICKETS 
SELECT bowler,
       COUNT(*) AS total_wickets
FROM deliveries_clean
WHERE LOWER(kind) IN (
    'bowled', 'caught', 'caught and bowled',
    'lbw', 'stumped', 'hit wicket'
)
GROUP BY bowler
ORDER BY total_wickets DESC
LIMIT 10;


# 3) fIND THE BATSMAT WITH THE HIGHEST NUMBER OF SIXES
SELECT BATTER ,
    COUNT(*) AS TOTAL_SIXES
FROM DELIVERIES_CLEAN
GROUP BY BATTER 
ORDER BY TOTAL_SIXES DESC
LIMIT 10;


# 4) fIND THE BATSMAN WITH THE HIGHEST NUMBER OF FOURS 
SELECT BATTER ,
COUNT(*) AS TOTAL_FOURS
FROM DELIVERIES_CLEAN
GROUP BY BATTER
ORDER BY TOTAL_FOURS DESC
LIMIT 10;

# 5) fIND THE TOTAL RUNS SCORED BY VIRAT KOHLI 
SELECT batter,
       SUM(batsmanrun) AS total_runs
FROM deliveries_clean
WHERE batter = 'V Kohli'
GROUP BY batter;

# SECTION 3 ********* TEAM PERFORMANCE ANALYSIS *****************

# 1) FIND THE TEAMS WITH THE MOST MATCHES WINS 
SELECT WINNINGTEAM,
COUNT(*) AS TOTAL_WINS 
FROM MATCHES_CLEAN 
WHERE WINNINGTEAM IS NOT NULL
GROUP BY WINNINGTEAM
ORDER BY TOTAL_WINS;

# 2) FIND THE TOP 5 TEAMS BY TOTAL RUNS SCORED
SELECT BATTING_TEAM ,
SUM(TOTAL_RUN) AS TOTAL_RUNS 
FROM DELIVERIES_CLEAN
GROUP BY BATTING_TEAM
ORDER BY TOTAL_RUNS DESC
LIMIT 5;
# ______________________________________________________________
SELECT * FROM DELIVERIES_CLEAN;
SELECT * FROM MATCHES_CLEAN;


# 3) FIND THE HIGHEST TEAM SCORE IN A SINGLE MATCH 
SELECT ID,BATTINGTEAM,SUM(TOTALRUN) AS TOTAL_SCORE 
FROM DELIVERIES_CLEAN
GROUP BY ID,BATTINGTEAM
ORDER BY TOTAL_SCORE DESC
LIMIT 1;
# ___________________________________________________________________


# 4) fIND THE NUMBER OF MATCHES PLAYES BY EACH TEAM 
SELECT team,
       COUNT(*) AS matches_played
FROM (
    SELECT Team1 AS team FROM matches_clean
    UNION ALL
    SELECT Team2 AS team FROM matches_clean
) AS all_teams
GROUP BY team
ORDER BY matches_played DESC;



# SECTION 4 ******************** MATCH ANALYSIS *********************************
# 1) DOES WINNING THE TOSS HELPS TO WIN THE MATCH ???
SELECT
    COUNT(*) AS total_matches,
    SUM(CASE WHEN TossWinner = WinningTeam
        THEN 1 ELSE 0 END) AS toss_and_match_wins,
    ROUND(
        SUM(CASE WHEN TossWinner = WinningTeam
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS win_percentage
FROM matches_clean
WHERE WinningTeam IS NOT NULL;



# 2) FIND TOSS DECISION : BAT VS FIELD
SELECT TOSSDECISION, COUNT(*) AS TOTAL_MATCHES
FROM MATCHES_CLEAN
GROUP BY TOSSDECISION;


# 3) FIND WHICH TOSS DECISION RESULTED IN MORE WINS FOR TOS WINNING TEAMS ???
SELECT TOSSDECISION,
COUNT(*) AS TOTAL_MATCHES,
SUM(CASE WHEN TOSSWINNER= WINNINGTEAM THEN 1 ELSE 0 END) AS TOSS_WINNER_MATCH_WINS
FROM MATCHES_CLEAN
WHERE WINNINGTEAM IS NOT NULL
GROUP BY  TOSSDECISION;


# 4) FIND MATCHES WON BY RUNS OR WICKETS
SELECT WONBY,
COUNT(*) AS TOTAL_MATCHES
FROM MATCHES_CLEAN
GROUP BY WONBY;


# 5) FIND THE MOST COMMON PLAYER OF THE MATCH WINNIR 
SELECT Player_of_Match,
       COUNT(*) AS total_awards
FROM matches_clean
WHERE Player_of_Match IS NOT NULL
GROUP BY Player_of_Match
ORDER BY total_awards DESC
LIMIT 10;


# SECTION 5 **************** SEASON AND VENUE ANALYSIS *******************
# 1) FIND THE NUMBER OF MATCHES PLAYED IN EACH SEASON 
SELECT SEASON,
COUNT(*) AS TOTAL_MATCHES
FROM MATCHES_CLEAN
GROUP BY SEASON
ORDER BY SEASON;


# 2) fIND THE MOST FREQUENTLY USED STADIUMS ???
SELECT VENUE ,
COUNT(*) AS TOTAL_MATCHES FROM MATCHES_CLEAN
GROUP BY VENUE
ORDER BY TOTAL_MATCHES DESC
LIMIT 3;


# 3) FIND THE HIGHEST SCORING SEASON??
SELECT M.SEASON ,
SUM(D.TOTALRUN) AS TOTAL_RUNS
FROM MATCHES_CLEAN M
JOIN DELIVERIES_CLEAN D
ON M.ID =D.ID
GROUP BY M.SEASON
ORDER BY TOTAL_RUNS DESC
LIMIT 2;


# SECTION 6: ************* ADVANCED SQL- JOINS,SUBQUERIES AND CTES **********************

# 1) DISPLAY MATCH DETAILS ALONG WITH TOTAL RUNS SCORED IN EACH MATCH 
SELECT
    m.ID,
    m.Team1,
    m.Team2,
    m.WinningTeam,
    SUM(d.totalrun) AS total_runs
FROM matches_clean m
JOIN deliveries_clean d
ON m.ID = d.ID
GROUP BY m.ID, m.Team1, m.Team2, m.WinningTeam;


# 2) FIND THE BATSMAN WHO SCORED MORE THAN THE AVERAGE RUNS PER BATSMAN
SELECT batter,
       SUM(batsmanrun) AS total_runs
FROM deliveries_clean
GROUP BY batter
HAVING SUM(batsmanrun) > (
    SELECT AVG(player_runs)
    FROM (
        SELECT SUM(batsmanrun) AS player_runs
        FROM deliveries_clean
        GROUP BY batter
    ) AS avg_table
);


# 3) FIND THE TOP 3 BATSMAN USING A WINDOW FUNCTION
WITH batsman_stats AS (
    SELECT batter,
           SUM(batsmanrun) AS total_runs
    FROM deliveries_clean
    GROUP BY batter
),
ranked_players AS (
    SELECT *,
           DENSE_RANK() OVER (
               ORDER BY total_runs DESC
           ) AS player_rank
    FROM batsman_stats
)
SELECT *
FROM ranked_players
WHERE player_rank <= 3;


# 4) FIND EACH TEAMS HIGHEST INDIVIDUAL MATCH SCORE 
WITH team_scores AS (
    SELECT ID,
           BattingTeam,
           SUM(total_run) AS score
    FROM deliveries_clean
    GROUP BY ID, BattingTeam
),
ranked_scores AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY BattingTeam
               ORDER BY score DESC
           ) AS rn
    FROM team_scores
)
SELECT *
FROM ranked_scores
WHERE rn = 1;
# ___________________________________________________________________________________________

# 5) CALCULATE EACH TEAMS WIN PERCENTAGE 
SELECT
    team,
    COUNT(*) AS matches_played,
    SUM(CASE WHEN team = WinningTeam
        THEN 1 ELSE 0 END) AS wins,
    ROUND(
        SUM(CASE WHEN team = WinningTeam
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS win_percentage
FROM (
    SELECT ID, Team1 AS team, WinningTeam
    FROM matches_clean

    UNION ALL

    SELECT ID, Team2 AS team, WinningTeam
    FROM matches_clean
) AS team_matches
GROUP BY team
ORDER BY win_percentage DESC;



