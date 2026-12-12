
-- HealthFacility 360
-- Database component: Departments
-- Database: PostgreSQL

-- Create the departments table
CREATE TABLE IF NOT EXISTS departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(20) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert demonstration departments
-- ON CONFLICT prevents duplicate department codes
INSERT INTO departments (department_name, department_code)
VALUES
    ('Cardiology', 'CARD'),
    ('Emergency', 'ER'),
    ('Radiology', 'RAD'),
    ('General Medicine', 'GENM'),
    ('Surgery', 'SURG')
ON CONFLICT (department_code) DO NOTHING;

-- Retrieve all departments
SELECT
    department_id,
    department_name,
    department_code,
    created_at
FROM departments
ORDER BY department_id;
