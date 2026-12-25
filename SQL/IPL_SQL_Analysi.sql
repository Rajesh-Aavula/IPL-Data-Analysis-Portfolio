USE IPLAnalysis;
USE IPLAnalysis;

-- Q1: Total IPL matches?
SELECT COUNT(*) AS total_matches
FROM matches;

-- Q2: Matches per season?
SELECT
    season,
    COUNT(*) AS total_matches
FROM matches
GROUP BY season
ORDER BY season;

-- Q3: Matches by city?
SELECT
    city,
    COUNT(*) AS total_matches
FROM matches
GROUP BY city
ORDER BY total_matches DESC;

-- Q4: Most Wins by team?
SELECT
    winner,
    COUNT(*) AS total_wins
FROM matches
WHERE winner IS NOT NULL
  AND winner <> 'NA'
GROUP BY winner
ORDER BY total_wins DESC;

-- Q5: Toss decision Analysis?
SELECT
    toss_decision,
    COUNT(*) AS total_matches
FROM matches
GROUP BY toss_decision
ORDER BY total_matches DESC;

-- Q6: Toss winner also won?
SELECT
    COUNT(*) AS total_matches,
    SUM(CASE
        WHEN toss_winner = winner THEN 1
        ELSE 0
    END) AS toss_and_match_wins
FROM matches
WHERE winner IS NOT NULL
  AND winner <> 'NA';
  
  -- Q7: Match result distribution?
  SELECT
    result,
    COUNT(*) AS total_matches
FROM matches
GROUP BY result
ORDER BY total_matches DESC;

-- Q8: Top IPL venues?
SELECT
    venue,
    COUNT(*) AS total_matches
FROM matches
WHERE venue IS NOT NULL
  AND venue <> 'NA'
GROUP BY venue
ORDER BY total_matches DESC
LIMIT 10;

-- Q9: Most Player of the Match awards?
SELECT
    player_of_match,
    COUNT(*) AS total_awards
FROM matches
WHERE player_of_match IS NOT NULL
  AND player_of_match <> 'NA'
GROUP BY player_of_match
ORDER BY total_awards DESC
LIMIT 10;

-- Q10: Super Overs Analysis?
SELECT
    super_over,
    COUNT(*) AS total_matches
FROM matches
GROUP BY super_over
ORDER BY total_matches DESC;

-- Q11: Batting first vs chasing wins?
SELECT
    CASE
        WHEN toss_decision = 'bat' AND toss_winner = winner
            THEN 'Batting First'
        WHEN toss_decision = 'field' AND toss_winner = winner
            THEN 'Chasing'
        WHEN toss_decision = 'bat' AND toss_winner <> winner
            THEN 'Chasing'
        WHEN toss_decision = 'field' AND toss_winner <> winner
            THEN 'Batting First'
        ELSE 'Unknown'
    END AS win_type,
    COUNT(*) AS total_wins
FROM matches
WHERE winner IS NOT NULL
  AND winner <> 'NA'
GROUP BY win_type
ORDER BY total_wins DESC;

-- Q12: Highest match totals?
SELECT
    match_id,
    SUM(total_runs) AS match_total_runs
FROM deliveries
GROUP BY match_id
ORDER BY match_total_runs DESC
LIMIT 10;

-- Q13: Average runs per match?
SELECT
    ROUND(AVG(match_total_runs), 2) AS average_runs_per_match
FROM (
    SELECT
        match_id,
        SUM(total_runs) AS match_total_runs
    FROM deliveries
    GROUP BY match_id
) AS match_scores;

-- Q14: Top run scorers?
SELECT
    batter,
    SUM(batsman_runs) AS total_runs
FROM deliveries
GROUP BY batter
ORDER BY total_runs DESC
LIMIT 10;

-- Q15: Top wicket takers?
SELECT
    bowler,
    COUNT(*) AS total_wickets
FROM deliveries
WHERE is_wicket = 1
  AND dismissal_kind NOT IN ('run out', 'retired hurt',
                             'obstructing the field', 'retired out')
GROUP BY bowler
ORDER BY total_wickets DESC
LIMIT 10;

-- Q16: Team-wise Total runs scored?
SELECT
    d.batting_team,
    SUM(d.total_runs) AS total_runs
FROM deliveries d
GROUP BY d.batting_team
ORDER BY total_runs DESC;

-- Q17: Average runs per team per match?
SELECT
    CASE
        WHEN batting_team IN (
            'Royal Challengers Bangalore',
            'Royal Challengers Bengaluru'
        )
        THEN 'Royal Challengers Bangalore'
        ELSE batting_team
    END AS team_name,

    COUNT(DISTINCT match_id) AS matches_played,
    SUM(total_runs) AS total_runs,

    ROUND(
        SUM(total_runs) / COUNT(DISTINCT match_id), 2
    ) AS average_runs_per_match

FROM deliveries
GROUP BY team_name
ORDER BY average_runs_per_match DESC;

-- Q18: Most sixes by player?
SELECT
    batter,
    COUNT(*) AS total_sixes
FROM deliveries
WHERE batsman_runs = 6
GROUP BY batter
ORDER BY total_sixes DESC
LIMIT 10;

-- Q19: Most fours by player?
SELECT
    batter,
    COUNT(*) AS total_fours
FROM deliveries
WHERE batsman_runs = 4
GROUP BY batter
ORDER BY total_fours DESC
LIMIT 10;

-- Q20: Highest individual scores?
SELECT
    match_id,
    inning,
    batter,
    batting_team,
    SUM(batsman_runs) AS individual_score
FROM deliveries
GROUP BY
    match_id,
    inning,
    batter,
    batting_team
ORDER BY individual_score DESC
LIMIT 10;

-- Q21: Highest team score in a match?
SELECT
    match_id,
    inning,
    batting_team,
    SUM(total_runs) AS innings_total
FROM deliveries
GROUP BY match_id, inning, batting_team
ORDER BY innings_total DESC
LIMIT 10;

-- Q22: Best bowling economy rates?
SELECT
    bowler,
    SUM(total_runs - CASE
        WHEN extras_type = 'legbyes'
          OR extras_type = 'byes'
          OR extras_type = 'penalty'
        THEN total_runs
        ELSE 0
    END) AS runs_conceded,
    COUNT(CASE
        WHEN extras_type IS NULL
          OR extras_type NOT IN ('wides', 'noballs')
        THEN 1
    END) AS legal_balls,
    ROUND(
        SUM(total_runs - CASE
            WHEN extras_type IN ('legbyes', 'byes', 'penalty')
            THEN total_runs
            ELSE 0
        END) * 6.0 /
        COUNT(CASE
            WHEN extras_type IS NULL
              OR extras_type NOT IN ('wides', 'noballs')
            THEN 1
        END), 2
    ) AS economy_rate
FROM deliveries
GROUP BY bowler
HAVING legal_balls >= 500
ORDER BY economy_rate ASC
LIMIT 10;

-- Q23: Toss decision vs match wins?
SELECT
    toss_decision,
    COUNT(*) AS total_matches,
    SUM(CASE
        WHEN toss_winner = winner THEN 1
        ELSE 0
    END) AS matches_won,
    ROUND(
        SUM(CASE
            WHEN toss_winner = winner THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS win_percentage
FROM matches
WHERE winner IS NOT NULL
  AND winner <> 'NA'
GROUP BY toss_decision;

-- Q24: Most dot balls by bowler?
SELECT
    bowler,
    COUNT(*) AS total_dot_balls
FROM deliveries
WHERE total_runs = 0
GROUP BY bowler
ORDER BY total_dot_balls DESC
LIMIT 10;

-- Q25: Best bowling figures?
SELECT
    match_id,
    inning,
    bowler,
    COUNT(*) AS wickets
FROM deliveries
WHERE is_wicket = 1
  AND dismissal_kind NOT IN (
      'run out',
      'retired hurt',
      'obstructing the field',
      'retired out'
  )
GROUP BY match_id, inning, bowler
ORDER BY wickets DESC
LIMIT 10;

-- Q26: Season-wise total runs?
SELECT
    m.season,
    SUM(d.total_runs) AS total_runs,
    COUNT(DISTINCT m.id) AS total_matches,
    ROUND(
        SUM(d.total_runs) / COUNT(DISTINCT m.id), 2
    ) AS average_runs_per_match
FROM matches m
JOIN deliveries d
    ON m.id = d.match_id
GROUP BY m.season
ORDER BY m.season;

-- Q27: Team-wise win percentages?
SELECT
    team,
    COUNT(*) AS matches_played,
    SUM(CASE WHEN winner = team THEN 1 ELSE 0 END) AS matches_won,
    ROUND(
        SUM(CASE WHEN winner = team THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS win_percentage
FROM (
    SELECT id, team1 AS team, winner
    FROM matches

    UNION ALL

    SELECT id, team2 AS team, winner
    FROM matches
) AS team_matches
WHERE winner IS NOT NULL
  AND winner <> 'NA'
GROUP BY team
ORDER BY win_percentage DESC;

-- Q28: Top run scorer per season?
WITH player_season_runs AS (
    SELECT
        m.season,
        d.batter,
        SUM(d.batsman_runs) AS total_runs
    FROM deliveries d
    JOIN matches m
        ON d.match_id = m.id
    GROUP BY m.season, d.batter
),
ranked_players AS (
    SELECT
        season,
        batter,
        total_runs,
        RANK() OVER (
            PARTITION BY season
            ORDER BY total_runs DESC
        ) AS player_rank
    FROM player_season_runs
)
SELECT
    season,
    batter,
    total_runs
FROM ranked_players
WHERE player_rank = 1
ORDER BY season;

-- Q29: Dismissal types distribution?
SELECT
    dismissal_kind,
    COUNT(*) AS total_dismissals
FROM deliveries
WHERE is_wicket = 1
  AND dismissal_kind IS NOT NULL
GROUP BY dismissal_kind
ORDER BY total_dismissals DESC;

-- Q30: Highest batting strike rates?
SELECT
    batter,
    SUM(batsman_runs) AS total_runs,
    COUNT(CASE
        WHEN extras_type IS NULL
          OR extras_type NOT IN ('wides')
        THEN 1
    END) AS balls_faced,
    ROUND(
        SUM(batsman_runs) * 100.0 /
        COUNT(CASE
            WHEN extras_type IS NULL
              OR extras_type NOT IN ('wides')
            THEN 1
        END), 2
    ) AS strike_rate
FROM deliveries
GROUP BY batter
HAVING balls_faced >= 500
ORDER BY strike_rate DESC
LIMIT 10;

-- Q31: Actual batting first vs chasing wins?
WITH innings_teams AS (
    SELECT
        match_id,
        MAX(CASE WHEN inning = 1 THEN batting_team END)
            AS first_innings_team,
        MAX(CASE WHEN inning = 2 THEN batting_team END)
            AS second_innings_team
    FROM deliveries
    WHERE inning IN (1, 2)
    GROUP BY match_id
)

SELECT
    CASE
        WHEN m.winner = i.first_innings_team
            THEN 'Batting First'
        WHEN m.winner = i.second_innings_team
            THEN 'Chasing'
        ELSE 'Other / No Result'
    END AS win_type,
    COUNT(*) AS total_matches
FROM matches m
JOIN innings_teams i
    ON m.id = i.match_id
GROUP BY win_type
ORDER BY total_matches DESC;

-- Q32: Distinct team names?
SELECT DISTINCT batting_team
FROM deliveries
ORDER BY batting_team;

-- Q33: RCB name-wise matches?
SELECT
    batting_team,
    COUNT(DISTINCT match_id) AS matches_played
FROM deliveries
WHERE batting_team LIKE 'Royal Challengers%'
GROUP BY batting_team
ORDER BY batting_team;

-- Q34: Delhi name-wise matches?
SELECT
    batting_team,
    COUNT(DISTINCT match_id) AS matches_played
FROM deliveries
WHERE batting_team LIKE 'Delhi%'
GROUP BY batting_team;

-- Q35: Punjab name-wise matches?
SELECT
    batting_team,
    COUNT(DISTINCT match_id) AS matches_played
FROM deliveries
WHERE batting_team LIKE '%Punjab%'
GROUP BY batting_team;

-- Q36: Rising Pune name-wise matches?
SELECT
    batting_team,
    COUNT(DISTINCT match_id) AS matches_played
FROM deliveries
WHERE batting_team LIKE 'Rising Pune%'
GROUP BY batting_team;

-- 37. Standardised Team Name Analysis
SELECT
    CASE
        WHEN batting_team = 'Royal Challengers Bangalore'
            THEN 'Royal Challengers Bengaluru'
        WHEN batting_team = 'Delhi Daredevils'
            THEN 'Delhi Capitals'
        WHEN batting_team = 'Kings XI Punjab'
            THEN 'Punjab Kings'
        WHEN batting_team = 'Rising Pune Supergiant'
            THEN 'Rising Pune Supergiants'
        ELSE batting_team
    END AS standard_team_name,
    COUNT(DISTINCT match_id) AS matches_played,
    SUM(total_runs) AS total_runs
FROM deliveries
GROUP BY standard_team_name
ORDER BY total_runs DESC;

-- Q38: Combined RCB matches and runs?
SELECT
    SUM(total_runs) AS rcb_total_runs,
    COUNT(DISTINCT match_id) AS rcb_matches
FROM deliveries
WHERE batting_team IN (
    'Royal Challengers Bangalore',
    'Royal Challengers Bengaluru'
);

-- 39. Standardised Team Wins Analysis
SELECT
    CASE
        WHEN winner = 'Royal Challengers Bangalore'
            THEN 'Royal Challengers Bengaluru'
        WHEN winner = 'Delhi Daredevils'
            THEN 'Delhi Capitals'
        WHEN winner = 'Kings XI Punjab'
            THEN 'Punjab Kings'
        WHEN winner = 'Rising Pune Supergiant'
            THEN 'Rising Pune Supergiants'
        ELSE winner
    END AS standard_team_name,
    COUNT(*) AS total_wins
FROM matches
WHERE winner IS NOT NULL
  AND winner <> 'NA'
GROUP BY standard_team_name
ORDER BY total_wins DESC;

-- 40. Standardised Team-Wise Total Runs
SELECT
    CASE
        WHEN batting_team = 'Royal Challengers Bangalore'
            THEN 'Royal Challengers Bengaluru'
        WHEN batting_team = 'Delhi Daredevils'
            THEN 'Delhi Capitals'
        WHEN batting_team = 'Kings XI Punjab'
            THEN 'Punjab Kings'
        WHEN batting_team = 'Rising Pune Supergiant'
            THEN 'Rising Pune Supergiants'
        ELSE batting_team
    END AS standard_team_name,

    SUM(total_runs) AS total_runs

FROM deliveries

GROUP BY standard_team_name

ORDER BY total_runs DESC;

-- 41. Final Data Integrity Check

SELECT
    COUNT(*) AS total_delivery_records,
    COUNT(DISTINCT match_id) AS matches_in_deliveries,
    SUM(CASE
        WHEN m.id IS NULL THEN 1
        ELSE 0
    END) AS unmatched_delivery_records
FROM deliveries d
LEFT JOIN matches m
    ON d.match_id = m.id;