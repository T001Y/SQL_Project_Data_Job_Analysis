SELECT
    job_title_short as title,
    job_location as location,
    job_posted_date as date_time,
    job_posted_date::date as date_only,
    job_posted_date at time zone 'UTC' at time zone 'EST' as date_timezone,
    EXTRACT(MONTH from job_posted_date) as date_month,
    EXTRACT(year from job_posted_date) as date_year
FROM
    job_postings_fact
Limit 10 


Select 
    count(job_id) as id,
    
    EXTRACT(month from job_posted_date) as month
from
    job_postings_fact
where 
    job_title_short = 'Data Analyst'
group by
    month
order by 
    id;


