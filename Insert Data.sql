-- =====================================
-- ROLES
-- =====================================
INSERT INTO roles (role_name) VALUES
('Admin'),
('TravelAgent'),
('Customer');

-- =====================================
-- USERS
-- =====================================
INSERT INTO users (full_name, email, password_hash, role_id) VALUES
('Admin User', 'admin@easytravel.com', 'hashed_pw_1', 1),
('Agent User', 'agent@easytravel.com', 'hashed_pw_2', 2),
('Customer User', 'customer@easytravel.com', 'hashed_pw_3', 3),
('John Smith', 'john.smith@email.com', 'hash123', 3),
('Sarah Johnson', 'sarah.j@email.com', 'hash123', 3),
('David Brown', 'david.b@email.com', 'hash123', 2),
('Emma Wilson', 'emma.w@email.com', 'hash123', 2),
('Michael Lee', 'michael.l@email.com', 'hash123', 3);

-- =====================================
-- CUSTOMERS
-- =====================================
INSERT INTO customers (user_id, join_date, points) VALUES
(3, CURRENT_DATE, 100),
(4, CURRENT_DATE, 80),
(5, CURRENT_DATE, 200),
(6, CURRENT_DATE, 60),
(7, CURRENT_DATE, 150),
(8, CURRENT_DATE, 90);

-- =====================================
-- DESTINATIONS (NEW)
-- =====================================
INSERT INTO destinations (country, city, description, popular_season) VALUES
('France', 'Paris', 'City of Light', 'Spring'),
('UK', 'London', 'Capital of England', 'Summer'),
('Germany', 'Berlin', 'Historic capital', 'Autumn'),
('USA', 'New York', 'The Big Apple', 'Winter'),
('Portugal', 'Lisbon', 'Coastal city', 'Summer'),
('Japan', 'Tokyo', 'Modern metropolis', 'Spring'),
('UAE', 'Dubai', 'Luxury destination', 'Winter');

-- =====================================
-- SERVICE TYPES / CATEGORIES
-- =====================================
INSERT INTO service_types (name, description) VALUES
('Flight', 'Air travel services'),
('Hotel', 'Accommodation services'),
('Tour', 'Guided tours and activities'),
('Transfer', 'Local transport services');

-- =====================================
-- SERVICES (UPDATED)
-- =====================================
INSERT INTO services (service_type_id, destination_id, name, price, availability) VALUES
(1, 1, 'London to Paris Flight', 120.00, 50),
(1, 4, 'London to New York Flight', 550.00, 20),
(1, 3, 'London to Berlin Flight', 180.00, 40),
(1, 5, 'Madrid to Lisbon Flight', 140.00, 35),
(1, 6, 'Tokyo City Flight', 600.00, 15),
(1, 4, 'Los Angeles to Vegas Flight', 160.00, 30),
(2, 1, 'Paris City Hotel', 200.00, 10),
(2, 3, 'Berlin City Hotel', 150.00, 25),
(2, 5, 'Lisbon Beach Hotel', 170.00, 18),
(2, 7, 'Dubai Luxury Hotel', 450.00, 8),
(2, 6, 'Tokyo Business Hotel', 380.00, 12),
(2, 4, 'Vegas Resort Hotel', 420.00, 9),
(3, 1, 'Eiffel Tower Guided Tour', 60.00, 30),
(3, 2, 'Rome City Tour', 90.00, 20),
(3, 3, 'Amsterdam Canal Tour', 75.00, 25),
(3, 7, 'Dubai Desert Safari', 120.00, 15),
(3, 4, 'New York Helicopter Tour', 250.00, 10),
(3, 4, 'Niagara Falls Tour', 110.00, 18);

-- =====================================
-- BOOKINGS
-- =====================================
INSERT INTO bookings (customer_id, booking_date, status) VALUES
(1, CURRENT_DATE - INTERVAL '10 days', 'CONFIRMED'),
(2, CURRENT_DATE - INTERVAL '9 days', 'CONFIRMED'),
(3, CURRENT_DATE - INTERVAL '8 days', 'CANCELLED'),
(4, CURRENT_DATE - INTERVAL '7 days', 'CONFIRMED'),
(5, CURRENT_DATE - INTERVAL '6 days', 'CONFIRMED'),
(6, CURRENT_DATE - INTERVAL '5 days', 'PENDING'),
(1, CURRENT_DATE - INTERVAL '4 days', 'CONFIRMED'),
(2, CURRENT_DATE - INTERVAL '3 days', 'CONFIRMED'),
(3, CURRENT_DATE - INTERVAL '2 days', 'PENDING'),
(4, CURRENT_DATE - INTERVAL '1 day', 'CONFIRMED'),
(5, CURRENT_DATE, 'CONFIRMED');

-- =====================================
-- BOOKING_SERVICES (M:N)
-- =====================================
INSERT INTO booking_services (booking_id, service_id) VALUES
(1, 1), (1, 7),
(2, 2),
(3, 13),
(4, 8), (4, 14),
(5, 3),
(6, 15),
(7, 4),
(8, 9),
(9, 16),
(10, 5), (10, 10),
(11, 17);

-- =====================================
-- INVOICES (NEW)
-- =====================================
INSERT INTO invoices (booking_id, total_amount, status) VALUES
(1, 320.00, 'PAID'),
(2, 550.00, 'PAID'),
(3, 200.00, 'CANCELLED'),
(4, 380.00, 'PAID'),
(5, 120.00, 'PAID'),
(6, 200.00, 'UNPAID'),
(7, 180.00, 'PAID'),
(8, 150.00, 'PAID'),
(9, 90.00, 'UNPAID'),
(10, 420.00, 'PAID'),
(11, 110.00, 'PAID');

-- =====================================
-- PAYMENTS
-- =====================================
INSERT INTO payments (booking_id, amount, method) VALUES
(1, 320.00, 'Credit Card'),
(2, 550.00, 'Credit Card'),
(4, 380.00, 'Credit Card'),
(5, 120.00, 'Cash'),
(7, 180.00, 'Credit Card'),
(8, 150.00, 'Debit Card'),
(10, 420.00, 'Credit Card'),
(11, 110.00, 'Credit Card');

-- =====================================
-- REVIEWS (REPLACES FEEDBACK)
-- =====================================
INSERT INTO reviews (customer_id, service_id, rating, comment) VALUES
(1, 1, 5, 'Excellent experience'),
(2, 2, 4, 'Very good service'),
(3, 13, 3, 'Average experience'),
(4, 8, 5, 'Perfect booking process'),
(5, 3, 2, 'Could be improved'),
(6, 15, 4, 'Good value for money'),
(1, 4, 5, 'Amazing service'),
(2, 9, 3, 'It was okay'),
(3, 16, 4, 'Smooth and easy'),
(4, 5, 5, 'Highly recommended'),
(5, 17, 1, 'Very disappointed');

-- =====================================
-- BULK BOOKINGS
-- =====================================
INSERT INTO bookings (customer_id, booking_date, status)
SELECT
    (random() * 5 + 1)::int,
    CURRENT_DATE - (random() * 30)::int,
    'CONFIRMED'
FROM generate_series(1, 25);

-- =====================================
-- BULK BOOKING_SERVICES
-- =====================================
INSERT INTO booking_services (booking_id, service_id)
SELECT
    b.booking_id,
    (random() * 17 + 1)::int
FROM bookings b
WHERE b.booking_id > 11;

-- =====================================
-- BULK PAYMENTS
-- =====================================
INSERT INTO payments (booking_id, amount, method)
SELECT
    b.booking_id,
    (random() * 400 + 50)::int,
    'Credit Card'
FROM bookings b
WHERE b.booking_id > 11;

-- =====================================
-- BULK REVIEWS
-- =====================================
INSERT INTO reviews (customer_id, service_id, rating, comment)
SELECT
    (random() * 5 + 1)::int,
    (random() * 17 + 1)::int,
    (random() * 4 + 1)::int,
    'Auto-generated review'
FROM generate_series(1, 25);