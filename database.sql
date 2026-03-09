-- AVM Bags & Novelties Database Setup
CREATE DATABASE IF NOT EXISTS avm_bags;
USE avm_bags;

CREATE TABLE IF NOT EXISTS admins (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  category VARCHAR(80) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  description TEXT,
  image VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Default admin (password: admin123)
INSERT INTO admins (username, password) VALUES
('admin', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy');

-- Sample products
INSERT INTO products (name, price, category, stock, description, image) VALUES
('Classic Leather Tote', 1299.00, 'Bags', 25, 'Premium full-grain leather tote with brass hardware. Perfect for everyday use.', NULL),
('Canvas Backpack', 850.00, 'Bags', 40, 'Durable canvas backpack with laptop compartment and multiple pockets.', NULL),
('Beaded Keychain', 120.00, 'Novelties', 100, 'Handcrafted beaded keychain in assorted colors. Great as gifts.', NULL),
('Mini Crossbody Bag', 650.00, 'Bags', 30, 'Compact crossbody with adjustable strap, perfect for outings.', NULL),
('Embroidered Pouch', 299.00, 'Novelties', 60, 'Floral embroidered zipper pouch, great as a cosmetic bag or gift.', NULL);
