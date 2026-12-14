BEGIN;
CREATE EXTENSION IF NOT EXISTS citext;
CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE institutions (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    slug text NOT NULL UNIQUE,
    name text NOT NULL,
    legal_name text,
    nit text UNIQUE,
    timezone text NOT NULL DEFAULT 'America/Bogota',
    primary_color text CHECK (primary_color ~ '^#[0-9A-Fa-f]{6}$'),
    logo_ref text,
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    version integer NOT NULL DEFAULT 1 CHECK (version > 0)
);

CREATE TABLE users (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    email citext NOT NULL UNIQUE,
    full_name text NOT NULL,
    password_hash text NOT NULL,
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive','locked'))
);

CREATE TABLE permissions (
    code text PRIMARY KEY,
    description text NOT NULL,
    delegable boolean NOT NULL DEFAULT false
);

CREATE TABLE memberships (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL REFERENCES institutions(id),
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    user_id uuid NOT NULL REFERENCES users(id),
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,user_id)
);
CREATE INDEX memberships_user_idx ON memberships(user_id,institution_id);

CREATE TABLE roles (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL REFERENCES institutions(id),
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    name citext NOT NULL,
    is_system boolean NOT NULL DEFAULT false,
    system_code text,
    CHECK (is_system = (system_code IS NOT NULL)),
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,name),
    UNIQUE (institution_id,system_code)
);

CREATE TABLE role_permissions (
    created_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    role_id uuid NOT NULL,
    permission_code text NOT NULL REFERENCES permissions(code),
    scope text NOT NULL CHECK (scope IN ('institution','assignment','group','own')),
    PRIMARY KEY (institution_id,role_id,permission_code,scope),
    FOREIGN KEY (institution_id,role_id) REFERENCES roles(institution_id,id)
);
CREATE INDEX role_permissions_code_idx ON role_permissions(permission_code);

CREATE TABLE membership_roles (
    created_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    membership_id uuid NOT NULL,
    role_id uuid NOT NULL,
    PRIMARY KEY (institution_id,membership_id,role_id),
    FOREIGN KEY (institution_id,membership_id) REFERENCES memberships(institution_id,id),
    FOREIGN KEY (institution_id,role_id) REFERENCES roles(institution_id,id)
);
CREATE INDEX membership_roles_role_idx ON membership_roles(institution_id,role_id);

CREATE TABLE auth_sessions (
    token_hash bytea PRIMARY KEY CHECK (octet_length(token_hash) = 32),
    user_id uuid NOT NULL REFERENCES users(id),
    active_institution_id uuid,
    csrf_hash bytea NOT NULL CHECK (octet_length(csrf_hash) = 32),
    created_at timestamptz NOT NULL DEFAULT now(),
    expires_at timestamptz NOT NULL CHECK (expires_at > created_at),
    revoked_at timestamptz CHECK (revoked_at >= created_at),
    FOREIGN KEY (active_institution_id,user_id) REFERENCES memberships(institution_id,user_id)
);
CREATE INDEX auth_sessions_live_user_idx ON auth_sessions(user_id) WHERE revoked_at IS NULL;
CREATE INDEX auth_sessions_expiry_idx ON auth_sessions(expires_at);

CREATE TABLE campuses (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL REFERENCES institutions(id),
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    name text NOT NULL,
    address text,
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,name)
);

CREATE TABLE shifts (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    campus_id uuid NOT NULL,
    name text NOT NULL,
    start_time time NOT NULL,
    end_time time NOT NULL CHECK (end_time > start_time),
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,campus_id,name),
    FOREIGN KEY (institution_id,campus_id) REFERENCES campuses(institution_id,id)
);

CREATE TABLE academic_years (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL REFERENCES institutions(id),
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    year smallint NOT NULL CHECK (year BETWEEN 1900 AND 9999),
    start_date date NOT NULL,
    end_date date NOT NULL CHECK (end_date >= start_date),
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,year),
    EXCLUDE USING gist (institution_id WITH =, daterange(start_date,end_date,'[]') WITH &&)
);

CREATE TABLE academic_periods (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    academic_year_id uuid NOT NULL,
    name text NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL CHECK (end_date >= start_date),
    weight_percent numeric NOT NULL CHECK (weight_percent BETWEEN 0 AND 100 AND scale(weight_percent) <= 2),
    status text NOT NULL DEFAULT 'planned' CHECK (status IN ('planned','open','closed','inactive')),
    version integer NOT NULL DEFAULT 1 CHECK (version > 0),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,academic_year_id,name),
    FOREIGN KEY (institution_id,academic_year_id) REFERENCES academic_years(institution_id,id),
    EXCLUDE USING gist (institution_id WITH =, academic_year_id WITH =, daterange(start_date,end_date,'[]') WITH &&)
        WHERE (status <> 'inactive')
);

CREATE TABLE grade_levels (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL REFERENCES institutions(id),
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    name text NOT NULL,
    order_index smallint NOT NULL CHECK (order_index >= 0),
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,name)
);

CREATE TABLE groups (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    academic_year_id uuid NOT NULL,
    shift_id uuid NOT NULL,
    grade_level_id uuid NOT NULL,
    name text NOT NULL,
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,academic_year_id,shift_id,name),
    FOREIGN KEY (institution_id,academic_year_id) REFERENCES academic_years(institution_id,id),
    FOREIGN KEY (institution_id,shift_id) REFERENCES shifts(institution_id,id),
    FOREIGN KEY (institution_id,grade_level_id) REFERENCES grade_levels(institution_id,id)
);
CREATE INDEX groups_shift_idx ON groups(institution_id,shift_id);
CREATE INDEX groups_grade_level_idx ON groups(institution_id,grade_level_id);

CREATE TABLE subjects (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL REFERENCES institutions(id),
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    code text NOT NULL,
    name text NOT NULL,
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,code)
);

CREATE TABLE students (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL REFERENCES institutions(id),
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    external_id text NOT NULL,
    first_name text NOT NULL,
    last_name text NOT NULL,
    birth_date date,
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive','graduated')),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,external_id)
);

CREATE TABLE enrollments (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    student_id uuid NOT NULL,
    group_id uuid NOT NULL,
    start_date date NOT NULL,
    end_date date CHECK (end_date >= start_date),
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','withdrawn','completed')),
    CHECK (status = 'active' OR end_date IS NOT NULL),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,student_id,group_id,start_date),
    FOREIGN KEY (institution_id,student_id) REFERENCES students(institution_id,id),
    FOREIGN KEY (institution_id,group_id) REFERENCES groups(institution_id,id),
    EXCLUDE USING gist (institution_id WITH =, student_id WITH =, daterange(start_date,end_date,'[]') WITH &&)
);
CREATE INDEX enrollments_group_date_idx ON enrollments(institution_id,group_id,start_date,id);
CREATE INDEX enrollments_student_idx ON enrollments(institution_id,student_id,start_date);

CREATE TABLE teaching_assignments (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    teacher_membership_id uuid NOT NULL,
    group_id uuid NOT NULL,
    subject_id uuid NOT NULL,
    start_date date NOT NULL,
    end_date date CHECK (end_date >= start_date),
    status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','inactive')),
    CHECK (status = 'active' OR end_date IS NOT NULL),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,group_id,subject_id,start_date),
    FOREIGN KEY (institution_id,teacher_membership_id) REFERENCES memberships(institution_id,id),
    FOREIGN KEY (institution_id,group_id) REFERENCES groups(institution_id,id),
    FOREIGN KEY (institution_id,subject_id) REFERENCES subjects(institution_id,id),
    EXCLUDE USING gist (institution_id WITH =, group_id WITH =, subject_id WITH =, daterange(start_date,end_date,'[]') WITH &&)
);
CREATE INDEX teaching_assignments_teacher_idx ON teaching_assignments(institution_id,teacher_membership_id,start_date);
CREATE INDEX teaching_assignments_subject_idx ON teaching_assignments(institution_id,subject_id);

CREATE TABLE group_directors (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    group_id uuid NOT NULL,
    membership_id uuid NOT NULL,
    start_date date NOT NULL,
    end_date date CHECK (end_date >= start_date),
    PRIMARY KEY (institution_id,group_id,membership_id,start_date),
    FOREIGN KEY (institution_id,group_id) REFERENCES groups(institution_id,id),
    FOREIGN KEY (institution_id,membership_id) REFERENCES memberships(institution_id,id),
    EXCLUDE USING gist (institution_id WITH =, group_id WITH =, membership_id WITH =, daterange(start_date,end_date,'[]') WITH &&)
);
CREATE INDEX group_directors_membership_idx ON group_directors(institution_id,membership_id,start_date);

CREATE TABLE class_sessions (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    assignment_id uuid NOT NULL,
    session_date date NOT NULL,
    block smallint NOT NULL CHECK (block > 0),
    deadline_at timestamptz,
    status text NOT NULL DEFAULT 'scheduled' CHECK (status IN ('scheduled','cancelled','completed')),
    cancelled_reason text,
    confirmed_at timestamptz,
    confirmed_by uuid,
    version integer NOT NULL DEFAULT 1 CHECK (version > 0),
    CHECK ((status = 'completed') = (confirmed_at IS NOT NULL AND confirmed_by IS NOT NULL)),
    CHECK ((confirmed_at IS NULL) = (confirmed_by IS NULL)),
    CHECK ((status = 'cancelled') = (cancelled_reason IS NOT NULL)),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,assignment_id,session_date,block),
    FOREIGN KEY (institution_id,assignment_id) REFERENCES teaching_assignments(institution_id,id),
    FOREIGN KEY (institution_id,confirmed_by) REFERENCES memberships(institution_id,id)
);
CREATE INDEX class_sessions_due_idx ON class_sessions(institution_id,deadline_at,id)
    WHERE status <> 'cancelled' AND deadline_at IS NOT NULL;
CREATE INDEX class_sessions_date_idx ON class_sessions(institution_id,session_date,id);

CREATE TABLE attendance_records (
    created_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    session_id uuid NOT NULL,
    enrollment_id uuid NOT NULL,
    status text NOT NULL CHECK (status IN ('present','absent','late','justified')),
    note text,
    updated_by uuid NOT NULL,
    updated_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,session_id,enrollment_id),
    FOREIGN KEY (institution_id,session_id) REFERENCES class_sessions(institution_id,id),
    FOREIGN KEY (institution_id,enrollment_id) REFERENCES enrollments(institution_id,id),
    FOREIGN KEY (institution_id,updated_by) REFERENCES memberships(institution_id,id)
);
CREATE INDEX attendance_records_enrollment_idx ON attendance_records(institution_id,enrollment_id);

CREATE TABLE grade_scales (
    created_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL REFERENCES institutions(id),
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    name text NOT NULL,
    min_value numeric NOT NULL CHECK (min_value BETWEEN -999.99 AND 999.99 AND scale(min_value) <= 2),
    max_value numeric NOT NULL CHECK (max_value BETWEEN -999.99 AND 999.99 AND scale(max_value) <= 2 AND min_value < max_value),
    threshold numeric NOT NULL CHECK (threshold BETWEEN min_value AND max_value AND scale(threshold) <= 2),
    precision smallint NOT NULL CHECK (precision BETWEEN 0 AND 2),
    CHECK (round(min_value,precision) = min_value AND round(max_value,precision) = max_value
        AND round(threshold,precision) = threshold),
    PRIMARY KEY (institution_id,id)
);

CREATE TABLE grading_schemes (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    period_id uuid NOT NULL,
    assignment_id uuid NOT NULL,
    scale_id uuid NOT NULL,
    version integer NOT NULL DEFAULT 1 CHECK (version > 0),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,period_id,assignment_id),
    FOREIGN KEY (institution_id,period_id) REFERENCES academic_periods(institution_id,id),
    FOREIGN KEY (institution_id,assignment_id) REFERENCES teaching_assignments(institution_id,id),
    FOREIGN KEY (institution_id,scale_id) REFERENCES grade_scales(institution_id,id)
);
CREATE INDEX grading_schemes_assignment_idx ON grading_schemes(institution_id,assignment_id);
CREATE INDEX grading_schemes_scale_idx ON grading_schemes(institution_id,scale_id);

CREATE TABLE grading_components (
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    scheme_id uuid NOT NULL,
    name text NOT NULL,
    weight numeric NOT NULL CHECK (weight > 0 AND weight <= 100 AND scale(weight) <= 2),
    required boolean NOT NULL,
    position smallint NOT NULL CHECK (position > 0),
    deadline_at timestamptz,
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,scheme_id,name),
    UNIQUE (institution_id,scheme_id,position),
    FOREIGN KEY (institution_id,scheme_id) REFERENCES grading_schemes(institution_id,id)
);

CREATE TABLE grade_records (
    created_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    component_id uuid NOT NULL,
    enrollment_id uuid NOT NULL,
    value numeric CHECK (value BETWEEN -999.99 AND 999.99 AND scale(value) <= 2),
    updated_by uuid NOT NULL,
    updated_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,component_id,enrollment_id),
    FOREIGN KEY (institution_id,component_id) REFERENCES grading_components(institution_id,id),
    FOREIGN KEY (institution_id,enrollment_id) REFERENCES enrollments(institution_id,id),
    FOREIGN KEY (institution_id,updated_by) REFERENCES memberships(institution_id,id)
);
CREATE INDEX grade_records_enrollment_idx ON grade_records(institution_id,enrollment_id);

CREATE TABLE period_revisions (
    created_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    period_id uuid NOT NULL,
    revision integer NOT NULL CHECK (revision > 0),
    closed_by uuid NOT NULL,
    closed_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,period_id,revision),
    FOREIGN KEY (institution_id,period_id) REFERENCES academic_periods(institution_id,id),
    FOREIGN KEY (institution_id,closed_by) REFERENCES memberships(institution_id,id)
);

CREATE TABLE bulletin_snapshots (
    created_at timestamptz NOT NULL DEFAULT now(),
    institution_id uuid NOT NULL,
    revision_id uuid NOT NULL,
    enrollment_id uuid NOT NULL,
    schema_version smallint NOT NULL CHECK (schema_version > 0),
    payload jsonb NOT NULL CHECK (jsonb_typeof(payload) = 'object'),
    PRIMARY KEY (institution_id,revision_id,enrollment_id),
    FOREIGN KEY (institution_id,revision_id) REFERENCES period_revisions(institution_id,id),
    FOREIGN KEY (institution_id,enrollment_id) REFERENCES enrollments(institution_id,id)
);
CREATE INDEX bulletin_snapshots_enrollment_idx ON bulletin_snapshots(institution_id,enrollment_id);

CREATE TABLE report_cards (
    institution_id uuid NOT NULL,
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    revision_id uuid NOT NULL,
    enrollment_id uuid NOT NULL,
    issued_by uuid NOT NULL,
    issued_at timestamptz NOT NULL DEFAULT now(),
    pdf bytea NOT NULL CHECK (octet_length(pdf) BETWEEN 1 AND 5242880),
    checksum_sha256 text NOT NULL CHECK (checksum_sha256 ~ '^[a-f0-9]{64}$'),
    PRIMARY KEY (institution_id,id),
    UNIQUE (institution_id,revision_id,enrollment_id),
    FOREIGN KEY (institution_id,revision_id,enrollment_id)
        REFERENCES bulletin_snapshots(institution_id,revision_id,enrollment_id),
    FOREIGN KEY (institution_id,issued_by) REFERENCES memberships(institution_id,id)
);

CREATE TABLE audit_log (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    institution_id uuid REFERENCES institutions(id),
    actor_user_id uuid REFERENCES users(id),
    action text NOT NULL,
    entity_type text NOT NULL,
    entity_id uuid,
    result text NOT NULL CHECK (result IN ('success','denied','error')),
    request_id text NOT NULL,
    metadata jsonb CHECK (jsonb_typeof(metadata) = 'object'),
    created_at timestamptz NOT NULL DEFAULT now(),
    FOREIGN KEY (institution_id,actor_user_id) REFERENCES memberships(institution_id,user_id)
);
CREATE INDEX audit_log_tenant_time_idx ON audit_log(institution_id,created_at DESC,id);
CREATE INDEX audit_log_request_idx ON audit_log(request_id);

CREATE TABLE idempotency_keys (
    institution_id uuid NOT NULL,
    actor_membership_id uuid NOT NULL,
    operation text NOT NULL,
    key text NOT NULL CHECK (length(key) BETWEEN 1 AND 128),
    request_hash bytea NOT NULL CHECK (octet_length(request_hash) = 32),
    response_status smallint NOT NULL CHECK (response_status IN (200,201)),
    response_body jsonb NOT NULL CHECK (jsonb_typeof(response_body) = 'object'),
    created_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (institution_id,actor_membership_id,operation,key),
    FOREIGN KEY (institution_id,actor_membership_id) REFERENCES memberships(institution_id,id)
);

CREATE FUNCTION reject_history_mutation() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    RAISE EXCEPTION 'Immutable history in %', TG_TABLE_NAME USING ERRCODE = '55000';
END;
$$;

CREATE TRIGGER audit_log_append_only BEFORE UPDATE OR DELETE ON audit_log
    FOR EACH ROW EXECUTE FUNCTION reject_history_mutation();
CREATE TRIGGER period_revisions_immutable BEFORE UPDATE OR DELETE ON period_revisions
    FOR EACH ROW EXECUTE FUNCTION reject_history_mutation();
CREATE TRIGGER bulletin_snapshots_immutable BEFORE UPDATE OR DELETE ON bulletin_snapshots
    FOR EACH ROW EXECUTE FUNCTION reject_history_mutation();
CREATE TRIGGER report_cards_immutable BEFORE UPDATE OR DELETE ON report_cards
    FOR EACH ROW EXECUTE FUNCTION reject_history_mutation();
CREATE TRIGGER grade_scales_immutable BEFORE UPDATE OR DELETE ON grade_scales
    FOR EACH ROW EXECUTE FUNCTION reject_history_mutation();
CREATE FUNCTION touch_updated_at() RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    NEW.updated_at := statement_timestamp();
    RETURN NEW;
END;
$$;
CREATE TRIGGER institutions_touch BEFORE UPDATE ON institutions
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER users_touch BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER memberships_touch BEFORE UPDATE ON memberships
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER roles_touch BEFORE UPDATE ON roles
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER campuses_touch BEFORE UPDATE ON campuses
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER shifts_touch BEFORE UPDATE ON shifts
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER academic_years_touch BEFORE UPDATE ON academic_years
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER academic_periods_touch BEFORE UPDATE ON academic_periods
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER grade_levels_touch BEFORE UPDATE ON grade_levels
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER groups_touch BEFORE UPDATE ON groups
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER subjects_touch BEFORE UPDATE ON subjects
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER students_touch BEFORE UPDATE ON students
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER enrollments_touch BEFORE UPDATE ON enrollments
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER teaching_assignments_touch BEFORE UPDATE ON teaching_assignments
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER group_directors_touch BEFORE UPDATE ON group_directors
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER class_sessions_touch BEFORE UPDATE ON class_sessions
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER grading_schemes_touch BEFORE UPDATE ON grading_schemes
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER grading_components_touch BEFORE UPDATE ON grading_components
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER attendance_records_touch BEFORE UPDATE ON attendance_records
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER grade_records_touch BEFORE UPDATE ON grade_records
    FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
COMMIT;
