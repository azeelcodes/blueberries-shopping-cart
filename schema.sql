CREATE DATABASE IF NOT EXISTS blueberries_store
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE blueberries_store;

CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    mobile VARCHAR(30),
    address TEXT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS admin_users (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    admin_name VARCHAR(120) NOT NULL,
    admin_email VARCHAR(255) NOT NULL UNIQUE,
    admin_password VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(120) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(180) NOT NULL,
    product_desc TEXT,
    product_price DECIMAL(10, 2) NOT NULL,
    product_image VARCHAR(1024),
    category_id INT NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    rating DECIMAL(2, 1) NOT NULL DEFAULT 0.0,
    UNIQUE KEY uq_products_name (product_name),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_cart_user FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS cart_items (
    cart_item_id INT AUTO_INCREMENT PRIMARY KEY,
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    price_at_time DECIMAL(10, 2) NOT NULL,
    UNIQUE KEY uq_cart_product (cart_id, product_id),
    CONSTRAINT fk_cart_items_cart FOREIGN KEY (cart_id)
        REFERENCES cart(cart_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_cart_items_product FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    shipping_address TEXT NOT NULL,
    order_status VARCHAR(40) NOT NULL DEFAULT 'Pending',
    payment_status VARCHAR(40) NOT NULL DEFAULT 'Pending',
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    KEY ix_orders_user_date (user_id, order_date),
    CONSTRAINT fk_orders_user FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price_each DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_method VARCHAR(60) NOT NULL,
    payment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    amount_paid DECIMAL(10, 2) NOT NULL,
    transaction_id VARCHAR(100) NOT NULL,
    payment_status VARCHAR(40) NOT NULL DEFAULT 'Pending',
    KEY ix_payments_order (order_id),
    CONSTRAINT fk_payments_order FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS contact_messages (
    message_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(30),
    subject VARCHAR(180) NOT NULL,
    message TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    KEY ix_contact_messages_date (created_at)
) ENGINE=InnoDB;

INSERT INTO categories (category_name) VALUES
    ('T-Shirts'),
    ('Shirts'),
    ('Jeans'),
    ('Jackets'),
    ('Trousers')
ON DUPLICATE KEY UPDATE category_name = VALUES(category_name);

INSERT INTO products
    (product_name, product_desc, product_price, product_image, category_id, stock, rating)
VALUES
    ('Classic Cotton Crew Neck Tee', 'Soft everyday cotton crew neck T-shirt.', 699.00, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab', (SELECT category_id FROM categories WHERE category_name = 'T-Shirts'), 40, 4.4),
    ('Heavyweight Relaxed Fit Tee', 'Relaxed fit heavyweight jersey T-shirt.', 899.00, 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c', (SELECT category_id FROM categories WHERE category_name = 'T-Shirts'), 28, 4.6),
    ('Striped Pocket T-Shirt', 'Cotton T-shirt with a subtle stripe and chest pocket.', 799.00, 'https://images.unsplash.com/photo-1523398002811-999ca8dec234', (SELECT category_id FROM categories WHERE category_name = 'T-Shirts'), 32, 4.2),
    ('Oxford Button-Down Shirt', 'Versatile long-sleeve Oxford weave shirt.', 1499.00, 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c', (SELECT category_id FROM categories WHERE category_name = 'Shirts'), 22, 4.5),
    ('Linen Blend Casual Shirt', 'Breathable linen blend shirt for warm days.', 1699.00, 'https://images.unsplash.com/photo-1603252109303-2751441dd157', (SELECT category_id FROM categories WHERE category_name = 'Shirts'), 18, 4.3),
    ('Slim Fit Denim Jeans', 'Classic five-pocket stretch denim jeans.', 1999.00, 'https://images.unsplash.com/photo-1542272604-787c3835535d', (SELECT category_id FROM categories WHERE category_name = 'Jeans'), 25, 4.5),
    ('Straight Leg Dark Wash Jeans', 'Straight leg denim in a versatile dark wash.', 2199.00, 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246', (SELECT category_id FROM categories WHERE category_name = 'Jeans'), 20, 4.4),
    ('Tapered Stretch Jeans', 'Comfort stretch denim with a tapered leg.', 2099.00, 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a', (SELECT category_id FROM categories WHERE category_name = 'Jeans'), 16, 4.1),
    ('Lightweight Bomber Jacket', 'Everyday bomber jacket with a smooth lining.', 2999.00, 'https://images.unsplash.com/photo-1551028719-00167b16eac5', (SELECT category_id FROM categories WHERE category_name = 'Jackets'), 12, 4.6),
    ('Denim Trucker Jacket', 'Layer-ready denim jacket with button front.', 2799.00, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea', (SELECT category_id FROM categories WHERE category_name = 'Jackets'), 10, 4.3),
    ('Quilted Everyday Jacket', 'Light quilted jacket for cool weather layering.', 3299.00, 'https://images.unsplash.com/photo-1544923246-77307dd654cb', (SELECT category_id FROM categories WHERE category_name = 'Jackets'), 8, 4.2),
    ('Slim Fit Chino Trousers', 'Cotton chino trousers with a clean slim fit.', 1599.00, 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a', (SELECT category_id FROM categories WHERE category_name = 'Trousers'), 24, 4.4),
    ('Classic Pleated Trousers', 'Tailored trousers with a comfortable regular rise.', 1899.00, 'https://images.unsplash.com/photo-1594938298603-c8148c4dae35', (SELECT category_id FROM categories WHERE category_name = 'Trousers'), 14, 4.1),
    ('Relaxed Fit Utility Pants', 'Durable cotton utility trousers with practical pockets.', 1799.00, 'https://images.unsplash.com/photo-1511196044526-5cb3bcb7071b', (SELECT category_id FROM categories WHERE category_name = 'Trousers'), 19, 4.2),
    ('Textured Short Sleeve Shirt', 'Textured casual shirt with a button front.', 1399.00, 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf', (SELECT category_id FROM categories WHERE category_name = 'Shirts'), 17, 4.0)
ON DUPLICATE KEY UPDATE product_name = VALUES(product_name);
