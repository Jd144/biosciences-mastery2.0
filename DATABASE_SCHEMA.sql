-- ============================================================================
-- BioSciences Mastery Platform v2.0 - PostgreSQL Database Schema
-- ============================================================================

-- ============================================================================
-- USERS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email VARCHAR(255) UNIQUE NOT NULL,
  phone VARCHAR(15),
  name VARCHAR(255) NOT NULL,
  account_type VARCHAR(20) DEFAULT 'FREE' CHECK (account_type IN ('FREE', 'PRO')),
  profile_image TEXT,
  language VARCHAR(10) DEFAULT 'en',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP WITH TIME ZONE,
  ip_address VARCHAR(45),
  is_banned BOOLEAN DEFAULT FALSE,
  ban_reason TEXT,
  INDEX idx_users_email (email),
  INDEX idx_users_account_type (account_type)
);

-- ============================================================================
-- EXAMS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS exams (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(100) UNIQUE NOT NULL,
  description TEXT,
  no_of_subjects INT DEFAULT 0,
  icon TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_exams_name (name)
);

-- ============================================================================
-- SUBJECTS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS subjects (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  exam_id UUID NOT NULL,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  icon TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE,
  INDEX idx_subjects_exam_id (exam_id),
  INDEX idx_subjects_name (name)
);

-- ============================================================================
-- TOPICS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS topics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  subject_id UUID NOT NULL,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('Beginner', 'Intermediate', 'Advanced')),
  order_index INT DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE,
  INDEX idx_topics_subject_id (subject_id),
  INDEX idx_topics_difficulty (difficulty_level)
);

-- ============================================================================
-- NOTES TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS notes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL,
  type VARCHAR(50) CHECK (type IN ('SHORT', 'DETAILED', 'REVISION')),
  content TEXT NOT NULL,
  language VARCHAR(10) DEFAULT 'en',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE,
  INDEX idx_notes_topic_id (topic_id),
  INDEX idx_notes_type (type)
);

-- ============================================================================
-- FLOWCHARTS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS flowcharts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL,
  mermaid_code TEXT NOT NULL,
  description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE,
  INDEX idx_flowcharts_topic_id (topic_id)
);

-- ============================================================================
-- TABLES TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS tables (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL,
  table_html TEXT NOT NULL,
  description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE,
  INDEX idx_tables_topic_id (topic_id)
);

-- ============================================================================
-- DIAGRAMS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS diagrams (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL,
  image_url TEXT NOT NULL,
  description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE,
  INDEX idx_diagrams_topic_id (topic_id)
);

-- ============================================================================
-- VIDEOS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS videos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL,
  video_url TEXT NOT NULL,
  thumbnail_url TEXT,
  transcript TEXT,
  language VARCHAR(10) DEFAULT 'en',
  duration INT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE,
  INDEX idx_videos_topic_id (topic_id)
);

-- ============================================================================
-- PREVIOUS YEAR QUESTIONS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS pyqs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL,
  exam_name VARCHAR(100) NOT NULL,
  year INT NOT NULL,
  question_text TEXT NOT NULL,
  options TEXT[] NOT NULL,
  correct_answer VARCHAR(10) NOT NULL,
  explanation TEXT,
  difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('Easy', 'Medium', 'Hard')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE,
  INDEX idx_pyqs_topic_id (topic_id),
  INDEX idx_pyqs_exam_year (exam_name, year)
);

-- ============================================================================
-- QUIZ SETS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS quiz_sets (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL,
  name VARCHAR(255) DEFAULT 'Quiz Set',
  set_number INT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE,
  INDEX idx_quiz_sets_topic_id (topic_id)
);

-- ============================================================================
-- QUIZ QUESTIONS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS quiz_questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  quiz_set_id UUID NOT NULL,
  question_text TEXT NOT NULL,
  options TEXT[] NOT NULL,
  correct_answer VARCHAR(10) NOT NULL,
  explanation TEXT,
  difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('Easy', 'Medium', 'Hard')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (quiz_set_id) REFERENCES quiz_sets(id) ON DELETE CASCADE,
  INDEX idx_quiz_questions_quiz_set_id (quiz_set_id)
);

-- ============================================================================
-- QUIZ ATTEMPTS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS quiz_attempts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL,
  quiz_set_id UUID NOT NULL,
  score INT NOT NULL,
  answers JSONB NOT NULL,
  time_taken INT,
  started_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  completed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (quiz_set_id) REFERENCES quiz_sets(id) ON DELETE CASCADE,
  INDEX idx_quiz_attempts_user_id (user_id),
  INDEX idx_quiz_attempts_quiz_set_id (quiz_set_id)
);

-- ============================================================================
-- MOCK TESTS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS mock_tests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  exam_id UUID NOT NULL,
  name VARCHAR(255) NOT NULL,
  no_of_questions INT NOT NULL,
  time_limit INT NOT NULL,
  passing_score INT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE,
  INDEX idx_mock_tests_exam_id (exam_id)
);

-- ============================================================================
-- MOCK TEST QUESTIONS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS mock_test_questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  mock_test_id UUID NOT NULL,
  topic_id UUID,
  question_text TEXT NOT NULL,
  options TEXT[] NOT NULL,
  correct_answer VARCHAR(10) NOT NULL,
  explanation TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (mock_test_id) REFERENCES mock_tests(id) ON DELETE CASCADE,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE SET NULL,
  INDEX idx_mock_test_questions_mock_test_id (mock_test_id)
);

-- ============================================================================
-- MOCK TEST ATTEMPTS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS mock_test_attempts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL,
  mock_test_id UUID NOT NULL,
  score INT NOT NULL,
  answers JSONB NOT NULL,
  time_taken INT,
  started_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  completed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  weak_areas TEXT[] DEFAULT ARRAY[]::TEXT[],
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (mock_test_id) REFERENCES mock_tests(id) ON DELETE CASCADE,
  INDEX idx_mock_test_attempts_user_id (user_id),
  INDEX idx_mock_test_attempts_mock_test_id (mock_test_id)
);

-- ============================================================================
-- USER ENTITLEMENTS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS user_entitlements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL UNIQUE,
  entitlement_type VARCHAR(50) CHECK (entitlement_type IN ('FREE', 'FULL_COURSE', 'SINGLE_EXAM', 'MONTHLY', 'QUARTERLY')),
  exam_ids UUID[] DEFAULT ARRAY[]::UUID[],
  valid_from TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  valid_until TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  INDEX idx_user_entitlements_user_id (user_id),
  INDEX idx_user_entitlements_valid_until (valid_until)
);

-- ============================================================================
-- ORDERS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS orders (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL,
  plan_id VARCHAR(100) NOT NULL,
  amount INT NOT NULL,
  coupon_id UUID,
  payment_method VARCHAR(50),
  razorpay_order_id VARCHAR(100) UNIQUE,
  status VARCHAR(20) DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'PAID', 'FAILED', 'REFUNDED')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  INDEX idx_orders_user_id (user_id),
  INDEX idx_orders_razorpay_order_id (razorpay_order_id),
  INDEX idx_orders_status (status)
);

-- ============================================================================
-- PAYMENT HISTORY TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS payment_history (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id UUID NOT NULL,
  razorpay_payment_id VARCHAR(100) UNIQUE,
  amount INT NOT NULL,
  status VARCHAR(20) DEFAULT 'PENDING',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  INDEX idx_payment_history_order_id (order_id)
);

-- ============================================================================
-- COUPONS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS coupons (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  code VARCHAR(50) UNIQUE NOT NULL,
  discount_type VARCHAR(20) CHECK (discount_type IN ('PERCENTAGE', 'FLAT')),
  discount_value INT NOT NULL,
  max_discount INT,
  valid_from TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  valid_until TIMESTAMP WITH TIME ZONE,
  usage_limit INT,
  used_count INT DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  created_by_admin UUID,
  INDEX idx_coupons_code (code),
  INDEX idx_coupons_valid_until (valid_until)
);

-- ============================================================================
-- ADMIN LOGS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS admin_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  admin_id UUID NOT NULL,
  action_type VARCHAR(100) NOT NULL,
  action_details JSONB,
  target_user_id UUID,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (admin_id) REFERENCES users(id) ON DELETE SET NULL,
  FOREIGN KEY (target_user_id) REFERENCES users(id) ON DELETE SET NULL,
  INDEX idx_admin_logs_admin_id (admin_id),
  INDEX idx_admin_logs_created_at (created_at)
);

-- ============================================================================
-- AI REQUESTS TRACKING TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS ai_requests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL,
  request_type VARCHAR(100) NOT NULL,
  tokens_used INT,
  response TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  INDEX idx_ai_requests_user_id (user_id),
  INDEX idx_ai_requests_created_at (created_at)
);

-- ============================================================================
-- ADMIN ALLOWLIST TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS admin_allowlist (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID UNIQUE,
  email VARCHAR(255) UNIQUE,
  uuid VARCHAR(36) UNIQUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  INDEX idx_admin_allowlist_email (email)
);

-- ============================================================================
-- INDEXES FOR PERFORMANCE
-- ============================================================================
CREATE INDEX idx_topics_subject_id_name ON topics(subject_id, name);
CREATE INDEX idx_quiz_attempts_completed_at ON quiz_attempts(completed_at);
CREATE INDEX idx_mock_test_attempts_completed_at ON mock_test_attempts(completed_at);

-- ============================================================================
-- SAMPLE DATA (Optional - Remove in production)
-- ============================================================================

-- Insert sample exams
INSERT INTO exams (name, description, no_of_subjects, icon) VALUES
  ('GAT-B', 'Graduate Aptitude Test - Biotechnology', 10, '📚'),
  ('GATE', 'Graduate Aptitude Test in Engineering - Biotechnology', 10, '🎓'),
  ('JAM', 'Joint Admission Test - Biotechnology', 8, '✅'),
  ('NET', 'CSIR-NET - National Eligibility Test', 12, '🏆'),
  ('PhD Entrance', 'PhD Entrance Exams for various universities', 10, '🎯')
ON CONFLICT DO NOTHING;

-- Insert sample subjects for GAT-B
INSERT INTO subjects (exam_id, name, description, icon) VALUES
  (
    (SELECT id FROM exams WHERE name = 'GAT-B' LIMIT 1),
    'Molecular Biology',
    'Study of molecular mechanisms of biological activity',
    '🧬'
  ),
  (
    (SELECT id FROM exams WHERE name = 'GAT-B' LIMIT 1),
    'Cell Biology',
    'Study of cellular structures and functions',
    '📦'
  ),
  (
    (SELECT id FROM exams WHERE name = 'GAT-B' LIMIT 1),
    'Genetics',
    'Heredity and genetic variation',
    '🔀'
  ),
  (
    (SELECT id FROM exams WHERE name = 'GAT-B' LIMIT 1),
    'Biochemistry',
    'Chemical processes within living organisms',
    '⚗️'
  ),
  (
    (SELECT id FROM exams WHERE name = 'GAT-B' LIMIT 1),
    'Microbiology',
    'Study of microscopic organisms',
    '🦠'
  )
ON CONFLICT DO NOTHING;
