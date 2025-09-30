USE rms;

-- 1️ COUNT – How many candidates per location
SELECT location, COUNT(*) AS total_candidates
FROM candidates
GROUP BY location;

-- 2 AVG – Average experience by technology
SELECT technology, AVG(experience) AS avg_experience
FROM candidates
GROUP BY technology;

-- 3 SUM – Total submissions per client
SELECT client_name, COUNT(*) AS total_submissions
FROM submissions
GROUP BY client_name;

-- 4 GROUP BY with HAVING – Only show technologies with average experience > 5 years
SELECT technology, AVG(experience) AS avg_experience
FROM candidates
GROUP BY technology
HAVING AVG(experience) > 5;

-- 5 Aggregation with recruiter – How many submissions per recruiter
SELECT recruiter_id, COUNT(*) AS total_submissions
FROM submissions
GROUP BY recruiter_id;

-- 6 Multiple aggregates – Candidates per location with average experience
SELECT location, COUNT(*) AS total_candidates, AVG(experience) AS avg_experience
FROM candidates
GROUP BY location;

-- 7 Count candidates submitted for each position
SELECT submitted_position, COUNT(*) AS total_candidates
FROM submitted_candidates
GROUP BY submitted_position;

-- 8 Average experience of candidates per client (using submissions)
SELECT s.client_name, AVG(c.experience) AS avg_experience
FROM submissions s
JOIN candidates c ON s.candidate_id = c.candidate_id
GROUP BY s.client_name;

-- 9 Number of recruiters under each manager
SELECT mgr, COUNT(*) AS total_recruiters
FROM recruiter
GROUP BY mgr;

-- 10 Submissions by status (Submitted, Interview Scheduled, Selected)
SELECT status, COUNT(*) AS total_submissions
FROM submissions
GROUP BY status;

-- 11 Maximum and minimum experience among candidates
SELECT MAX(experience) AS max_experience,
       MIN(experience) AS min_experience
FROM candidates;


