-- ============================================================
--  Netrokona District Quiz  -  Database Schema & Seed Data
--  Covers: Netrokona Sadar, Durgapur, Kalmakanda, Kendua,
--          Barhatta, Atpara, Purbadhala, Madan, Mohanganj,
--          Khaliajuri
--  Topics: Geography, Main Crops, Educational Institutions
-- ============================================================

CREATE DATABASE IF NOT EXISTS netrokona_quiz_db;
USE netrokona_quiz_db;

-- ------------------------------------------------------------
-- Table: questions
-- ------------------------------------------------------------
DROP TABLE IF EXISTS questions;
CREATE TABLE questions (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    question_text VARCHAR(500) NOT NULL,
    option_a      VARCHAR(200) NOT NULL,
    option_b      VARCHAR(200) NOT NULL,
    option_c      VARCHAR(200) NOT NULL,
    option_d      VARCHAR(200) NOT NULL,
    correct_option CHAR(1) NOT NULL,   -- 'A', 'B', 'C', or 'D'
    category      VARCHAR(50) NOT NULL -- 'Geography', 'Crops', 'Education'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Table: results  (name + score saved after each quiz attempt)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS results;
CREATE TABLE results (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    player_name   VARCHAR(100) NOT NULL,
    score         INT NOT NULL,
    total_questions INT NOT NULL DEFAULT 10,
    attempt_time  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Seed: 10 MCQs on Netrokona District
-- (facts sourced from Banglapedia / Wikipedia)
-- ------------------------------------------------------------
INSERT INTO questions
(question_text, option_a, option_b, option_c, option_d, correct_option, category) VALUES

('How many upazilas does Netrokona district consist of?',
 '8', '9', '10', '12', 'C', 'Geography'),

('Netrokona district is part of which administrative division of Bangladesh?',
 'Sylhet', 'Rajshahi', 'Mymensingh', 'Rangpur', 'C', 'Geography'),

('Which Indian state lies along the northern border of Netrokona district?',
 'Tripura', 'Assam', 'Meghalaya', 'Mizoram', 'C', 'Geography'),

('Which upazila of Netrokona, also called "Susang Durgapur," is known for its white clay hills and the Someshwari river?',
 'Kendua', 'Durgapur', 'Barhatta', 'Atpara', 'B', 'Geography'),

('Netrokona was elevated from a sub-division to a full district in which year?',
 '1971', '1978', '1984', '1990', 'C', 'Geography'),

('Netrokona is popularly known by which nickname because of its very high rice production?',
 '"Rice bowl of Bengal"', '"Grain bowl of the country"', '"Golden granary"', '"Land of paddy"', 'B', 'Crops'),

('Along with paddy, jute, wheat and mustard, which of these is also a main crop of Durgapur upazila?',
 'Tea', 'Peanut', 'Coffee', 'Rubber', 'B', 'Crops'),

('Netrokona''s cropping pattern follows a 3-crop combination of aman and aus with which other paddy variety?',
 'Boro', 'Basmati', 'Ghigoj', 'Kalijira', 'A', 'Crops'),

('Netrokona Government College, the district''s leading higher-education institution, was established in which year?',
 '1938', '1949', '1962', '1971', 'B', 'Education'),

('Netrokona Datta High School, one of the oldest schools in Netrokona Sadar, was founded in which year?',
 '1889', '1901', '1914', '1925', 'A', 'Education');
