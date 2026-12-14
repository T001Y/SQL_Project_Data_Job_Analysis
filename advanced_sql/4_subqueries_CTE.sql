SELECT * 
FROM (
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH from job_posted_date) = 1  
) as january_jobs;

with january_jobs as(
    select *
    from job_postings_fact
    where extract(month from job_posted_date) = 1
)
select *
from january_jobs;




select 
    company_id,
    name as company_name
from 
    company_dim
where 
    company_id in (
select 
    company_id
from 
    job_postings_fact
where
    job_no_degree_mention = true
ORDER BY company_id
)




with company_job_count as (
select
    company_id,
    count(*) as total_jobs
from 
    job_postings_fact
group by 
    company_id
)

select 
    company_dim.name as company_name,
    company_job_count.total_jobs 
from 
    company_dim
left join company_job_count on company_job_count.company_id = company_dim.company_id
order by 
    total_jobs desc





with remote_job_skills as(
    select  
        skill_id,
        count(*) as skill_count
    from
        skills_job_dim as skills_to_job
    inner join job_postings_fact as job_postings on job_postings.job_id = skills_to_job.job_id
    where 
        job_postings.job_work_from_home = true and
        job_postings.job_title_short = 'Data Analyst'
    Group by
        skill_id
)
select 
    skills.skill_id,
    skills as skill_name,
    skill_count
from remote_job_skills
inner join skills_dim as skills on skills.skill_id = remote_job_skills.skill_id
order BY
    skill_count desc
limit 5



select
    quarter1_job_postings.job_title_short,
    quarter1_job_postings.job_location,
    quarter1_job_postings.job_via,
    quarter1_job_postings.job_posted_date::date,
    quarter1_job_postings.salary_year_avg
from (
select *
from january_jobs
UNION all
select *
from february_jobs
UNION all
select *
from march_jobs

) as quarter1_job_postings
where
    quarter1_job_postings.salary_year_avg > 70000 and
    quarter1_job_postings.job_title_short = 'Data Analyst'
order by 
    quarter1_job_postings.salary_year_avg desc