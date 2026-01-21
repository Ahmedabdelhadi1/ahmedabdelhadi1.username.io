# SmartServe Backend API

Backend server for SmartServe Restaurant Management System built with Node.js, Express, and MySQL.

## Prerequisites

- Node.js (v14 or higher)
- MySQL Server (v5.7 or higher)
- npm or yarn package manager

## Installation

1. **Install Dependencies**
   ```bash
   cd backend
   npm install
   ```

2. **Configure Environment Variables**
   
   Edit the `.env` file with your MySQL credentials:
   ```env
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=your_password
   DB_NAME=smartserve_db
   DB_PORT=3306
   PORT=5000
   ```

3. **Initialize Database**
   
   Run the initialization script to create the database and tables:
   ```bash
   mysql -u root -p < scripts/init-database.sql
   ```
   
   Or if you prefer, you can run it directly in MySQL:
   ```bash
   mysql -u root -p
   source scripts/init-database.sql
   ```

4. **Seed Sample Data**
   
   Insert sample data for testing:
   ```bash
   mysql -u root -p < scripts/seed-data.sql
   ```

## Running the Server

**Development Mode:**
```bash
npm run dev
```

**Production Mode:**
```bash
npm start
```

The server will start on `http://localhost:5000`

## API Endpoints

### Users
- `POST /api/users/login` - User login
- `GET /api/users/:id` - Get user details
- `PUT /api/users/:id` - Update user profile

### Ingredients
- `GET /api/ingredients` - Get all ingredients
- `GET /api/ingredients/low-stock` - Get low stock items
- `GET /api/ingredients/:id` - Get single ingredient
- `POST /api/ingredients` - Add new ingredient
- `PUT /api/ingredients/:id` - Update ingredient
- `DELETE /api/ingredients/:id` - Delete ingredient

### Sales
- `GET /api/sales` - Get all sales data
- `GET /api/sales/chart-data` - Get sales chart data (last 30 days)
- `GET /api/sales/top-meals` - Get top selling meals
- `GET /api/sales/revenue` - Get revenue summary
- `POST /api/sales` - Record new sale

### Orders
- `GET /api/orders` - Get all orders
- `GET /api/orders/pending` - Get pending orders
- `GET /api/orders/completed` - Get completed orders
- `GET /api/orders/:id` - Get order details
- `POST /api/orders` - Create new order
- `PUT /api/orders/:id/status` - Update order status

### Suppliers
- `GET /api/suppliers` - Get all suppliers
- `GET /api/suppliers/:id` - Get supplier details
- `POST /api/suppliers` - Add new supplier
- `PUT /api/suppliers/:id` - Update supplier

### Wastage
- `GET /api/wastage` - Get all wastage logs
- `GET /api/wastage/summary` - Get wastage summary
- `POST /api/wastage` - Record wastage

### Reports
- `GET /api/reports/sales` - Sales report data
- `GET /api/reports/usage` - Ingredient usage report
- `GET /api/reports/wastage` - Wastage report

## Testing the API

You can test the API using curl, Postman, or the built-in endpoints:

**Health Check:**
```bash
curl http://localhost:5000/api/health
```

**Get All Ingredients:**
```bash
curl http://localhost:5000/api/ingredients
```

**Login:**
```bash
curl -X POST http://localhost:5000/api/users/login \
  -H "Content-Type: application/json" \
  -d '{"email":"owner@smartserve.com","role":"owner"}'
```

## Database Schema

The database includes the following tables:
- `users` - User accounts and authentication
- `suppliers` - Supplier information
- `ingredients` - Inventory items
- `meal_items` - Menu items
- `sales_data` - Sales transactions
- `wastage_log` - Food wastage records
- `orders` - Supplier orders
- `order_items` - Order line items

See `scripts/init-database.sql` for complete schema.

## Troubleshooting

**Connection Error:**
- Verify MySQL server is running: `mysql.server status` or `sudo systemctl status mysql`
- Check credentials in `.env` file
- Ensure database exists: `SHOW DATABASES;` in MySQL

**Port Already in Use:**
- Change PORT in `.env` file to a different port (e.g., 5001)

**Module Not Found:**
- Run `npm install` again to ensure all dependencies are installed

## Development

The backend uses:
- **Express.js** - Web framework
- **mysql2** - MySQL client with Promise support
- **cors** - Cross-Origin Resource Sharing
- **dotenv** - Environment variable management
- **bcrypt** - Password hashing
- **nodemon** - Auto-restart during development

## License

MIT
