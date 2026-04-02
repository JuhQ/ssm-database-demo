CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(255),
  -- bcrypt hashes are 60 characters long
  password VARCHAR(60),
  email VARCHAR(255),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP
);
CREATE TABLE images (
  id SERIAL PRIMARY KEY,
  user_id INT REFERENCES users (id),
  url VARCHAR(300),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
-- this is a join table between users and images
-- representing user liking an image
CREATE TABLE image_likes (
  user_id INT REFERENCES users (id),
  image_id INT REFERENCES images (id)
);
CREATE TABLE comments (
  id SERIAL PRIMARY KEY,
  image_id INT REFERENCES images (id),
  user_id INT REFERENCES users (id),
  comment TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP
);
-- this is a join table between users and images
-- representing user liking an image
CREATE TABLE comment_likes (
  user_id INT REFERENCES users (id),
  comment_id INT REFERENCES comments (id)
);
CREATE TABLE user_roles (
  user_id INT REFERENCES users (id),
  role VARCHAR(20)
);
