-- Sold products are archived instead of deleted, so order history stays intact

ALTER TABLE products
    ADD COLUMN IF NOT EXISTS is_archived BOOLEAN NOT NULL DEFAULT FALSE;
