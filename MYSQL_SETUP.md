# SmartServe MySQL Database Setup Guide

## Quick Setup Steps

### 1. Start MySQL Server

First, ensure your MySQL server is running:

**macOS:**
```bash
mysql.server start
```

**Alternative (if MySQL was installed via Homebrew):**
```bash
brew services start mysql
```

### 2. Access MySQL

```bash
mysql -u root -p
```
Enter your MySQL root password when prompted. If you haven't set a password, just press Enter.

### 3. Run Initialization Script

**Option A: From MySQL Command Line**
```sql
source /Users/alaa/Desktop/new\ project/SmartServe-System/SmartServe\ System\ \(1\)/backend/scripts/init-database.sql
```

**Option B: From Terminal**
```bash
cd "/Users/alaa/Desktop/new project/SmartServe-System/SmartServe System (1)/backend"
mysql -u root -p < scripts/init-database.sql
```

### 4. Insert Sample Data

**Option A: From MySQL Command Line**
```sql
source /Users/alaa/Desktop/new\ project/SmartServe-System/SmartServe\ System\ \(1\)/backend/scripts/seed-data.sql
```

**Option B: From Terminal**
```bash
mysql -u root -p < scripts/seed-data.sql
```

### 5. Verify Setup

Login to MySQL and check:
```sql
USE smartserve_db;
SHOW TABLES;
SELECT COUNT(*) FROM ingredients;
SELECT COUNT(*) FROM sales_data;
```

You should see 8 tables and sample data in each.

## Updating .env File

If your MySQL configuration is different from the defaults, update the `.env` file:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=YOUR_MYSQL_PASSWORD
DB_NAME=smartserve_db
DB_PORT=3306
```

## Starting the Backend Server

After database setup is complete:

```bash
cd "/Users/alaa/Desktop/new project/SmartServe-System/SmartServe System (1)/backend"
npm start
```

You should see:
```
✅ MySQL Database Connected Successfully!
🚀 Server running on http://localhost:5000
```

## Test API Connection

Open a new terminal and test:
```bash
curl http://localhost:5000/api/health
curl http://localhost:5000/api/ingredients
```

## Common Issues

**Issue: "Access denied for user 'root'@'localhost'"**
- Solution: Update DB_PASSWORD in `.env` with your correct MySQL password

**Issue: "Can't connect to MySQL server"**
- Solution: Start MySQL server: `mysql.server start`

**Issue: "Database 'smartserve_db' doesn't exist"**
- Solution: Run the init-database.sql script again

**Issue: "Unknown database 'smartserve_db'"**
- Solution: The initialization script creates the database automatically. Make sure you ran init-database.sql

## Next Steps

Once the backend is running successfully, you can:
1. Update the frontend to connect to the API
2. Test all endpoints via the frontend UI
3. Start developing new features
