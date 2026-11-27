CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    email VARCHAR(100) UNIQUE,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT NOW(),
    bio TEXT,
    profile_picture TEXT
);

CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
    content TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE comments (
    comment_id SERIAL PRIMARY KEY,
    post_id INT REFERENCES posts(post_id) ON DELETE CASCADE,
    user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE likes (
    like_id SERIAL PRIMARY KEY,
    post_id INT REFERENCES posts(post_id) ON DELETE CASCADE,
    user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO users (username, email, full_name) VALUES
('faith', 'faith@gmail.com', 'faith Maina'),
('allanx', 'allanx@gmail.com', 'allan xiaomi'),
('ryan', 'ryan@gmail.com', 'ryan mwangi'),
('amanda', 'amanda@gmail.com', 'amanda stella'),
('angela', 'angela@gmail.com', 'angela lawe');

INSERT INTO posts (user_id, content) VALUES
(1, 'Hello everyone!'),
(2, 'Today is a great day.'),
(3, 'I am learning PostgreSQL.'),
(4, 'This is my first post.'),
(5, 'I like programming.'),
(1, 'I am working on my project.'),
(2, 'PostgreSQL is interesting.'),
(3, 'Have a nice day!');


INSERT INTO comments (post_id, user_id, comment_text) VALUES
(1, 2, 'Nice post!'),
(1, 3, 'I like this.'),
(2, 1, 'That is good.'),
(2, 4, 'I agree.'),
(3, 5, 'Good job.'),
(4, 1, 'Welcome!'),
(5, 2, 'Nice work.'),
(6, 3, 'Looks good.'),
(7, 4, 'Very interesting.'),
(8, 5, 'Have a good day too.');

INSERT INTO likes (post_id, user_id) VALUES
(1, 2), (1, 3), (2, 1), (2, 4), (3, 5),
(4, 2), (5, 1), (6, 4), (7, 3), (8, 5);

SELECT * FROM users;
SELECT * FROM posts;
SELECT * FROM posts WHERE user_id = 1;
SELECT * FROM users WHERE username LIKE 'a%';
SELECT * FROM posts WHERE created_at > '2026-02-03' ORDER BY created_at DESC;
SELECT COUNT(*) AS total_users FROM users;

SELECT p.content, u.username
FROM posts p JOIN users u ON p.user_id = u.user_id;

SELECT p.content, COUNT(l.like_id) AS likes
FROM posts p LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content;

UPDATE users SET full_name = 'faith maina' WHERE user_id = 1;
UPDATE posts SET content = 'I am working on my PostgreSQL project.' WHERE post_id = 1;
DELETE FROM comments WHERE comment_id = 10;
DELETE FROM posts WHERE post_id = 8;

CREATE INDEX posts_user_id_index ON posts(user_id);

SELECT u.username, COUNT(p.post_id) AS total_posts
FROM users u LEFT JOIN posts p ON u.user_id = p.user_id
GROUP BY u.username;

SELECT p.content, u.username, COUNT(l.like_id) AS total_likes
FROM posts p
JOIN users u ON p.user_id = u.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content, u.username
ORDER BY total_likes DESC LIMIT 5;

SELECT u.username
FROM users u LEFT JOIN posts p ON u.user_id = p.user_id
WHERE p.post_id IS NULL;