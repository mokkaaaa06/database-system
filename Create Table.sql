-- =========================
-- ROLES TABLE
-- =========================
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL
);

-- =========================
-- USERS TABLE
-- =========================
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user_role
        FOREIGN KEY (role_id)
        REFERENCES roles(role_id)
);

-- =========================
-- CUSTOMERS TABLE
-- =========================
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL,
    join_date DATE DEFAULT CURRENT_DATE,
    points INT DEFAULT 0,
    CONSTRAINT fk_customer_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);

-- =========================
-- DESTINATIONS (NEW)
-- =========================
CREATE TABLE destinations (
    destination_id SERIAL PRIMARY KEY,
    country VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    description TEXT,
    popular_season VARCHAR(50)
);

-- =========================
-- SERVICE TYPES / CATEGORIES
-- =========================
CREATE TABLE service_types (
    service_type_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);

-- =========================
-- SERVICES (UPDATED)
-- =========================
CREATE TABLE services (
    service_id SERIAL PRIMARY KEY,
    service_type_id INT NOT NULL,
    destination_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    availability INT DEFAULT 0 CHECK (availability >= 0),
    CONSTRAINT fk_service_type
        FOREIGN KEY (service_type_id)
        REFERENCES service_types(service_type_id),
    CONSTRAINT fk_service_destination
        FOREIGN KEY (destination_id)
        REFERENCES destinations(destination_id)
);

-- =========================
-- BOOKINGS TABLE
-- =========================
CREATE TABLE bookings (
    booking_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    booking_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(30) NOT NULL
        CHECK (status IN ('CONFIRMED','CANCELLED','PENDING')),
    CONSTRAINT fk_booking_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- =========================
-- BOOKING_SERVICES (M:N)
-- =========================
CREATE TABLE booking_services (
    booking_service_id SERIAL PRIMARY KEY,
    booking_id INT NOT NULL,
    service_id INT NOT NULL,
    CONSTRAINT fk_bs_booking
        FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id),
    CONSTRAINT fk_bs_service
        FOREIGN KEY (service_id)
        REFERENCES services(service_id),
    CONSTRAINT uq_booking_service UNIQUE (booking_id, service_id)
);

-- =========================
-- INVOICES (NEW)
-- =========================
CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    booking_id INT UNIQUE NOT NULL,
    issue_date DATE DEFAULT CURRENT_DATE,
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount > 0),
    status VARCHAR(30) NOT NULL
        CHECK (status IN ('PAID','UNPAID','CANCELLED')),
    CONSTRAINT fk_invoice_booking
        FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id)
);

-- =========================
-- PAYMENTS TABLE
-- =========================
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    booking_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    method VARCHAR(30) NOT NULL,
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_payment_booking
        FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id)
);

-- =========================
-- REVIEWS (UPGRADED FEEDBACK)
-- =========================
CREATE TABLE reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    service_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_review_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    CONSTRAINT fk_review_service
        FOREIGN KEY (service_id)
        REFERENCES services(service_id),
    CONSTRAINT uq_customer_service_review UNIQUE (customer_id, service_id)
);