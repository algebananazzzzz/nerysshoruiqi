DO $$
BEGIN
    IF (SELECT COUNT(*) FROM orders) != 100 THEN
        RAISE EXCEPTION 'Validation failed: orders table must have 100 rows';
    END IF;
END $$;

DO $$
BEGIN
    IF (SELECT COUNT(*) FROM orders) != 100 THEN
        RAISE EXCEPTION 'Validation failed: orders table must have 100 rows';
    END IF;
END $$;