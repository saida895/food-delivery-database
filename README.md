# Online Food Delivery Database

A MySQL database for an online food delivery app, designed from scratch as the SQL Part Project at Route Upskill Academy. It stores customers, restaurants, their menus, and the orders customers place.

## Project Structure

```
food-delivery-database/
├── food_delivery.sql
├── er_diagram.png
└── README.md
```

## Tables

| Table | Purpose |
|---|---|
| `customers` | People who place orders (name, phone, email, city) |
| `restaurants` | Restaurants on the app (name, phone, city, cuisine type, rating, open status) |
| `menu_items` | Dishes sold by each restaurant (name, category, price, availability) |
| `orders` | Each order placed by a customer at a restaurant (date and time, status) |
| `order_items` | The dishes and quantities inside each order |

## Relationships

- One customer can place many orders (`orders.customer_id` -> `customers.customer_id`)
- One restaurant can receive many orders (`orders.restaurant_id` -> `restaurants.restaurant_id`)
- One restaurant has many menu items (`menu_items.restaurant_id` -> `restaurants.restaurant_id`)
- One order can contain many items (`order_items.order_id` -> `orders.order_id`)
- One menu item can appear in many orders (`order_items.item_id` -> `menu_items.item_id`)

`order_items` links `orders` and `menu_items`, so each fact is stored in only one place.

## ER Diagram

![ER Diagram](sqlpartprojectER.png)

## Design Highlights

- **Primary keys** with `AUTO_INCREMENT` on every table
- **Foreign keys** linking all related tables
- **Constraints:** `NOT NULL`, `UNIQUE`, `DEFAULT` and `CHECK` (for example, rating between 0 and 5, quantity greater than 0)
- **Data types chosen for the data:** `DECIMAL` for prices and ratings, `DATETIME` for order time, `ENUM` for order status, `BOOLEAN` for open and available flags, `VARCHAR` for phone numbers

## How to Run

1. Open MySQL Workbench and connect to your MySQL server.
2. Open `food_delivery.sql`.
3. Run the whole script. It creates the database, builds all 5 tables, and inserts sample data (at least 5 rows per table).
4. Check the data:

```sql
SHOW TABLES;
SELECT * FROM customers;
```

## Sample Query

Number of orders in each status:

```sql
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;
```

## Tools Used

- MySQL
- MySQL Workbench (database design and ER diagram)

## Author

Saida
