CREATE TABLE `orders`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `customer_id` BIGINT NOT NULL,
    `quantity` INT NOT NULL,
    `pizza_id` BIGINT NOT NULL,
    `order_type_id` BIGINT NOT NULL,
    `comments` TEXT NOT NULL,
    `payment_id` BIGINT NOT NULL,
    `rating` FLOAT(53) NULL,
    `branch_id` BIGINT NOT NULL,
    `cashier_id` BIGINT NOT NULL,
    `created_at` DATETIME NOT NULL,
    `updated_at` DATETIME NOT NULL,
    `status_id` BIGINT NOT NULL
);
CREATE TABLE `customers`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` TEXT NOT NULL,
    `email` TEXT NOT NULL,
    `phone` TEXT NOT NULL,
    `address` JSON NOT NULL,
    `created_at` DATETIME NOT NULL,
    `updated_at` DATETIME NOT NULL
);
CREATE TABLE `pizzas`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` TEXT NOT NULL,
    `created_at` DATETIME NOT NULL,
    `updated_at` DATETIME NOT NULL,
    `pizza_type` BIGINT NOT NULL,
    `pizza_size` BIGINT NOT NULL,
    `expire_date` DATETIME NOT NULL,
    `production_date` DATETIME NOT NULL
);
CREATE TABLE `order_types`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` TEXT NOT NULL,
    `created_at` DATETIME NOT NULL,
    `updated_at` DATETIME NOT NULL
);
CREATE TABLE `payment_types`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` TEXT NOT NULL,
    `created_at` DATETIME NOT NULL,
    `updated_at` DATETIME NOT NULL
);
CREATE TABLE `branches`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` TEXT NOT NULL,
    `created_at` DATETIME NOT NULL,
    `updated_at` DATETIME NOT NULL,
    `branch_manager_id` BIGINT NOT NULL,
    `address` JSON NOT NULL
);
CREATE TABLE `employees`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` TEXT NOT NULL,
    `date_of_birth` DATETIME NOT NULL,
    `joining_date` DATETIME NOT NULL,
    `designation` TEXT NOT NULL,
    `phone` TEXT NOT NULL,
    `address` JSON NOT NULL,
    `salary` FLOAT(53) NOT NULL,
    `branch_id` BIGINT NOT NULL,
    `created_at` DATETIME NOT NULL,
    `updated_at` DATETIME NOT NULL,
    `gender` TEXT NOT NULL
);
CREATE TABLE `statuses`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` TEXT NOT NULL,
    `created_at` DATETIME NOT NULL,
    `updated_at` DATETIME NOT NULL
);
ALTER TABLE
    `orders` ADD CONSTRAINT `orders_branch_id_foreign` FOREIGN KEY(`branch_id`) REFERENCES `branches`(`id`);
ALTER TABLE
    `orders` ADD CONSTRAINT `orders_cashier_id_foreign` FOREIGN KEY(`cashier_id`) REFERENCES `employees`(`id`);
ALTER TABLE
    `orders` ADD CONSTRAINT `orders_order_type_id_foreign` FOREIGN KEY(`order_type_id`) REFERENCES `order_types`(`id`);
ALTER TABLE
    `orders` ADD CONSTRAINT `orders_status_id_foreign` FOREIGN KEY(`status_id`) REFERENCES `statuses`(`id`);
ALTER TABLE
    `orders` ADD CONSTRAINT `orders_payment_id_foreign` FOREIGN KEY(`payment_id`) REFERENCES `payment_types`(`id`);
ALTER TABLE
    `employees` ADD CONSTRAINT `employees_branch_id_foreign` FOREIGN KEY(`branch_id`) REFERENCES `branches`(`id`);
ALTER TABLE
    `orders` ADD CONSTRAINT `orders_pizza_id_foreign` FOREIGN KEY(`pizza_id`) REFERENCES `pizzas`(`id`);
ALTER TABLE
    `orders` ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY(`customer_id`) REFERENCES `customers`(`id`);