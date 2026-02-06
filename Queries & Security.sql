-- =====================================================
-- BUSINESS OVERVIEW QUERY (EXTENDED JOINS - FIXED)
-- =====================================================
-- Shows who booked what, service details, invoice & payment

SELECT
    u.full_name        AS customer_name,
    b.booking_id,
    s.name             AS service_name,
    st.name            AS service_type,
    s.price,
    i.total_amount     AS invoice_amount,
    i.status           AS invoice_status,
    p.amount           AS amount_paid,
    p.method           AS payment_method
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id
JOIN users u ON c.user_id = u.user_id
JOIN booking_services bs ON b.booking_id = bs.booking_id
JOIN services s ON bs.service_id = s.service_id
JOIN service_types st ON s.service_type_id = st.service_type_id
LEFT JOIN invoices i ON b.booking_id = i.booking_id
LEFT JOIN payments p ON b.booking_id = p.booking_id
ORDER BY b.booking_id;

-- =====================================================
-- AGGREGATE QUERIES
-- =====================================================

-- Total revenue from payments
SELECT SUM(amount) AS total_revenue
FROM payments;

-- Total invoiced amount (paid invoices only)
SELECT SUM(total_amount) AS total_invoiced
FROM invoices
WHERE status = 'PAID';

-- Total number of users
SELECT COUNT(*) AS total_users
FROM users;

-- Average service price
SELECT AVG(price) AS average_service_price
FROM services;

-- Bookings per service type
SELECT
    st.name AS service_type,
    COUNT(DISTINCT b.booking_id) AS total_bookings
FROM bookings b
JOIN booking_services bs ON b.booking_id = bs.booking_id
JOIN services s ON bs.service_id = s.service_id
JOIN service_types st ON s.service_type_id = st.service_type_id
GROUP BY st.name
ORDER BY total_bookings DESC;

-- =====================================================
-- CASE STATEMENT (BUSINESS LOGIC)
-- =====================================================
-- Categorise services by price range

SELECT
    s.name AS service_name,
    s.price,
    CASE
        WHEN s.price < 100 THEN 'Low Cost'
        WHEN s.price BETWEEN 100 AND 300 THEN 'Medium Cost'
        ELSE 'High Cost'
    END AS price_category
FROM services s
ORDER BY s.price;

-- =====================================================
-- LEFT JOIN DEMO
-- =====================================================
-- Shows all users, including those without bookings

SELECT
    u.full_name,
    b.booking_id
FROM users u
LEFT JOIN customers c ON u.user_id = c.user_id
LEFT JOIN bookings b ON c.customer_id = b.customer_id
ORDER BY u.full_name;

-- =====================================================
-- REVIEWS ANALYSIS
-- =====================================================
-- Average rating per service

SELECT
    s.name AS service_name,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    COUNT(r.review_id) AS total_reviews
FROM services s
LEFT JOIN reviews r ON s.service_id = r.service_id
GROUP BY s.name
ORDER BY avg_rating DESC;

-- =====================================================
-- SECURITY: ROLE CREATION
-- =====================================================

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'admin_role') THEN
        CREATE ROLE admin_role;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'agent_role') THEN
        CREATE ROLE agent_role;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'customer_role') THEN
        CREATE ROLE customer_role;
    END IF;
END
$$;

-- =====================================================
-- PERMISSIONS (FIXED)
-- =====================================================

-- Admin: full access
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_role;

-- Travel Agent: manage services & bookings
GRANT SELECT ON services, service_types TO agent_role;
GRANT SELECT, INSERT, UPDATE ON bookings, booking_services, invoices TO agent_role;

-- Customer: read-only + reviews
GRANT SELECT ON services, service_types TO customer_role;
GRANT SELECT ON bookings, invoices TO customer_role;
GRANT INSERT ON reviews TO customer_role;

-- =====================================================
-- TRANSACTION CONTROL (ACID DEMO)
-- =====================================================
-- Demonstrates Atomicity & Rollback

BEGIN;

INSERT INTO bookings (customer_id, status)
VALUES (1, 'PENDING');

-- This insert will fail (invalid booking_id)
INSERT INTO payments (booking_id, amount, method)
VALUES (99999, 999.99, 'Credit Card');

ROLLBACK;

-- =====================================================
-- VERIFY TRANSACTION RESULT
-- =====================================================

SELECT booking_id, status
FROM bookings
ORDER BY booking_id DESC
LIMIT 5;

SELECT *
FROM payments
ORDER BY payment_id DESC
LIMIT 5;