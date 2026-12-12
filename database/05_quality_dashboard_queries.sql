
-- HealthFacility 360
-- Quality Management Dashboard
-- PostgreSQL reporting queries

-- 1. Quality issues by status
SELECT
    status,
    COUNT(*) AS total_issues
FROM quality_issues
GROUP BY status
ORDER BY total_issues DESC;


-- 2. Quality issues by department
SELECT
    d.department_name,
    COUNT(qi.issue_id) AS total_issues
FROM departments d
LEFT JOIN quality_issues qi
    ON d.department_id = qi.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_issues DESC;


-- 3. Improvement actions by status
SELECT
    action_status,
    COUNT(*) AS total_actions
FROM improvement_actions
GROUP BY action_status
ORDER BY total_actions DESC;


-- 4. Overdue actions
SELECT
    action_id,
    action_title,
    assigned_to,
    due_date,
    action_status
FROM improvement_actions
WHERE due_date < CURRENT_DATE
AND action_status NOT IN ('Completed', 'Cancelled')
ORDER BY due_date;


-- 5. Completed actions awaiting review
SELECT
    action_id,
    action_title,
    assigned_to,
    completed_at
FROM improvement_actions
WHERE action_status = 'Completed'
AND effectiveness_status = 'Not Reviewed';


-- 6. Ineffective actions
SELECT
    action_id,
    action_title,
    assigned_to,
    effectiveness_review
FROM improvement_actions
WHERE effectiveness_status = 'Ineffective';


-- 7. Management summary
SELECT
    (SELECT COUNT(*) FROM quality_issues)
        AS total_quality_issues,

    (SELECT COUNT(*) FROM quality_issues
     WHERE status <> 'Closed')
        AS open_quality_issues,

    (SELECT COUNT(*) FROM improvement_actions)
        AS total_improvement_actions,

    (SELECT COUNT(*) FROM improvement_actions
     WHERE due_date < CURRENT_DATE
     AND action_status NOT IN ('Completed', 'Cancelled'))
        AS overdue_actions,

    (SELECT COUNT(*) FROM improvement_actions
     WHERE action_status = 'Completed'
     AND effectiveness_status = 'Not Reviewed')
        AS awaiting_effectiveness_review;
