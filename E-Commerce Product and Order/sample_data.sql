-- Sample Data for E-Commerce Database
-- This script demonstrates the schema usage with realistic test data

-- ========================================
-- SAMPLE USERS
-- ========================================

INSERT INTO users (id, email, password_hash, first_name, last_name, phone, date_of_birth, gender, email_verified, is_active) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'john.doe@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj6ukx.LFvOa', 'John', 'Doe', '+1-555-0101', '1990-05-15', 'male', true, true),
('550e8400-e29b-41d4-a716-446655440002', 'jane.smith@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj6ukx.LFvOa', 'Jane', 'Smith', '+1-555-0102', '1985-08-22', 'female', true, true),
('550e8400-e29b-41d4-a716-446655440003', 'mike.wilson@example.com', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj6ukx.LFvOa', 'Mike', 'Wilson', '+1-555-0103', '1992-12-03', 'male', true, true);

-- ========================================
-- USER ADDRESSES
-- ========================================

INSERT INTO user_addresses (user_id, address_type, street_address_1, city, state, postal_code, country, is_default) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'shipping', '123 Main St', 'New York', 'NY', '10001', 'USA', true),
('550e8400-e29b-41d4-a716-446655440001', 'billing', '123 Main St', 'New York', 'NY', '10001', 'USA', true),
('550e8400-e29b-41d4-a716-446655440002', 'shipping', '456 Oak Ave', 'Los Angeles', 'CA', '90001', 'USA', true),
('550e8400-e29b-41d4-a716-446655440002', 'billing', '456 Oak Ave', 'Los Angeles', 'CA', '90001', 'USA', true),
('550e8400-e29b-41d4-a716-446655440003', 'both', '789 Pine Rd', 'Chicago', 'IL', '60007', 'USA', true);

-- ========================================
-- CATEGORIES
-- ========================================

INSERT INTO categories (id, name, slug, description, parent_id, sort_order) VALUES
('cat-001', 'Electronics', 'electronics', 'Electronic devices and gadgets', NULL, 1),
('cat-002', 'Smartphones', 'smartphones', 'Mobile phones and smartphones', 'cat-001', 1),
('cat-003', 'Laptops', 'laptops', 'Portable computers and laptops', 'cat-001', 2),
('cat-004', 'Tablets', 'tablets', 'Tablet computers and accessories', 'cat-001', 3),
('cat-005', 'Accessories', 'accessories', 'Electronic accessories and peripherals', 'cat-001', 4),
('cat-006', 'Clothing', 'clothing', 'Fashion and apparel', NULL, 2),
('cat-007', "Men's Clothing", 'mens-clothing', "Clothing for men", 'cat-006', 1),
('cat-008', "Women's Clothing", 'womens-clothing', "Clothing for women", 'cat-006', 2);

-- ========================================
-- PRODUCTS WITH DYNAMIC ATTRIBUTES
-- ========================================

INSERT INTO products (id, sku, name, slug, description, short_description, price, compare_price, cost_price, weight, dimensions, images, tags, attributes, specifications, is_active, track_inventory) VALUES
-- Smartphone with dynamic attributes
('prod-001', 'IPHONE15-128-BLK', 'iPhone 15 Pro 128GB Black', 'iphone-15-pro-128gb-black', 
'The iPhone 15 Pro features a stunning titanium design, A17 Pro chip with GPU, and pro camera system. Capture amazing photos and videos with the advanced camera system.', 
'iPhone 15 Pro with 128GB storage in Black', 999.00, 1099.00, 750.00, 0.187,
'{"length": 14.7, "width": 7.1, "height": 0.8, "unit": "cm"}',
'[{"url": "https://example.com/iphone15-black-1.jpg", "alt": "iPhone 15 Pro Black Front", "is_primary": true}, {"url": "https://example.com/iphone15-black-2.jpg", "alt": "iPhone 15 Pro Black Back", "is_primary": false}]',
'["electronics", "smartphone", "apple", "5g", "pro-camera"]',
'{"brand": "Apple", "model": "iPhone 15 Pro", "color": "Black", "storage": "128GB", "screen_size": "6.1 inches", "network": "5G", "sim_type": "Dual SIM (eSIM + Nano-SIM)"}',
'{"display": {"type": "Super Retina XDR", "resolution": "2556 x 1179", "refresh_rate": "120Hz"}, "processor": {"chip": "A17 Pro", "gpu": "6-core GPU", "neural_engine": "16-core Neural Engine"}, "camera": {"main": "48MP", "ultra_wide": "12MP", "telephoto": "12MP", "front": "12MP"}, "battery": {"capacity": "3274 mAh", "fast_charging": "20W", "wireless": "15W MagSafe"}, "connectivity": {"5g": true, "wifi": "Wi-Fi 6E", "bluetooth": "5.3", "nfc": true}}',
true, true),

-- Laptop with dynamic attributes
('prod-002', 'MACBOOK-AIR-M2-256', 'MacBook Air 13" M2 256GB Midnight', 'macbook-air-13-m2-256gb-midnight',
'The MacBook Air with M2 chip delivers incredible performance and up to 18 hours of battery life in a stunningly thin and light design.', 
'13-inch MacBook Air with M2 chip and 256GB SSD', 1099.00, 1199.00, 850.00, 1.24,
'{"length": 30.4, "width": 21.5, "height": 1.1, "unit": "cm"}',
'[{"url": "https://example.com/macbook-air-m2-midnight.jpg", "alt": "MacBook Air M2 Midnight", "is_primary": true}]',
'["electronics", "laptop", "apple", "ultrabook", "m2"]',
'{"brand": "Apple", "model": "MacBook Air", "color": "Midnight", "storage": "256GB SSD", "ram": "8GB", "screen_size": "13.6 inches", "processor": "Apple M2"}',
'{"display": {"type": "Liquid Retina", "resolution": "2560 x 1664", "brightness": "500 nits", "p3_wide_color": true}, "processor": {"chip": "Apple M2", "cpu": "8-core CPU", "gpu": "8-core GPU", "neural_engine": "16-core Neural Engine"}, "memory": {"ram": "8GB unified memory", "storage": "256GB SSD"}, "battery": {"life": "Up to 18 hours", "fast_charging": "Fast-charge capable"}, "connectivity": {"wifi": "Wi-Fi 6", "bluetooth": "5.0", "thunderbolt": "2 Thunderbolt 4 ports", "mag_safe": "MagSafe 3 port"}}',
true, true),

-- Wireless headphones with dynamic attributes
('prod-003', 'AIRPODS-PRO-2', 'AirPods Pro (2nd Generation)', 'airpods-pro-2nd-generation',
'The new AirPods Pro feature up to 2x more Active Noise Cancellation, Adaptive Transparency, and personalized spatial audio.', 
'Wireless earbuds with Active Noise Cancellation', 249.00, 279.00, 150.00, 0.056,
'{"length": 4.5, "width": 6.0, "height": 2.1, "unit": "cm"}',
'[{"url": "https://example.com/airpods-pro-2.jpg", "alt": "AirPods Pro 2nd Generation", "is_primary": true}]',
'["electronics", "audio", "headphones", "wireless", "apple"]',
'{"brand": "Apple", "model": "AirPods Pro", "generation": "2nd", "color": "White", "connectivity": "Bluetooth 5.3", "noise_cancellation": "Active Noise Cancellation"}',
'{"audio": {"driver": "Custom high-excursion Apple driver", "frequency_response": "20Hz - 20kHz", "spatial_audio": "Personalized Spatial Audio with dynamic head tracking"}, "features": {"active_noise_cancellation": "Up to 2x more than previous generation", "transparency_mode": "Adaptive Transparency", "conversation_boost": true}, "battery": {"earbuds": "Up to 6 hours listening time", "case": "Up to 30 hours total listening time", "charging": "MagSafe, Lightning, Qi wireless chargers"}, "controls": {"force_sensor": "Press to play/pause/skip/answer", "voice_assistant": "Siri activation"}, "resistance": {"sweat_water": "IPX4", "case": "IPX4"}}',
true, true),

-- Smart watch with dynamic attributes
('prod-004', 'GALAXY-WATCH6-44MM', 'Samsung Galaxy Watch6 44mm Bluetooth', 'galaxy-watch6-44mm-bluetooth',
'The Galaxy Watch6 features advanced sleep coaching, body composition analysis, and personalized fitness tracking in a sleek design.', 
'Smartwatch with health and fitness tracking', 279.00, 329.00, 200.00, 0.044,
'{"length": 4.4, "width": 4.4, "height": 0.9, "unit": "cm"}',
'[{"url": "https://example.com/galaxy-watch6.jpg", "alt": "Samsung Galaxy Watch6", "is_primary": true}]',
'["electronics", "smartwatch", "samsung", "fitness", "health"]',
'{"brand": "Samsung", "model": "Galaxy Watch6", "size": "44mm", "color": "Graphite", "connectivity": "Bluetooth 5.3", "compatibility": "Android 8.0 and above"}',
'{"display": {"type": "Super AMOLED", "size": "1.3 inches", "resolution": "450 x 450", "protection": "Sapphire Crystal"}, "sensors": ["Optical heart rate", "Electrical heart sensor", "Bioelectrical Impedance Analysis", "Temperature sensor", "Accelerometer", "Gyroscope", "Barometer", "GPS"], "battery": {"capacity": "425mAh", "life": "Up to 40 hours", "charging": "Wireless charging"}, "features": {"sleep_tracking": "Advanced Sleep Coaching", "fitness": "100+ workout modes", "health": "Body composition, Blood pressure, ECG", "water_resistance": "5ATM + IP68"}, "processor": {"chipset": "Exynos W920", "ram": "1.5GB", "storage": "16GB"}}',
true, true),

-- Tablet with dynamic attributes
('prod-005', 'IPAD-AIR-5-64GB-WIFI', 'iPad Air (5th Generation) 64GB Wi-Fi', 'ipad-air-5th-gen-64gb-wifi',
'The iPad Air features the powerful M1 chip, 10.9-inch Liquid Retina display, and supports Apple Pencil and Magic Keyboard.', 
'Tablet with M1 chip and 10.9-inch display', 599.00, 649.00, 450.00, 0.461,
'{"length": 24.8, "width": 17.9, "height": 0.6, "unit": "cm"}',
'[{"url": "https://example.com/ipad-air-5.jpg", "alt": "iPad Air 5th Generation", "is_primary": true}]',
'["electronics", "tablet", "apple", "m1", "pencil-compatible"]',
'{"brand": "Apple", "model": "iPad Air", "generation": "5th", "storage": "64GB", "color": "Space Gray", "connectivity": "Wi-Fi only", "screen_size": "10.9 inches"}',
'{"display": {"type": "Liquid Retina", "resolution": "2360 x 1640", "technology": "True Tone", "lamination": "Fully laminated", "anti_reflective": "Anti-reflective coating"}, "processor": {"chip": "Apple M1", "cpu": "8-core CPU", "gpu": "8-core GPU", "neural_engine": "16-core Neural Engine"}, "camera": {"rear": "12MP Wide", "front": "12MP Ultra Wide", "features": "Smart HDR 3, 4K video recording"}, "battery": {"life": "Up to 10 hours", "charging": "USB-C charging"}, "connectivity": {"wifi": "Wi-Fi 6 (802.11ax)", "bluetooth": "5.0", "usb_c": "USB-C port"}, "accessories": {"apple_pencil": "Apple Pencil (2nd generation)", "keyboard": "Magic Keyboard, Smart Keyboard Folio"}}',
true, true);

-- ========================================
-- PRODUCT CATEGORIES RELATIONSHIPS
-- ========================================

INSERT INTO product_categories (product_id, category_id) VALUES
('prod-001', 'cat-002'), -- iPhone -> Smartphones
('prod-001', 'cat-001'), -- iPhone -> Electronics
('prod-002', 'cat-003'), -- MacBook -> Laptops
('prod-002', 'cat-001'), -- MacBook -> Electronics
('prod-003', 'cat-005'), -- AirPods -> Accessories
('prod-003', 'cat-001'), -- AirPods -> Electronics
('prod-004', 'cat-005'), -- Galaxy Watch -> Accessories
('prod-004', 'cat-001'), -- Galaxy Watch -> Electronics
('prod-005', 'cat-004'), -- iPad -> Tablets
('prod-005', 'cat-001'); -- iPad -> Electronics

-- ========================================
-- INVENTORY
-- ========================================

INSERT INTO inventory (product_id, quantity_available, quantity_reserved, reorder_level, reorder_quantity, location, warehouse_code) VALUES
('prod-001', 50, 0, 10, 25, 'Aisle 1, Shelf A', 'WH-NYC-01'),
('prod-002', 30, 0, 5, 15, 'Aisle 2, Shelf B', 'WH-NYC-01'),
('prod-003', 100, 0, 20, 50, 'Aisle 3, Shelf C', 'WH-NYC-01'),
('prod-004', 75, 0, 15, 30, 'Aisle 4, Shelf D', 'WH-NYC-01'),
('prod-005', 25, 0, 8, 20, 'Aisle 5, Shelf E', 'WH-NYC-01');

-- ========================================
-- PRODUCT REVIEWS
-- ========================================

INSERT INTO product_reviews (product_id, user_id, rating, title, review, is_verified_purchase, is_approved) VALUES
('prod-001', '550e8400-e29b-41d4-a716-446655440001', 5, 'Amazing Phone!', 'The iPhone 15 Pro is absolutely incredible. The camera quality is stunning and the titanium design feels premium. Battery life has been excellent too.', true, true),
('prod-001', '550e8400-e29b-41d4-a716-446655440002', 4, 'Great but Expensive', 'Love the phone and all the features, but the price is quite high. The performance is top-notch though.', true, true),
('prod-002', '550e8400-e29b-41d4-a716-446655440003', 5, 'Perfect Laptop for Work', 'The M2 chip is incredibly fast. This laptop handles everything I throw at it with ease. Highly recommend!', true, true),
('prod-003', '550e8400-e29b-41d4-a716-446655440001', 4, 'Great Noise Cancellation', 'The noise cancellation on these is fantastic. Much better than the previous generation. Battery life could be better though.', true, true),
('prod-004', '550e8400-e29b-41d4-a716-446655440002', 5, 'Best Smartwatch I''ve Owned', 'The health tracking features are amazing. Sleep coaching has really helped me improve my sleep quality.', true, true);

-- ========================================
-- ORDERS
-- ========================================

INSERT INTO orders (id, user_id, status, currency, subtotal, tax_amount, shipping_amount, discount_amount, total_amount, shipping_address, billing_address, notes) VALUES
('order-001', '550e8400-e29b-41d4-a716-446655440001', 'delivered', 'USD', 1248.00, 99.84, 15.00, 0.00, 1362.84,
'{"street_address_1": "123 Main St", "street_address_2": "", "city": "New York", "state": "NY", "postal_code": "10001", "country": "USA", "recipient_name": "John Doe"}',
'{"street_address_1": "123 Main St", "street_address_2": "", "city": "New York", "state": "NY", "postal_code": "10001", "country": "USA", "recipient_name": "John Doe"}',
'Please deliver after 5 PM.'),
('order-002', '550e8400-e29b-41d4-a716-446655440002', 'shipped', 'USD', 848.00, 67.84, 12.00, 50.00, 877.84,
'{"street_address_1": "456 Oak Ave", "street_address_2": "Apt 2B", "city": "Los Angeles", "state": "CA", "postal_code": "90001", "country": "USA", "recipient_name": "Jane Smith"}',
'{"street_address_1": "456 Oak Ave", "street_address_2": "Apt 2B", "city": "Los Angeles", "state": "CA", "postal_code": "90001", "country": "USA", "recipient_name": "Jane Smith"}',
'Gift wrapping requested.'),
('order-003', '550e8400-e29b-41d4-a716-446655440003', 'processing', 'USD', 878.00, 70.24, 15.00, 0.00, 963.24,
'{"street_address_1": "789 Pine Rd", "street_address_2": "", "city": "Chicago", "state": "IL", "postal_code": "60007", "country": "USA", "recipient_name": "Mike Wilson"}',
'{"street_address_1": "789 Pine Rd", "street_address_2": "", "city": "Chicago", "state": "IL", "postal_code": "60007", "country": "USA", "recipient_name": "Mike Wilson"}',
'Business customer - invoice required.');

-- ========================================
-- ORDER ITEMS
-- ========================================

INSERT INTO order_items (order_id, product_id, quantity, unit_price, total_price, product_snapshot) VALUES
-- Order 1 items
('order-001', 'prod-001', 1, 999.00, 999.00,
'{"id": "prod-001", "sku": "IPHONE15-128-BLK", "name": "iPhone 15 Pro 128GB Black", "price": 999.00, "attributes": {"brand": "Apple", "color": "Black", "storage": "128GB"}}'),
('order-001', 'prod-003', 1, 249.00, 249.00,
'{"id": "prod-003", "sku": "AIRPODS-PRO-2", "name": "AirPods Pro (2nd Generation)", "price": 249.00, "attributes": {"brand": "Apple", "model": "AirPods Pro", "generation": "2nd"}}'),

-- Order 2 items
('order-002', 'prod-002', 1, 1099.00, 1099.00,
'{"id": "prod-002", "sku": "MACBOOK-AIR-M2-256", "name": "MacBook Air 13" M2 256GB Midnight", "price": 1099.00, "attributes": {"brand": "Apple", "color": "Midnight", "storage": "256GB SSD"}}'),
('order-002', 'prod-005', 1, 599.00, 599.00,
'{"id": "prod-005", "sku": "IPAD-AIR-5-64GB-WIFI", "name": "iPad Air (5th Generation) 64GB Wi-Fi", "price": 599.00, "attributes": {"brand": "Apple", "storage": "64GB", "connectivity": "Wi-Fi"}}'),

-- Order 3 items
('order-003', 'prod-002', 1, 1099.00, 1099.00,
'{"id": "prod-002", "sku": "MACBOOK-AIR-M2-256", "name": "MacBook Air 13" M2 256GB Midnight", "price": 1099.00, "attributes": {"brand": "Apple", "color": "Midnight", "storage": "256GB SSD"}}'),
('order-003', 'prod-004', 1, 279.00, 279.00,
'{"id": "prod-004", "sku": "GALAXY-WATCH6-44MM", "name": "Samsung Galaxy Watch6 44mm Bluetooth", "price": 279.00, "attributes": {"brand": "Samsung", "size": "44mm", "color": "Graphite"}}');

-- ========================================
-- PAYMENTS
-- ========================================

INSERT INTO payments (order_id, payment_method, payment_status, amount, currency, transaction_id, payment_details, processed_at) VALUES
('order-001', 'credit_card', 'completed', 1362.84, 'USD', 'txn_1234567890', 
'{"card_type": "Visa", "last_four": "4242", "expiry": "12/25"}', '2024-01-15 10:30:00'),
('order-002', 'paypal', 'completed', 877.84, 'USD', 'paypal_txn_987654321', 
'{"paypal_email": "jane.smith@example.com", "payer_id": "payer_12345"}', '2024-01-20 14:15:00'),
('order-003', 'stripe', 'processing', 963.24, 'USD', 'ch_3abcdef123456', 
'{"card_type": "Mastercard", "last_four": "5555", "expiry": "09/24"}', '2024-01-25 09:45:00');

-- ========================================
-- INVENTORY TRANSACTIONS
-- ========================================

INSERT INTO inventory_transactions (inventory_id, transaction_type, quantity_change, quantity_before, quantity_after, reference_type, reference_id, notes, created_by) VALUES
-- Initial stock
((SELECT id FROM inventory WHERE product_id = 'prod-001'), 'purchase', 50, 0, 50, 'initial_stock', NULL, 'Initial inventory setup', '550e8400-e29b-41d4-a716-446655440001'),
((SELECT id FROM inventory WHERE product_id = 'prod-002'), 'purchase', 30, 0, 30, 'initial_stock', NULL, 'Initial inventory setup', '550e8400-e29b-41d4-a716-446655440001'),
((SELECT id FROM inventory WHERE product_id = 'prod-003'), 'purchase', 100, 0, 100, 'initial_stock', NULL, 'Initial inventory setup', '550e8400-e29b-41d4-a716-446655440001'),
((SELECT id FROM inventory WHERE product_id = 'prod-004'), 'purchase', 75, 0, 75, 'initial_stock', NULL, 'Initial inventory setup', '550e8400-e29b-41d4-a716-446655440001'),
((SELECT id FROM inventory WHERE product_id = 'prod-005'), 'purchase', 25, 0, 25, 'initial_stock', NULL, 'Initial inventory setup', '550e8400-e29b-41d4-a716-446655440001'),

-- Sales transactions
((SELECT id FROM inventory WHERE product_id = 'prod-001'), 'sale', -1, 50, 49, 'order', 'order-001', 'Sold iPhone 15 Pro', '550e8400-e29b-41d4-a716-446655440001'),
((SELECT id FROM inventory WHERE product_id = 'prod-003'), 'sale', -1, 100, 99, 'order', 'order-001', 'Sold AirPods Pro', '550e8400-e29b-41d4-a716-446655440001'),
((SELECT id FROM inventory WHERE product_id = 'prod-002'), 'sale', -1, 30, 29, 'order', 'order-002', 'Sold MacBook Air', '550e8400-e29b-41d4-a716-446655440001'),
((SELECT id FROM inventory WHERE product_id = 'prod-005'), 'sale', -1, 25, 24, 'order', 'order-002', 'Sold iPad Air', '550e8400-e29b-41d4-a716-446655440001'),
((SELECT id FROM inventory WHERE product_id = 'prod-002'), 'sale', -1, 29, 28, 'order', 'order-003', 'Sold MacBook Air', '550e8400-e29b-41d4-a716-446655440001'),
((SELECT id FROM inventory WHERE product_id = 'prod-004'), 'sale', -1, 75, 74, 'order', 'order-003', 'Sold Galaxy Watch', '550e8400-e29b-41d4-a716-446655440001');
