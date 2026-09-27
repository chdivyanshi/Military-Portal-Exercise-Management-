-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    enabled BOOLEAN NOT NULL DEFAULT TRUE,
    role VARCHAR(20) NOT NULL DEFAULT 'ROLE_USER'
);

-- Create exercise configurations table
CREATE TABLE IF NOT EXISTS exercise_configs (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    duration INTEGER,
    type VARCHAR(100),
    max_participants INTEGER,
    difficulty VARCHAR(50),
    description TEXT,
    created_by VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create player configurations table
CREATE TABLE IF NOT EXISTS player_configs (
    id SERIAL PRIMARY KEY,
    player_name VARCHAR(100) NOT NULL,
    rank VARCHAR(50),
    unit VARCHAR(100),
    specialization VARCHAR(100),
    years_of_service INTEGER,
    health_status VARCHAR(50),
    fitness_level VARCHAR(50),
    special_skills TEXT,
    created_by VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create game configurations table
CREATE TABLE IF NOT EXISTS game_configs (
    id SERIAL PRIMARY KEY,
    game_name VARCHAR(100) NOT NULL,
    game_type VARCHAR(50) NOT NULL,
    scenario TEXT NOT NULL,
    max_players INTEGER NOT NULL,
    difficulty_level INTEGER NOT NULL,
    duration NUMERIC(4,1),  -- allows 0.5, 1.0, 2.5, etc.
    created_by VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create player group configurations table
CREATE TABLE IF NOT EXISTS player_group_configs (
    id SERIAL PRIMARY KEY,
    group_name VARCHAR(100) NOT NULL,
    group_size INTEGER,
    leader VARCHAR(100),
    mission_type VARCHAR(100),
    operational_area VARCHAR(150),
    equipment TEXT,
    created_by VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create status_review table
CREATE TABLE IF NOT EXISTS status_review (
    id SERIAL PRIMARY KEY,
    reporting_officer VARCHAR(100) NOT NULL,
    report_date TIMESTAMP NOT NULL,
    status_category VARCHAR(50) NOT NULL,
    overall_status VARCHAR(20) NOT NULL,
    priority VARCHAR(20) NOT NULL,
    detailed_report TEXT NOT NULL,
    recommendations TEXT,
    created_by VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
