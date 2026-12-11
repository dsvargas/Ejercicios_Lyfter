CREATE TABLE `products`(
    `code` VARCHAR(50) NOT NULL,
    `name` VARCHAR(150) NOT NULL,
    `price` DECIMAL(10, 2) NOT NULL,
    `entry_date` DATE NOT NULL,
    `brand` VARCHAR(100) NOT NULL,
    `stock_available` INT NOT NULL,
    PRIMARY KEY(`code`)
);
CREATE TABLE `invoices`(
    `invoice_number` VARCHAR(50) NOT NULL,
    `purchase_date` DATETIME NOT NULL,
    `buyer_email` VARCHAR(255) NOT NULL,
    `total_amount` DECIMAL(12, 2) NOT NULL,
    PRIMARY KEY(`invoice_number`)
);
CREATE TABLE `products_per_invoice`(
    `invoice_number` VARCHAR(50) NOT NULL,
    `product_code` VARCHAR(50) NOT NULL,
    `quantity` INT NOT NULL,
    `total_amount` DECIMAL(12, 2) NOT NULL,
    PRIMARY KEY(`invoice_number`)
);
ALTER TABLE
    `products_per_invoice` ADD PRIMARY KEY(`product_code`);
CREATE TABLE `shopping_cart`(
    `buyer_email` VARCHAR(255) NOT NULL,
    `product_code` VARCHAR(50) NOT NULL,
    `quantity` INT NOT NULL,
    `added_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(), PRIMARY KEY(`buyer_email`));
ALTER TABLE
    `shopping_cart` ADD PRIMARY KEY(`product_code`);
ALTER TABLE
    `products_per_invoice` ADD CONSTRAINT `products_per_invoice_product_code_foreign` FOREIGN KEY(`product_code`) REFERENCES `products`(`code`);
ALTER TABLE
    `products_per_invoice` ADD CONSTRAINT `products_per_invoice_invoice_number_foreign` FOREIGN KEY(`invoice_number`) REFERENCES `invoices`(`invoice_number`);
ALTER TABLE
    `shopping_cart` ADD CONSTRAINT `shopping_cart_product_code_foreign` FOREIGN KEY(`product_code`) REFERENCES `products`(`code`);

CREATE TABLE users (
    user_id INT NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL,
    registration_date DATETIME NOT NULL,
    PRIMARY KEY (user_id),
    CONSTRAINT uq_users_email UNIQUE (email)
);

CREATE TABLE payment_methods (
    method_id INT NOT NULL AUTO_INCREMENT,
    method_type VARCHAR(50) NOT NULL,
    bank_name VARCHAR(100) NULL,
    PRIMARY KEY (method_id)
);

CREATE TABLE invoices (
    invoice_number VARCHAR(50) NOT NULL,
    purchase_date DATETIME NOT NULL,
    user_id INT NOT NULL,
    method_id INT NOT NULL,
    total_amount DECIMAL(12, 2) NOT NULL,
    PRIMARY KEY (invoice_number),
    CONSTRAINT fk_invoices_user
        FOREIGN KEY (user_id) REFERENCES users (user_id),
    CONSTRAINT fk_invoices_payment_method
        FOREIGN KEY (method_id) REFERENCES payment_methods (method_id)
);

CREATE TABLE reviews (
    review_id INT NOT NULL AUTO_INCREMENT,
    product_code VARCHAR(50) NOT NULL,
    user_id INT NOT NULL,
    comment TEXT NULL,
    rating TINYINT NOT NULL,
    review_date DATETIME NOT NULL,
    PRIMARY KEY (review_id),
    CONSTRAINT fk_reviews_product
        FOREIGN KEY (product_code) REFERENCES products (code),
    CONSTRAINT fk_reviews_user
        FOREIGN KEY (user_id) REFERENCES users (user_id),
    CONSTRAINT chk_reviews_rating
        CHECK (rating BETWEEN 1 AND 5)
);