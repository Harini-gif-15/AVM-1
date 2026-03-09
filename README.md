# AVM Bags & Novelties — Ecommerce System

## Quick Start

### 1. Install dependencies
```bash
npm install
```

### 2. Set up the database
- Import `database.sql` into MySQL:
  ```bash
  mysql -u root -p < database.sql
  ```

### 3. Configure environment
```bash
cp .env.example .env
# Edit .env with your database credentials
```

### 4. Start the server
```bash
npm start
# or for development with auto-reload:
npm run dev
```

### 5. Open in browser
- **Shop**: http://localhost:3000
- **Admin**: http://localhost:3000/admin/login.html

## Default Admin Credentials
- **Username:** `admin`
- **Password:** `admin123`

> ⚠️ Change this password in production!

## API Endpoints

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| GET | `/api/products` | Public | List all products |
| GET | `/api/products/:id` | Public | Get single product |
| POST | `/api/add-product` | Admin | Add new product |
| PUT | `/api/update-product/:id` | Admin | Update product |
| DELETE | `/api/delete-product/:id` | Admin | Delete product |
| PATCH | `/api/:id/stock` | Admin | Update stock only |
| POST | `/api/admin/login` | Public | Admin login |

## Folder Structure
```
avm-bags/
├── admin/                  # Admin panel HTML pages
│   ├── login.html
│   ├── dashboard.html
│   ├── add-product.html
│   └── manage-products.html
├── public/                 # Public shop frontend
│   └── index.html
├── server/                 # Node.js backend
│   ├── index.js            # Express entry point
│   ├── db.js               # MySQL connection pool
│   ├── uploads/            # Uploaded product images
│   ├── middleware/
│   │   └── auth.js         # JWT middleware
│   └── routes/
│       ├── auth.js         # Admin login route
│       └── products.js     # Product CRUD routes
├── database.sql            # DB setup script
├── package.json
└── .env.example
```
