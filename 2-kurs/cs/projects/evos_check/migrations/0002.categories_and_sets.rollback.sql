DROP TABLE IF EXISTS set_items;

ALTER TABLE products
    DROP COLUMN IF EXISTS is_set,
    DROP COLUMN IF EXISTS category_id;

DROP TABLE IF EXISTS categories;
