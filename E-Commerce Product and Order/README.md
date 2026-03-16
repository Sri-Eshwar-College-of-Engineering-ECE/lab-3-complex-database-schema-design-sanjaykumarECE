# E-Commerce Product and Order Management System

A comprehensive PostgreSQL database schema for an e-commerce platform featuring dynamic product attributes using JSONB, complete relational integrity, and scalable design patterns.

## 🚀 Key Features

### Dynamic Product Attributes
- **JSONB Fields**: Flexible product attributes, specifications, and metadata
- **Schema Flexibility**: Add new product properties without schema changes
- **Performance Optimized**: GIN indexes on JSONB columns for fast querying
- **Structured Data**: Organized storage for dimensions, images, tags, and specifications

### Core Entities
- **Users**: Comprehensive user management with addresses and verification
- **Products**: Rich product catalog with dynamic attributes
- **Categories**: Hierarchical category structure
- **Orders**: Complete order lifecycle management
- **Payments**: Multi-gateway payment processing
- **Inventory**: Real-time inventory tracking with transaction history

### Data Integrity
- **Foreign Key Constraints**: Maintains relational integrity
- **Check Constraints**: Validates data at the database level
- **Unique Constraints**: Prevents duplicate data
- **Triggers**: Automatic timestamp updates and order number generation

## 📁 Files Structure

```
E-Commerce Product and Order/
├── schema.sql           # Complete database schema
├── sample_data.sql      # Sample data for testing
└── README.md           # This documentation
```

## 🗄️ Database Schema Overview

### Core Tables

#### Users & Authentication
- **users**: User accounts with verification status
- **user_addresses**: Multiple shipping/billing addresses per user

#### Product Catalog
- **products**: Products with dynamic JSONB attributes
- **categories**: Hierarchical category structure
- **product_categories**: Many-to-many relationship
- **product_reviews**: Customer reviews and ratings

#### Order Management
- **orders**: Order headers with status tracking
- **order_items**: Line items with product snapshots
- **payments**: Payment processing with multiple gateways

#### Inventory Management
- **inventory**: Current stock levels and locations
- **inventory_transactions**: Complete audit trail

### Dynamic Attributes Schema

The `products` table uses JSONB for flexible attribute storage:

```sql
-- Product attributes (brand, color, size, etc.)
attributes JSONB
-- Example: {"brand": "Apple", "color": "Black", "storage": "128GB"}

-- Technical specifications
specifications JSONB
-- Example: {"display": {"resolution": "2560x1664", "type": "Liquid Retina"}}

-- Product images
images JSONB
-- Example: [{"url": "...", "alt": "...", "is_primary": true}]

-- Product tags
tags JSONB
-- Example: ["electronics", "smartphone", "5g"]
```

### Performance Indexes

- **GIN Indexes**: On all JSONB columns for fast JSON queries
- **B-tree Indexes**: On frequently queried columns
- **Composite Indexes**: Optimized for common query patterns

## 🚀 Getting Started

### Prerequisites
- PostgreSQL 12+ (JSONB support required)
- Basic SQL knowledge

### Installation

1. **Create Database**
   ```sql
   CREATE DATABASE ecommerce_db;
   ```

2. **Execute Schema**
   ```bash
   psql -d ecommerce_db -f schema.sql
   ```

3. **Load Sample Data** (optional)
   ```bash
   psql -d ecommerce_db -f sample_data.sql
   ```

## 📊 Sample Queries

### Query Products with Dynamic Attributes

```sql
-- Find all black smartphones
SELECT name, price, attributes->>'brand' as brand, attributes->>'color' as color
FROM products 
WHERE attributes->>'color' = 'Black' 
  AND tags @> '["smartphone"]';

-- Search within specifications
SELECT name, specifications->>'display' as display_info
FROM products 
WHERE specifications->'display'->>'type' = 'Super Retina XDR';
```

### Inventory Management

```sql
-- Low stock alerts
SELECT p.name, i.quantity_available, i.reorder_level
FROM inventory i
JOIN products p ON i.product_id = p.id
WHERE i.quantity_available <= i.reorder_level;

-- Inventory transaction history
SELECT it.transaction_type, it.quantity_change, it.notes, it.created_at
FROM inventory_transactions it
JOIN inventory i ON it.inventory_id = i.id
JOIN products p ON i.product_id = p.id
WHERE p.sku = 'IPHONE15-128-BLK'
ORDER BY it.created_at DESC;
```

### Order Analytics

```sql
-- Order summary by status
SELECT status, COUNT(*) as order_count, SUM(total_amount) as total_revenue
FROM orders
GROUP BY status;

-- Customer lifetime value
SELECT 
    u.email,
    COUNT(o.id) as total_orders,
    SUM(o.total_amount) as total_spent
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.email
ORDER BY total_spent DESC;
```

### Product Performance

```sql
-- Top-rated products
SELECT 
    p.name,
    AVG(pr.rating) as avg_rating,
    COUNT(pr.id) as review_count
FROM products p
LEFT JOIN product_reviews pr ON p.id = pr.product_id
WHERE pr.is_approved = true
GROUP BY p.id, p.name
HAVING COUNT(pr.id) > 0
ORDER BY avg_rating DESC;

-- Sales by category
SELECT 
    c.name as category,
    COUNT(oi.id) as items_sold,
    SUM(oi.total_price) as revenue
FROM categories c
JOIN product_categories pc ON c.id = pc.category_id
JOIN products p ON pc.product_id = p.id
JOIN order_items oi ON p.id = oi.product_id
JOIN orders o ON oi.order_id = o.id
WHERE o.status = 'delivered'
GROUP BY c.id, c.name
ORDER BY revenue DESC;
```

## 🔧 Advanced Features

### Database Views

The schema includes optimized views for common queries:

- **product_summary**: Products with ratings, reviews, and stock info
- **order_summary**: Orders with payment status and user details
- **inventory_status**: Current inventory levels with stock status

### Triggers

- **updated_at**: Automatic timestamp updates
- **order_number**: Auto-generation of unique order numbers

### JSONB Query Examples

```sql
-- Products with specific attributes
SELECT * FROM products 
WHERE attributes @> '{"brand": "Apple"}';

-- Products with price range and specific features
SELECT name, price, attributes
FROM products 
WHERE price BETWEEN 500 AND 1500
  AND specifications->'camera'->>'main' LIKE '%48MP%';

-- Update product attributes
UPDATE products 
SET attributes = jsonb_set(attributes, '{warranty}', '"2 years"')
WHERE sku = 'IPHONE15-128-BLK';
```

## 🎯 Use Cases Demonstrated

### 1. Flexible Product Catalog
- Electronics with varying specifications
- Clothing with size/color variants
- Digital products vs physical products

### 2. Complete Order Lifecycle
- Order placement and confirmation
- Payment processing with multiple methods
- Inventory reservation and fulfillment
- Shipping and delivery tracking

### 3. Customer Management
- User registration and verification
- Multiple address management
- Order history and tracking

### 4. Inventory Control
- Real-time stock tracking
- Automatic reorder notifications
- Complete audit trail
- Multi-warehouse support

### 5. Analytics and Reporting
- Sales performance by category
- Customer lifetime value
- Product ratings and reviews
- Inventory turnover analysis

## 🛡️ Data Consistency Features

### Constraints
- **Check Constraints**: Price validation, rating ranges, status enums
- **Foreign Keys**: Referential integrity across all relationships
- **Unique Constraints**: Prevent duplicate SKUs, emails, slugs

### Transactions
- **ACID Compliance**: All operations maintain data consistency
- **Inventory Transactions**: Complete audit trail with before/after values
- **Order Snapshots**: Product data preserved at time of purchase

## 📈 Scalability Considerations

### Performance Optimizations
- **Strategic Indexing**: Optimized for common query patterns
- **JSONB GIN Indexes**: Fast JSON attribute queries
- **Partitioning Ready**: Tables designed for future partitioning

### Data Archival
- **Transaction History**: Separate table for historical data
- **Soft Deletes**: Status-based instead of hard deletes
- **Audit Trails**: Complete change tracking

## 🔍 Schema Validation

The schema enforces data consistency through:

1. **Type Safety**: Appropriate data types for all fields
2. **Null Constraints**: Required fields are enforced
3. **Default Values**: Sensible defaults for optional fields
4. **Enum Constraints**: Limited values for status fields
5. **Business Rules**: Check constraints for business logic

## 📚 Additional Resources

- [PostgreSQL JSONB Documentation](https://www.postgresql.org/docs/current/datatype-json.html)
- [Database Indexing Best Practices](https://www.postgresql.org/docs/current/indexes.html)
- [E-Commerce Database Design Patterns](https://github.com/topics/ecommerce-database)

---

**Note**: This schema is production-ready and demonstrates advanced PostgreSQL features including JSONB for flexible attribute management, comprehensive indexing strategies, and robust data integrity constraints.
