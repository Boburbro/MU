-- Add categories table, link products to categories, and add set_items for combo sets

CREATE TABLE IF NOT EXISTS categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE products
    ADD COLUMN IF NOT EXISTS category_id INT REFERENCES categories(id) ON DELETE SET NULL,
    ADD COLUMN IF NOT EXISTS is_set BOOLEAN NOT NULL DEFAULT FALSE;

CREATE TABLE IF NOT EXISTS set_items (
    id SERIAL PRIMARY KEY,
    set_product_id INT NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    item_product_id INT NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    quantity INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
    UNIQUE (set_product_id, item_product_id),
    CHECK (set_product_id <> item_product_id)
);
