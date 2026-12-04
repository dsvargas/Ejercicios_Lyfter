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