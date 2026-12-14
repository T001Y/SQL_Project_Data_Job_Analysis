create table january_jobs as
    SELECT *
    from job_postings_fact
    where extract(month from job_posted_date) = 1;

CREATE TABLE february_jobs AS
    SELECT * FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 2;

CREATE TABLE march_jobs AS
    SELECT * FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 3;


select 
    job_title_short,
    company_id,
    job_location
FROM 
    january_jobs

UNION

select 
    job_title_short,
    company_id,
    job_location
FROM 
    february_jobs

UNION

select 
    job_title_short,
    company_id,
    job_location
FROM 
    march_jobs