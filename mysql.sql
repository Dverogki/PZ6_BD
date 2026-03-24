CREATE TABLE studios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE cartoons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    year INT,
    studio_id INT,
    FOREIGN KEY (studio_id) REFERENCES studios(id)
);

CREATE TABLE characters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    cartoon_id INT,
    FOREIGN KEY (cartoon_id) REFERENCES cartoons(id)
);

INSERT INTO studios (name, country) VALUES
('Pixar', 'USA'),
('Studio Ghibli', 'Japan');

INSERT INTO cartoons (title, year, studio_id) VALUES
('Toy Story', 1995, 1),
('Spirited Away', 2001, 2);

INSERT INTO characters (name, cartoon_id) VALUES
('Woody', 1),
('Buzz Lightyear', 1),
('Totoro', 2);