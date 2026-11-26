-- Tell listening clients about new orders. PostgreSQL delivers the
-- notification only after the order's transaction has committed.

CREATE OR REPLACE FUNCTION notify_new_order()
RETURNS TRIGGER AS $$
BEGIN
    PERFORM pg_notify('new_order', NEW.id::TEXT);
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS new_order_notification ON orders;

CREATE TRIGGER new_order_notification
AFTER INSERT ON orders
FOR EACH ROW
EXECUTE FUNCTION notify_new_order();
