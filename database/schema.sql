-- =====================================================================
-- StudyMate AI - Database Schema (PostgreSQL / Supabase)
-- Team CSE4104-7G-T05 | CSE 4104 Software Development III | Week 06
-- Based on the Week 04 ER Diagram (13 tables, all relationships 1:N)
-- =====================================================================

-- Safe re-run during development (drops children first)
DROP TABLE IF EXISTS attempt_answers CASCADE;
DROP TABLE IF EXISTS quiz_attempts   CASCADE;
DROP TABLE IF EXISTS questions       CASCADE;
DROP TABLE IF EXISTS quizzes         CASCADE;
DROP TABLE IF EXISTS summaries       CASCADE;
DROP TABLE IF EXISTS document_pages  CASCADE;
DROP TABLE IF EXISTS documents       CASCADE;
DROP TABLE IF EXISTS study_tasks     CASCADE;
DROP TABLE IF EXISTS study_plans     CASCADE;
DROP TABLE IF EXISTS exams           CASCADE;
DROP TABLE IF EXISTS topics          CASCADE;
DROP TABLE IF EXISTS subjects        CASCADE;
DROP TABLE IF EXISTS users           CASCADE;

-- 1. users --------------------------------------------------------------
CREATE TABLE users (
    user_id        SERIAL PRIMARY KEY,
    full_name      VARCHAR(100)  NOT NULL,
    email          VARCHAR(150)  NOT NULL UNIQUE,
    password_hash  VARCHAR(255)  NOT NULL,
    role           VARCHAR(10)   NOT NULL DEFAULT 'student'
                   CHECK (role IN ('student', 'admin')),
    department     VARCHAR(100),
    semester       INT           CHECK (semester BETWEEN 1 AND 12),
    daily_hours    NUMERIC(3,1)  NOT NULL DEFAULT 3.0
                   CHECK (daily_hours > 0 AND daily_hours <= 16),
    preferred_time VARCHAR(20)   NOT NULL DEFAULT 'evening'
                   CHECK (preferred_time IN ('morning', 'afternoon', 'evening', 'night')),
    is_active      BOOLEAN       NOT NULL DEFAULT TRUE,
    created_at     TIMESTAMP     NOT NULL DEFAULT NOW()
);

-- 2. subjects -----------------------------------------------------------
CREATE TABLE subjects (
    subject_id SERIAL PRIMARY KEY,
    user_id    INT          NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    name       VARCHAR(100) NOT NULL,
    difficulty VARCHAR(10)  NOT NULL DEFAULT 'Medium'
               CHECK (difficulty IN ('Easy', 'Medium', 'Hard')),
    priority   INT          NOT NULL DEFAULT 3
               CHECK (priority BETWEEN 1 AND 5)
);

-- 3. topics -------------------------------------------------------------
CREATE TABLE topics (
    topic_id   SERIAL PRIMARY KEY,
    subject_id INT          NOT NULL REFERENCES subjects(subject_id) ON DELETE CASCADE,
    title      VARCHAR(150) NOT NULL,
    chapter_no INT          CHECK (chapter_no > 0),
    status     VARCHAR(10)  NOT NULL DEFAULT 'pending'
               CHECK (status IN ('pending', 'completed'))
);

-- 4. exams --------------------------------------------------------------
CREATE TABLE exams (
    exam_id    SERIAL PRIMARY KEY,
    subject_id INT          NOT NULL REFERENCES subjects(subject_id) ON DELETE CASCADE,
    title      VARCHAR(100) NOT NULL,
    exam_date  DATE         NOT NULL
);

-- 5. study_plans --------------------------------------------------------
CREATE TABLE study_plans (
    plan_id    SERIAL PRIMARY KEY,
    user_id    INT       NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    start_date DATE      NOT NULL,
    end_date   DATE      NOT NULL,
    version    INT       NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    CHECK (end_date >= start_date)
);

-- 6. study_tasks --------------------------------------------------------
CREATE TABLE study_tasks (
    task_id   SERIAL PRIMARY KEY,
    plan_id   INT         NOT NULL REFERENCES study_plans(plan_id) ON DELETE CASCADE,
    topic_id  INT         NOT NULL REFERENCES topics(topic_id) ON DELETE CASCADE,
    task_date DATE        NOT NULL,
    minutes   INT         NOT NULL CHECK (minutes > 0),
    task_type VARCHAR(10) NOT NULL DEFAULT 'study'
              CHECK (task_type IN ('study', 'revision')),
    status    VARCHAR(10) NOT NULL DEFAULT 'pending'
              CHECK (status IN ('pending', 'completed', 'missed'))
);

-- 7. documents ----------------------------------------------------------
CREATE TABLE documents (
    document_id SERIAL PRIMARY KEY,
    subject_id  INT          NOT NULL REFERENCES subjects(subject_id) ON DELETE CASCADE,
    file_name   VARCHAR(200) NOT NULL,
    file_path   VARCHAR(300) NOT NULL,
    page_count  INT          CHECK (page_count >= 0),
    uploaded_at TIMESTAMP    NOT NULL DEFAULT NOW()
);

-- 8. document_pages -----------------------------------------------------
CREATE TABLE document_pages (
    page_id     SERIAL PRIMARY KEY,
    document_id INT  NOT NULL REFERENCES documents(document_id) ON DELETE CASCADE,
    page_number INT  NOT NULL CHECK (page_number > 0),
    content     TEXT NOT NULL,
    UNIQUE (document_id, page_number)
);

-- 9. summaries ----------------------------------------------------------
CREATE TABLE summaries (
    summary_id   SERIAL PRIMARY KEY,
    document_id  INT         NOT NULL REFERENCES documents(document_id) ON DELETE CASCADE,
    page_range   VARCHAR(20) NOT NULL,
    summary_text TEXT        NOT NULL,
    key_points   JSONB,
    created_at   TIMESTAMP   NOT NULL DEFAULT NOW()
);

-- 10. quizzes -----------------------------------------------------------
CREATE TABLE quizzes (
    quiz_id     SERIAL PRIMARY KEY,
    document_id INT          NOT NULL REFERENCES documents(document_id) ON DELETE CASCADE,
    title       VARCHAR(150) NOT NULL,
    difficulty  VARCHAR(10)  NOT NULL DEFAULT 'Medium'
                CHECK (difficulty IN ('Easy', 'Medium', 'Hard')),
    created_at  TIMESTAMP    NOT NULL DEFAULT NOW()
);

-- 11. questions ---------------------------------------------------------
CREATE TABLE questions (
    question_id    SERIAL PRIMARY KEY,
    quiz_id        INT         NOT NULL REFERENCES quizzes(quiz_id) ON DELETE CASCADE,
    topic_id       INT         REFERENCES topics(topic_id) ON DELETE SET NULL,
    question_text  TEXT        NOT NULL,
    question_type  VARCHAR(10) NOT NULL
                   CHECK (question_type IN ('mcq', 'short', 'true_false')),
    options        JSONB,
    correct_answer TEXT        NOT NULL,
    explanation    TEXT,
    source_page    INT
);

-- 12. quiz_attempts -----------------------------------------------------
CREATE TABLE quiz_attempts (
    attempt_id SERIAL PRIMARY KEY,
    quiz_id    INT       NOT NULL REFERENCES quizzes(quiz_id) ON DELETE CASCADE,
    user_id    INT       NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    score      INT       NOT NULL CHECK (score >= 0),
    total      INT       NOT NULL CHECK (total > 0),
    taken_at   TIMESTAMP NOT NULL DEFAULT NOW(),
    CHECK (score <= total)
);

-- 13. attempt_answers ---------------------------------------------------
CREATE TABLE attempt_answers (
    answer_id    SERIAL PRIMARY KEY,
    attempt_id   INT     NOT NULL REFERENCES quiz_attempts(attempt_id) ON DELETE CASCADE,
    question_id  INT     NOT NULL REFERENCES questions(question_id) ON DELETE CASCADE,
    given_answer TEXT,
    is_correct   BOOLEAN NOT NULL DEFAULT FALSE
);

-- Indexes (from System Design section 4.4) --------------------------------
CREATE INDEX idx_tasks_plan_date     ON study_tasks (plan_id, task_date);
CREATE INDEX idx_tasks_status        ON study_tasks (status);
CREATE INDEX idx_documents_subject   ON documents (subject_id);
CREATE INDEX idx_questions_topic     ON questions (topic_id);
CREATE INDEX idx_attempts_user_time  ON quiz_attempts (user_id, taken_at);
CREATE INDEX idx_answers_question    ON attempt_answers (question_id);

-- Helpful extra indexes for ownership lookups
CREATE INDEX idx_subjects_user       ON subjects (user_id);
CREATE INDEX idx_topics_subject      ON topics (subject_id);
CREATE INDEX idx_plans_user          ON study_plans (user_id);

-- ---------------------------------------------------------------------
-- OPTIONAL: SRS FR-06 mentions "university" in the profile, but the ER
-- diagram has no such column. If the team agrees, run:
-- ALTER TABLE users ADD COLUMN university VARCHAR(100);
-- ---------------------------------------------------------------------
