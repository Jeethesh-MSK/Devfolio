-- =========================================================
-- DEVFOLIO DATABASE INITIALIZATION SCRIPT
-- This script creates the initial database and schema
-- =========================================================

-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS devfolio_db;
USE devfolio_db;

-- Create the holdings table
CREATE TABLE IF NOT EXISTS holdings (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    ticker VARCHAR(10) NOT NULL UNIQUE,
    asset_name VARCHAR(255) NOT NULL,
    asset_type VARCHAR(50) NOT NULL,
    quantity DECIMAL(19,4) NOT NULL,
    buy_price DECIMAL(19,4) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_ticker (ticker),
    INDEX idx_asset_type (asset_type),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert sample data (optional)
INSERT INTO holdings (ticker, asset_name, asset_type, quantity, buy_price) VALUES
('AAPL', 'Apple Inc.', 'STOCK', 10.5000, 150.25),
('GOOGL', 'Alphabet Inc.', 'STOCK', 5.2500, 2800.75),
('TSLA', 'Tesla Inc.', 'STOCK', 8.7500, 850.50),
('US10Y', '10-Year US Treasury Bond', 'BOND', 20.0000, 1000.00),
('CASH', 'Cash Reserve', 'CASH', 50000.0000, 1.00);
