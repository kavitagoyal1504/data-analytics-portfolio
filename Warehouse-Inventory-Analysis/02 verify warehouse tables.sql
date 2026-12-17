USE warehouse_inventory;

-- 1. PRODUCTS TABLE
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);

-- 2. INVENTORY TABLE
CREATE TABLE inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    warehouse_location VARCHAR(100),
    available_quantity INT NOT NULL,
    reorder_level INT NOT NULL,
    last_updated DATE,
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- 3. MOVEMENTS TABLE
CREATE TABLE movements (
    movement_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    warehouse_location VARCHAR(100),
    movement_type ENUM('INBOUND', 'OUTBOUND') NOT NULL,
    quantity INT NOT NULL,
    movement_date DATE NOT NULL,
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- 4. STOCK AUDIT TABLE
CREATE TABLE stock_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    warehouse_location VARCHAR(100),
    system_quantity INT NOT NULL,
    physical_quantity INT NOT NULL,
    audit_date DATE NOT NULL,
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);


SHOW TABLES;

-- Check table structures
DESCRIBE products;
DESCRIBE inventory;
DESCRIBE movements;
DESCRIBE stock_audit;


