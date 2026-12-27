/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities
*/

SELECT
    sd.skills AS skill_name,
    ROUND(MEDIAN(jpf.salary_year_avg), 2) AS median_salary,
    COUNT(sjd.skill_id) AS skill_frequency
FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim AS sd
        ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = TRUE
GROUP BY sd.skills
HAVING COUNT(sjd.skill_id) >= 100
ORDER BY median_salary DESC
LIMIT 10;

/*
Here are the top 10 highest-paying skills for data engineers based on remote job postings with specified salaries:

┌────────────┬───────────────┬─────────────────┐
│ skill_name │ median_salary │ skill_frequency │
│  varchar   │    double     │      int64      │
├────────────┼───────────────┼─────────────────┤
│ rust       │      210000.0 │             232 │
│ terraform  │      184000.0 │            3248 │
│ golang     │      184000.0 │             912 │
│ spring     │      175500.0 │             364 │
│ neo4j      │      170000.0 │             277 │
│ gdpr       │      169615.5 │             582 │
│ zoom       │      168437.5 │             127 │
│ graphql    │      167500.0 │             445 │
│ mongo      │      162250.0 │             265 │
│ fastapi    │      157500.0 │             204 │
└────────────┴───────────────┴─────────────────┘
  10 rows                            3 columns
  
*/