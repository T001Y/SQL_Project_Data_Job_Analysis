SELECT
    count(job_id) as number_of_jobs,
    
    CASE
        when job_location = 'Anywhere' then 'Remote'
        when job_location = 'New York, NY' then 'Local'
        else 'Onsite'
    END AS location_category
FROM 
    job_postings_fact
where 
    job_title_short = 'Data Analyst'
Group by 
    location_category