-- Order lifecycle: preparing -> ready -> delivered

-- Orders that already exist are treated as delivered; new ones start as preparing.
ALTER TABLE orders
    ADD COLUMN IF NOT EXISTS status VARCHAR(20) NOT NULL DEFAULT 'delivered'
        CHECK (status IN ('preparing', 'ready', 'delivered'));

ALTER TABLE orders
    ALTER COLUMN status SET DEFAULT 'preparing';

CREATE OR REPLACE FUNCTION notify_order_status()
RETURNS TRIGGER AS $$
BEGIN
    PERFORM pg_notify('order_status', NEW.id::TEXT);
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS order_status_notification ON orders;

CREATE TRIGGER order_status_notification
AFTER UPDATE OF status ON orders
FOR EACH ROW
EXECUTE FUNCTION notify_order_status();
