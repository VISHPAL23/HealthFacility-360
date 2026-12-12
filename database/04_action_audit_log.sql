
-- HealthFacility 360
-- Module: Improvement Action Audit Trail
-- Database: PostgreSQL

-- 1. Create audit history table

CREATE TABLE IF NOT EXISTS action_audit_log (

    audit_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    action_id INTEGER NOT NULL,

    change_type VARCHAR(20) NOT NULL DEFAULT 'UPDATE',

    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,

    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    previous_values JSONB NOT NULL,

    new_values JSONB NOT NULL
);

-- 2. Create index for action history searches

CREATE INDEX IF NOT EXISTS idx_action_audit_action
ON action_audit_log(action_id);

CREATE INDEX IF NOT EXISTS idx_action_audit_changed_at
ON action_audit_log(changed_at);

-- 3. Create audit trigger function

CREATE OR REPLACE FUNCTION log_improvement_action_changes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    INSERT INTO action_audit_log (
        action_id,
        change_type,
        changed_by,
        previous_values,
        new_values
    )
    VALUES (
        NEW.action_id,
        'UPDATE',
        CURRENT_USER,
        TO_JSONB(OLD),
        TO_JSONB(NEW)
    );

    RETURN NEW;

END;
$$;

-- 4. Create trigger

DROP TRIGGER IF EXISTS trg_improvement_action_audit
ON improvement_actions;

CREATE TRIGGER trg_improvement_action_audit
AFTER UPDATE ON improvement_actions
FOR EACH ROW
EXECUTE FUNCTION log_improvement_action_changes();
