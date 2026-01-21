const mysql = require('mysql2/promise');
const fs = require('fs');
const path = require('path');
require('dotenv').config();

async function setupDatabase() {
    console.log('🔧 SmartServe Database Setup');
    console.log('================================\n');

    try {
        // Connect to MySQL without selecting a database
        const connection = await mysql.createConnection({
            host: process.env.DB_HOST || 'localhost',
            user: process.env.DB_USER || 'root',
            password: process.env.DB_PASSWORD || '',
            port: process.env.DB_PORT || 3306,
            multipleStatements: true
        });

        console.log('✅ Connected to MySQL server');

        // Read and execute init script
        const initScript = fs.readFileSync(
            path.join(__dirname, 'scripts', 'init-database.sql'),
            'utf8'
        );

        console.log('📝 Creating database and tables...');
        await connection.query(initScript);
        console.log('✅ Database and tables created successfully!');

        // Read and execute seed script
        const seedScript = fs.readFileSync(
            path.join(__dirname, 'scripts', 'seed-data.sql'),
            'utf8'
        );

        console.log('📝 Inserting sample data...');
        await connection.query(seedScript);
        console.log('✅ Sample data inserted successfully!');

        // Verify setup
        const [tables] = await connection.query(
            'SELECT TABLE_NAME FROM information_schema.TABLES WHERE TABLE_SCHEMA = ?',
            [process.env.DB_NAME || 'smartserve_db']
        );

        console.log('\n📊 Database Setup Complete!');
        console.log('================================');
        console.log(`Database: ${process.env.DB_NAME || 'smartserve_db'}`);
        console.log(`Tables created: ${tables.length}`);
        console.log('\nTables:');
        tables.forEach(table => {
            console.log(`  - ${table.TABLE_NAME}`);
        });

        // Get sample counts
        await connection.query(`USE ${process.env.DB_NAME || 'smartserve_db'}`);

        const [userCount] = await connection.query('SELECT COUNT(*) as count FROM users');
        const [ingredientCount] = await connection.query('SELECT COUNT(*) as count FROM ingredients');
        const [salesCount] = await connection.query('SELECT COUNT(*) as count FROM sales_data');
        const [orderCount] = await connection.query('SELECT COUNT(*) as count FROM orders');

        console.log('\nSample Data:');
        console.log(`  - Users: ${userCount[0].count}`);
        console.log(`  - Ingredients: ${ingredientCount[0].count}`);
        console.log(`  - Sales Records: ${salesCount[0].count}`);
        console.log(`  - Orders: ${orderCount[0].count}`);

        console.log('\n✨ Setup successful! You can now start the server with: npm start');

        await connection.end();
    } catch (error) {
        console.error('\n❌ Setup failed:', error.message);

        if (error.code === 'ER_ACCESS_DENIED_ERROR') {
            console.log('\n💡 Fix: Update your MySQL credentials in the .env file');
            console.log('   DB_USER=root');
            console.log('   DB_PASSWORD=your_mysql_password');
        } else if (error.code === 'ECONNREFUSED') {
            console.log('\n💡 Fix: Start your MySQL server first');
            console.log('   macOS: mysql.server start');
            console.log('   or: brew services start mysql');
        } else {
            console.log('\n💡 Check your .env file and MySQL configuration');
        }

        process.exit(1);
    }
}

setupDatabase();
