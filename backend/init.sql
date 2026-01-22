-- Okurmen Test Platform Database Schema

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20) UNIQUE NOT NULL,
    age INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Admins table
CREATE TABLE IF NOT EXISTS admins (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Questions table
CREATE TABLE IF NOT EXISTS questions (
    id SERIAL PRIMARY KEY,
    level VARCHAR(20) NOT NULL CHECK (level IN ('easy', 'medium')),
    type VARCHAR(20) NOT NULL DEFAULT 'logic',
    question_ru TEXT NOT NULL,
    question_kg TEXT NOT NULL,
    options_ru JSONB,
    options_kg JSONB,
    correct_answer VARCHAR(255) NOT NULL,
    image_file BYTEA,
    image_filename VARCHAR(255),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Results table
CREATE TABLE IF NOT EXISTS results (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    level VARCHAR(20) NOT NULL CHECK (level IN ('easy', 'medium')),
    score INTEGER NOT NULL DEFAULT 0,
    percentage INTEGER NOT NULL DEFAULT 0,
    color_level VARCHAR(20) CHECK (color_level IN ('weak', 'medium', 'high')),
    answers JSONB,
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Test settings table
CREATE TABLE IF NOT EXISTS test_settings (
    level VARCHAR(20) PRIMARY KEY CHECK (level IN ('easy', 'medium')),
    time_minutes INTEGER NOT NULL DEFAULT 20,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert default test settings
INSERT INTO test_settings (level, time_minutes) 
VALUES ('easy', 20), ('medium', 20)
ON CONFLICT (level) DO NOTHING;

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_users_phone ON users(phone_number);
CREATE INDEX IF NOT EXISTS idx_questions_level ON questions(level);
CREATE INDEX IF NOT EXISTS idx_questions_active ON questions(is_active);
CREATE INDEX IF NOT EXISTS idx_results_user_id ON results(user_id);
CREATE INDEX IF NOT EXISTS idx_results_level ON results(level);
CREATE INDEX IF NOT EXISTS idx_results_completed_at ON results(completed_at);

-- Note: Admin user should be created using create-admin.js script
-- Run: node create-admin.js
-- Default credentials: admin@okurmen.kg / admin123

