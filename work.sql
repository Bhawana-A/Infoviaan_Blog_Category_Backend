
-- create database
create database infoviaan;

use infoviaan;

--create category table
CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    icon_class VARCHAR(50) -- UI par icon dikhane ke liye (e.g., 'fa-java')
);


drop table blog;


-- create blog table 
CREATE TABLE Blog (
    blog_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    summary TEXT,
    content LONGTEXT NOT NULL, -- Detailed article ke liye
    difficulty_level ENUM('Beginner', 'Intermediate', 'Advanced') DEFAULT 'Beginner',
    read_time INT, -- Minutes mein
    thumbnail_url VARCHAR(255), -- Image ka path ya link
    categoryId INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

	-- Dummy data for Category table -

INSERT INTO category(name,description,icon_class)
VALUES

('Backend',
 'Backend Development',
 'fas fa-server'),

('Frontend',
 'Frontend Development',
 'fas fa-palette'),

('Mobile',
 'Android Development',
 'fas fa-mobile-alt');

-- ('Database',
--  'Database Learning',
--  'fas fa-database'),

-- ('AI/ML',
--  'Artificial Intelligence',
--  'fas fa-brain');

 
-- Insert dummy data for Blog Table

INSERT INTO Blog 
(title, summary, content, difficulty_level, read_time, thumbnail_url, categoryId)
VALUES

(
'HTML5 Basics for Beginners',

'Learn the fundamentals of HTML5 including tags, structure, forms, and semantic elements.',

'HTML5 is the standard markup language used for creating webpages. In this tutorial, you will learn about headings, paragraphs, lists, forms, tables, semantic tags, multimedia elements, and page structure. HTML works together with CSS and JavaScript to build responsive websites.',

'Beginner',

8,

'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?q=80&w=1200&auto=format&fit=crop',

2
)



