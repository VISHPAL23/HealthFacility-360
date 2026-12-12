
-- HealthFacility 360
-- Module: Improvement Action Management
-- Database: PostgreSQL

CREATE TABLE IF NOT EXISTS improvement_actions (

    action_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    issue_id INTEGER NOT NULL,

    action_title VARCHAR(200) NOT NULL,

    action_description TEXT NOT NULL,

    assigned_to VARCHAR(150) NOT NULL,

    action_status VARCHAR(30) NOT NULL DEFAULT 'Not Started',

    priority VARCHAR(20) NOT NULL DEFAULT 'Medium',

    due_date DATE NOT NULL,

    started_at DATE,

    completed_at DATE,

    effectiveness_status VARCHAR(30) NOT NULL DEFAULT 'Not Reviewed',

    effectiveness_review TEXT,

    reviewed_at DATE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_action_quality_issue
        FOREIGN KEY (issue_id)
        REFERENCES quality_issues(issue_id),

    CONSTRAINT chk_action_status
        CHECK (action_status IN (
            'Not Started',
            'In Progress',
            'Blocked',
            'Completed',
            'Cancelled'
        )),

    CONSTRAINT chk_action_priority
        CHECK (priority IN ('Low', 'Medium', 'High', 'Urgent')),

    CONSTRAINT chk_effectiveness_status
        CHECK (effectiveness_status IN (
            'Not Reviewed',
            'Effective',
            'Partially Effective',
            'Ineffective'
        )),

    CONSTRAINT chk_action_dates
        CHECK (
            completed_at IS NULL
            OR started_at IS NULL
            OR completed_at >= started_at
        ),

    CONSTRAINT chk_review_date
        CHECK (
            reviewed_at IS NULL
            OR completed_at IS NOT NULL
        )
);

-- Indexes for common action searches

CREATE INDEX IF NOT EXISTS idx_actions_issue
ON improvement_actions(issue_id);

CREATE INDEX IF NOT EXISTS idx_actions_assigned_to
ON improvement_actions(assigned_to);

CREATE INDEX IF NOT EXISTS idx_actions_status
ON improvement_actions(action_status);

CREATE INDEX IF NOT EXISTS idx_actions_due_date
ON improvement_actions(due_date);

CREATE INDEX IF NOT EXISTS idx_actions_effectiveness
ON improvement_actions(effectiveness_status);
