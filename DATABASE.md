# Database Documentation - BioSciences Mastery Platform v2.0

## Overview

This document describes the PostgreSQL database schema for the BioSciences Mastery Platform.

---

## Core Tables

### 1. Users Table

Stores user account information and authentication details.

```sql
CREATE TABLE users (
  id UUID PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone VARCHAR(15),
  name VARCHAR(255) NOT NULL,
  account_type VARCHAR(20) DEFAULT 'FREE',
  profile_image TEXT,
  language VARCHAR(10) DEFAULT 'en',
  created_at TIMESTAMP,
  updated_at TIMESTAMP,
  last_login TIMESTAMP,
  ip_address VARCHAR(45),
  is_banned BOOLEAN DEFAULT FALSE,
  ban_reason TEXT
);
```

**Fields:**
- `id` - Unique user identifier (UUID)
- `email` - User email address (unique)
- `phone` - Contact phone number
- `name` - User's full name
- `account_type` - FREE or PRO tier
- `profile_image` - Profile picture URL
- `language` - Preferred language (en, hi, mr, etc.)
- `is_banned` - Account ban status

---

### 2. Exams Table

Stores information about available exams.

```sql
CREATE TABLE exams (
  id UUID PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  description TEXT,
  no_of_subjects INT,
  icon TEXT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

**Sample Data:**
- GAT-B - Graduate Aptitude Test (Biotechnology)
- GATE - Biotechnology
- JAM - Joint Admission Test
- NET - CSIR-NET
- PhD Entrance

---

### 3. Subjects Table

Stores subjects within each exam.

```sql
CREATE TABLE subjects (
  id UUID PRIMARY KEY,
  exam_id UUID FOREIGN KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  icon TEXT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

**Sample Subjects for GAT-B:**
- Molecular Biology
- Cell Biology
- Genetics
- Biochemistry
- Microbiology
- Immunology
- Plant Physiology
- Animal Physiology
- Ecology & Evolution
- Biostatistics

---

### 4. Topics Table

Stores individual topics within subjects.

```sql
CREATE TABLE topics (
  id UUID PRIMARY KEY,
  subject_id UUID FOREIGN KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  difficulty_level VARCHAR(20),
  order_index INT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

**Example Topics:**
- Under Molecular Biology:
  - DNA Structure
  - DNA Replication
  - Transcription
  - Translation
  - Gene Regulation

---

## Study Materials Tables

### 5. Notes Table

Stores study notes in different formats.

```sql
CREATE TABLE notes (
  id UUID PRIMARY KEY,
  topic_id UUID FOREIGN KEY,
  type VARCHAR(50), -- SHORT, DETAILED, REVISION
  content TEXT,
  language VARCHAR(10),
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 6. Flowcharts Table

Stores Mermaid diagram flowcharts.

```sql
CREATE TABLE flowcharts (
  id UUID PRIMARY KEY,
  topic_id UUID FOREIGN KEY,
  mermaid_code TEXT,
  description TEXT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 7. Tables Table

Stores comparison and reference tables.

```sql
CREATE TABLE tables (
  id UUID PRIMARY KEY,
  topic_id UUID FOREIGN KEY,
  table_html TEXT,
  description TEXT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 8. Diagrams Table

Stores scientific diagrams and illustrations.

```sql
CREATE TABLE diagrams (
  id UUID PRIMARY KEY,
  topic_id UUID FOREIGN KEY,
  image_url TEXT,
  description TEXT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 9. Videos Table

Stores video content and transcripts.

```sql
CREATE TABLE videos (
  id UUID PRIMARY KEY,
  topic_id UUID FOREIGN KEY,
  video_url TEXT,
  thumbnail_url TEXT,
  transcript TEXT,
  language VARCHAR(10),
  duration INT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

## Assessment Tables

### 10. Previous Year Questions (PYQs)

Stores actual questions from past exams.

```sql
CREATE TABLE pyqs (
  id UUID PRIMARY KEY,
  topic_id UUID FOREIGN KEY,
  exam_name VARCHAR(100),
  year INT,
  question_text TEXT,
  options TEXT[],
  correct_answer VARCHAR(10),
  explanation TEXT,
  difficulty_level VARCHAR(20),
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 11. Quiz Sets Table

Groups quiz questions by topic.

```sql
CREATE TABLE quiz_sets (
  id UUID PRIMARY KEY,
  topic_id UUID FOREIGN KEY,
  name VARCHAR(255),
  set_number INT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 12. Quiz Questions Table

Individual quiz questions.

```sql
CREATE TABLE quiz_questions (
  id UUID PRIMARY KEY,
  quiz_set_id UUID FOREIGN KEY,
  question_text TEXT,
  options TEXT[],
  correct_answer VARCHAR(10),
  explanation TEXT,
  difficulty_level VARCHAR(20),
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 13. Quiz Attempts Table

Tracks user quiz submissions.

```sql
CREATE TABLE quiz_attempts (
  id UUID PRIMARY KEY,
  user_id UUID FOREIGN KEY,
  quiz_set_id UUID FOREIGN KEY,
  score INT,
  answers JSONB,
  time_taken INT,
  started_at TIMESTAMP,
  completed_at TIMESTAMP
);
```

**Sample Data Format:**
```json
{
  "q1": "A",
  "q2": "B",
  "q3": "C",
  "q4": "D",
  "q5": "A"
}
```

---

### 14. Mock Tests Table

Full-length exam simulations.

```sql
CREATE TABLE mock_tests (
  id UUID PRIMARY KEY,
  exam_id UUID FOREIGN KEY,
  name VARCHAR(255),
  no_of_questions INT,
  time_limit INT,
  passing_score INT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 15. Mock Test Questions Table

Questions in mock tests.

```sql
CREATE TABLE mock_test_questions (
  id UUID PRIMARY KEY,
  mock_test_id UUID FOREIGN KEY,
  topic_id UUID FOREIGN KEY,
  question_text TEXT,
  options TEXT[],
  correct_answer VARCHAR(10),
  explanation TEXT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 16. Mock Test Attempts Table

Tracks user mock test submissions.

```sql
CREATE TABLE mock_test_attempts (
  id UUID PRIMARY KEY,
  user_id UUID FOREIGN KEY,
  mock_test_id UUID FOREIGN KEY,
  score INT,
  answers JSONB,
  time_taken INT,
  started_at TIMESTAMP,
  completed_at TIMESTAMP,
  weak_areas TEXT[]
);
```

---

## Entitlement & Payment Tables

### 17. User Entitlements Table

Tracks which exams/courses a user has access to.

```sql
CREATE TABLE user_entitlements (
  id UUID PRIMARY KEY,
  user_id UUID FOREIGN KEY UNIQUE,
  entitlement_type VARCHAR(50), -- FREE, FULL_COURSE, SINGLE_EXAM, MONTHLY, QUARTERLY
  exam_ids UUID[],
  valid_from TIMESTAMP,
  valid_until TIMESTAMP,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 18. Orders Table

Tracks all purchase orders.

```sql
CREATE TABLE orders (
  id UUID PRIMARY KEY,
  user_id UUID FOREIGN KEY,
  plan_id VARCHAR(100),
  amount INT,
  coupon_id UUID FOREIGN KEY,
  payment_method VARCHAR(50),
  razorpay_order_id VARCHAR(100),
  status VARCHAR(20), -- PENDING, PAID, FAILED, REFUNDED
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
```

---

### 19. Payment History Table

Detailed payment transaction records.

```sql
CREATE TABLE payment_history (
  id UUID PRIMARY KEY,
  order_id UUID FOREIGN KEY,
  razorpay_payment_id VARCHAR(100),
  amount INT,
  status VARCHAR(20),
  created_at TIMESTAMP
);
```

---

### 20. Coupons Table

Discount coupons management.

```sql
CREATE TABLE coupons (
  id UUID PRIMARY KEY,
  code VARCHAR(50) UNIQUE,
  discount_type VARCHAR(20), -- PERCENTAGE, FLAT
  discount_value INT,
  max_discount INT,
  valid_from TIMESTAMP,
  valid_until TIMESTAMP,
  usage_limit INT,
  used_count INT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP,
  created_by_admin UUID FOREIGN KEY
);
```

---

## Admin & Logging Tables

### 21. Admin Logs Table

Tracks all admin actions.

```sql
CREATE TABLE admin_logs (
  id UUID PRIMARY KEY,
  admin_id UUID FOREIGN KEY,
  action_type VARCHAR(100),
  action_details JSONB,
  target_user_id UUID FOREIGN KEY,
  created_at TIMESTAMP
);
```

---

### 22. AI Requests Table

Tracks AI API usage.

```sql
CREATE TABLE ai_requests (
  id UUID PRIMARY KEY,
  user_id UUID FOREIGN KEY,
  request_type VARCHAR(100), -- doubt_solver, notes_generator, video_summarizer
  tokens_used INT,
  response TEXT,
  created_at TIMESTAMP
);
```

---

### 23. Admin Allowlist Table

Whitelist of admin users.

```sql
CREATE TABLE admin_allowlist (
  id UUID PRIMARY KEY,
  user_id UUID FOREIGN KEY UNIQUE,
  email VARCHAR(255) UNIQUE,
  uuid VARCHAR(36) UNIQUE,
  created_at TIMESTAMP
);
```

---

## Relationships Diagram

```
users (1) ─── (N) quiz_attempts
users (1) ─── (N) mock_test_attempts
users (1) ─── (N) orders
users (1) ─── (1) user_entitlements
users (1) ─── (N) ai_requests

exams (1) ─── (N) subjects
exams (1) ─── (N) mock_tests

subjects (1) ─── (N) topics

topics (1) ─── (N) notes
topics (1) ─── (N) flowcharts
topics (1) ─── (N) tables
topics (1) ─── (N) diagrams
topics (1) ─── (N) videos
topics (1) ─── (N) pyqs
topics (1) ─── (N) quiz_sets
topics (1) ─── (N) mock_test_questions

quiz_sets (1) ─── (N) quiz_questions
quiz_sets (1) ─── (N) quiz_attempts

mock_tests (1) ─── (N) mock_test_questions
mock_tests (1) ─── (N) mock_test_attempts

orders (1) ─── (N) payment_history
coupons (1) ─── (N) orders
```

---

## Indexes for Performance

```sql
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_account_type ON users(account_type);
CREATE INDEX idx_subjects_exam_id ON subjects(exam_id);
CREATE INDEX idx_topics_subject_id ON topics(subject_id);
CREATE INDEX idx_quiz_attempts_user_id ON quiz_attempts(user_id);
CREATE INDEX idx_mock_test_attempts_user_id ON mock_test_attempts(user_id);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
```

---

## Data Types Reference

| Type | Use Case |
|------|----------|
| `UUID` | Primary keys and foreign keys |
| `VARCHAR(n)` | Text with max length |
| `TEXT` | Long text content |
| `INT` | Numbers (scores, counts) |
| `TIMESTAMP` | Date and time |
| `BOOLEAN` | True/False values |
| `JSONB` | Complex nested data |
| `TEXT[]` | Arrays of text (options) |
| `UUID[]` | Arrays of UUIDs (exam_ids) |

---

## Common Queries

### Get user's progress
```sql
SELECT 
  COUNT(DISTINCT qta.quiz_set_id) as quizzes_completed,
  AVG(qta.score) as avg_quiz_score,
  COUNT(DISTINCT mta.mock_test_id) as mock_tests_completed,
  AVG(mta.score) as avg_mock_score
FROM users u
LEFT JOIN quiz_attempts qta ON u.id = qta.user_id
LEFT JOIN mock_test_attempts mta ON u.id = mta.user_id
WHERE u.id = ?;
```

### Get weak areas
```sql
SELECT 
  t.name as topic,
  AVG(qta.score) as avg_score
FROM quiz_attempts qta
JOIN quiz_questions qq ON qta.quiz_set_id = qq.quiz_set_id
JOIN topics t ON qq.topic_id = t.id
WHERE qta.user_id = ?
GROUP BY t.id, t.name
ORDER BY avg_score ASC
LIMIT 5;
```

### Get revenue
```sql
SELECT 
  DATE(created_at) as date,
  SUM(amount) as total_revenue,
  COUNT(DISTINCT user_id) as unique_orders
FROM orders
WHERE status = 'PAID'
GROUP BY DATE(created_at)
ORDER BY date DESC;
```

---

## Maintenance

### Regular Backups
Supabase automatically backs up your data daily.

### Query Optimization
Monitor slow queries using Supabase dashboard.

### Cleanup
Remove old test records periodically:
```sql
DELETE FROM quiz_attempts 
WHERE created_at < NOW() - INTERVAL '6 months';
```

---

## Support

For database-related issues, check:
1. Supabase documentation
2. PostgreSQL documentation
3. Open an issue on GitHub

---

**Last Updated:** May 30, 2026
