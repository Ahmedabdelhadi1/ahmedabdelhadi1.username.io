const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
require('dotenv').config();

const { testConnection } = require('./config/database');

// Import routes
const usersRoutes = require('./routes/users');
const ingredientsRoutes = require('./routes/ingredients');
const salesRoutes = require('./routes/sales');
const ordersRoutes = require('./routes/orders');
const suppliersRoutes = require('./routes/suppliers');
const wastageRoutes = require('./routes/wastage');
const reportsRoutes = require('./routes/reports');

const app = express();
const PORT = process.env.PORT || 5000;

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// API Routes
app.use('/api/users', usersRoutes);
app.use('/api/ingredients', ingredientsRoutes);
app.use('/api/sales', salesRoutes);
app.use('/api/orders', ordersRoutes);
app.use('/api/suppliers', suppliersRoutes);
app.use('/api/wastage', wastageRoutes);
app.use('/api/reports', reportsRoutes);

// Health check endpoint
app.get('/api/health', (req, res) => {
    res.json({ status: 'OK', message: 'SmartServe API is running' });
});

// Root endpoint
app.get('/', (req, res) => {
    res.json({
        message: 'SmartServe API Server',
        version: '1.0.0',
        endpoints: [
            '/api/users',
            '/api/ingredients',
            '/api/sales',
            '/api/orders',
            '/api/suppliers',
            '/api/wastage',
            '/api/reports'
        ]
    });
});

// Error handling middleware
app.use((err, req, res, next) => {
    console.error(err.stack);
    res.status(500).json({
        error: 'Something went wrong!',
        message: err.message
    });
});

// Start server and test database connection
const startServer = async () => {
    const dbConnected = await testConnection();

    if (!dbConnected) {
        console.error('⚠️  Warning: Database connection failed. Please check your MySQL configuration.');
        console.log('Server will continue but database operations will fail.');
    }

    app.listen(PORT, () => {
        console.log(`🚀 Server running on http://localhost:${PORT}`);
        console.log(`📊 API Documentation: http://localhost:${PORT}/`);
    });
};

startServer();
