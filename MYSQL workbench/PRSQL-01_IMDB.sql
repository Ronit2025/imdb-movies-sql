USE project_movie_database;
SELECT
    d.id,
    d.name,
    d.gender,
    d.uid AS director_uid,
    d.department,
    m.original_title,
    m.budget,
    m.popularity,
    m.release_date,
    m.revenue,
    m.title,
    m.vote_average,
    m.vote_count,
    m.overview,
    m.tagline,
    m.uid AS movie_uid
FROM directors d
INNER JOIN movies m ON d.id = m.director_id;
-- a) All movies
SELECT * FROM movies;

-- b) All directors
SELECT * FROM directors;

-- c) Number of movies
SELECT COUNT(*) AS total_movies FROM movies;

-- d) Three directors
SELECT * FROM directors
WHERE name IN ('James Cameron', 'Luc Besson', 'John Woo');

-- e) Names starting with S
SELECT * FROM directors WHERE name LIKE 'S%';

-- f) Female directors
SELECT COUNT(*) AS female_directors FROM directors WHERE gender = 1;

-- g) 10th female director, alphabetically
SELECT name FROM directors WHERE gender = 1
ORDER BY name LIMIT 1 OFFSET 9;

-- h) 3 most popular movies
SELECT original_title, popularity FROM movies
ORDER BY popularity DESC LIMIT 3;

-- i) 3 most bankable movies
SELECT original_title, revenue FROM movies
ORDER BY revenue DESC LIMIT 3;

-- j) Highest average vote since 2000
SELECT original_title, vote_average, vote_count, release_date
FROM movies WHERE release_date >= '2000-01-01'
ORDER BY vote_average DESC, vote_count DESC LIMIT 1;

-- k) Movies by Brenda Chapman
SELECT m.original_title
FROM movies m JOIN directors d ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';

-- l) Director with the most movies
SELECT d.name, COUNT(*) AS total_movies
FROM movies m JOIN directors d ON m.director_id = d.id
GROUP BY d.id, d.name
ORDER BY total_movies DESC LIMIT 1;

-- m) Most bankable director
SELECT d.name, SUM(m.revenue) AS total_revenue
FROM movies m JOIN directors d ON m.director_id = d.id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC LIMIT 1;