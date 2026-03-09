// server.js - AVM Bags & Novelties Backend
const express = require('express');
const session = require('express-session');
const cors = require('cors');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors({ origin: true, credentials: true }));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Session configuration
app.use(session({
  secret: process.env.SESSION_SECRET || 'avm-bags-secret-key-2024',
  resave: false,
  saveUninitialized: false,
  cookie: {
    secure: false, // Set true in production with HTTPS
    httpOnly: true,
    maxAge: 1000 * 60 * 60 * 8 // 8 hours
  }
}));

// Static files
app.use(express.static(path.join(__dirname, 'public')));
app.use('/admin', express.static(path.join(__dirname, 'admin')));
app.use('/uploads', express.static(path.join(__dirname, 'uploads')));

// API Routes
app.use('/auth', require('./routes/auth'));
app.use('/products', require('./routes/products'));

// Convenience aliases matching the spec
app.post('/add-product', (req, res, next) => {
  req.url = '/add-product';
  require('./routes/products')(req, res, next);
});

// Serve frontend pages
app.get('/', (req, res) => res.sendFile(path.join(__dirname, 'public', 'index.html')));
app.get('/admin', (req, res) => res.redirect('/admin/login.html'));

// 404 handler
app.use((req, res) => {
  res.status(404).json({ error: 'Route not found' });
});

// Error handler
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ error: err.message || 'Internal server error' });
});

app.listen(PORT, () => {
  console.log(`\n🛍️  AVM Bags & Novelties Server`);
  console.log(`🚀  Running at: http://localhost:${PORT}`);
  console.log(`🔧  Admin Panel: http://localhost:${PORT}/admin/login.html`);
  console.log(`📦  API Base:    http://localhost:${PORT}/products\n`);
});
