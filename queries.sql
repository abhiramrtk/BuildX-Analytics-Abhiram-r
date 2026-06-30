-- Show all placed students
SELECT *
FROM cleaned_dataset
WHERE status = 'Placed';


-- Average mba score by placement status
SELECT 
    status,
    COUNT(*) AS total_students,
    AVG(mba_percentage) AS avg_mba_percentage
FROM cleaned_dataset
GROUP BY status;


-- Top students by employability score

SELECT 
    student_id,
    gender,
    degree_type,
    employability_te,
    status
FROM cleaned_dataset
ORDER BY employability_te DESC
LIMIT 10;



-- Degree types with more than 10 placed students

SELECT 
    degree_type,
    COUNT(*) AS placed_students
FROM cleaned_dataset
WHERE status = 'Placed'
GROUP BY degree_type
HAVING COUNT(*) > 10;



-- Students with SSC between 60 and 80

SELECT 
    student_id,
    gender,
    ssc_percentage,
    hsc_percentage,
    status
FROM cleaned_dataset
WHERE ssc_percentage BETWEEN 60 AND 80;



-- Academic performance comparison by placement status

SELECT 
    status,
    COUNT(*) AS total_students,
    AVG(ssc_percentage) AS avg_ssc,
    AVG(hsc_percentage) AS avg_hsc,
    AVG(mba_percentage) AS avg_mba
FROM cleaned_dataset
GROUP BY status;