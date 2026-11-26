DROP TRIGGER IF EXISTS order_status_notification ON orders;
DROP FUNCTION IF EXISTS notify_order_status();

ALTER TABLE orders
    DROP COLUMN IF EXISTS status;
