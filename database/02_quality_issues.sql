
-- HealthFacility 360
-- Module: Quality Issues Management
-- Database: PostgreSQL

CREATE TABLE IF NOT EXISTS quality_issues (

    issue_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    issue_title VARCHAR(200) NOT NULL,

    issue_description TEXT NOT NULL,

    department_id INTEGER NOT NULL,

    issue_category VARCHAR(50) NOT NULL,

    priority VARCHAR(20) NOT NULL DEFAULT 'Medium',

    status VARCHAR(30) NOT NULL DEFAULT 'Open',

    date_identified DATE NOT NULL DEFAULT CURRENT_DATE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_quality_issue_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id),

    CONSTRAINT chk_issue_priority
        CHECK (priority IN ('Low', 'Medium', 'High', 'Urgent')),

    CONSTRAINT chk_issue_status
        CHECK (status IN (
            'Open',
            'Under Review',
            'Action Required',
            'Monitoring',
            'Closed'
        )),

    CONSTRAINT chk_issue_category
        CHECK (issue_category IN (
            'Audit Finding',
            'Incident Learning',
            'Complaint',
            'Service Improvement',
            'Other'
        ))
);

-- Indexes to support common filtering
CREATE INDEX IF NOT EXISTS idx_quality_issues_department
ON quality_issues(department_id);

CREATE INDEX IF NOT EXISTS idx_quality_issues_status
ON quality_issues(status);

CREATE INDEX IF NOT EXISTS idx_quality_issues_priority
ON quality_issues(priority);
