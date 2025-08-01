# Python REST API Documentation

## Overview
This is a FastAPI-based REST API with MySQL backend, JWT authentication, and Docker containerization.

- **Base URL**: `http://localhost:8000`
- **Authentication**: JWT Bearer tokens (5-minute expiry)
- **Database**: MySQL 8.0
- **Documentation**: Available at `http://localhost:8000/docs` (Swagger UI) and `http://localhost:8000/redoc`

## Quick Start

### 1. Start the Services
```bash
# Start MySQL container
sudo docker run -d --name mysql-db \
  --network python-api-network \
  -e MYSQL_ROOT_PASSWORD=rootpassword \
  -e MYSQL_DATABASE=fastapi_db \
  -e MYSQL_USER=user \
  -e MYSQL_PASSWORD=password \
  -p 3306:3306 \
  mysql:8.0

# Start API container
sudo docker run -d --name python-api \
  --network python-api-network \
  -p 8000:8000 \
  python-rest-api
```

### 2. Test the API
```bash
chmod +x test_api.sh
./test_api.sh
```

## Authentication

### Register User
```bash
curl -X POST "http://localhost:8000/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "your_username",
    "email": "your_email@example.com",
    "password": "your_password"
  }'
```

### Login
```bash
curl -X POST "http://localhost:8000/auth/login" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=your_username&password=your_password"
```

**Response includes:**
- `access_token`: Use in Authorization header (expires in 5 minutes)
- `refresh_token`: For token renewal (expires in 7 days)
- `token_type`: "bearer"

### Using Authentication
Add to all protected endpoints:
```bash
-H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

## API Endpoints

### Health Check
```bash
# Check API status
GET /health
curl -X GET "http://localhost:8000/health"
```

### Users

#### Get Current User Profile
```bash
GET /users/me
curl -X GET "http://localhost:8000/users/me" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

### Categories

#### Create Category
```bash
POST /categories/
curl -X POST "http://localhost:8000/categories/" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "name": "Electronics",
    "description": "Electronic products and gadgets"
  }'
```

#### Get All Categories
```bash
GET /categories/
curl -X GET "http://localhost:8000/categories/"
```

#### Get Category by ID
```bash
GET /categories/{id}
curl -X GET "http://localhost:8000/categories/1"
```

#### Update Category
```bash
PUT /categories/{id}
curl -X PUT "http://localhost:8000/categories/1" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "name": "Updated Electronics",
    "description": "Updated description"
  }'
```

#### Delete Category
```bash
DELETE /categories/{id}
curl -X DELETE "http://localhost:8000/categories/1" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

### Products

#### Create Product
```bash
POST /products/
curl -X POST "http://localhost:8000/products/" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "name": "iPhone 15",
    "description": "Latest iPhone model",
    "price": 999.99,
    "stock_quantity": 10,
    "category_id": 1
  }'
```

#### Get All Products
```bash
GET /products/
curl -X GET "http://localhost:8000/products/"
```

#### Get Product by ID
```bash
GET /products/{id}
curl -X GET "http://localhost:8000/products/1"
```

#### Update Product
```bash
PUT /products/{id}
curl -X PUT "http://localhost:8000/products/1" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "name": "iPhone 15 Pro",
    "description": "Updated iPhone model",
    "price": 1099.99,
    "stock_quantity": 15
  }'
```

#### Delete Product
```bash
DELETE /products/{id}
curl -X DELETE "http://localhost:8000/products/1" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

### Posts

#### Create Post
```bash
POST /posts/
curl -X POST "http://localhost:8000/posts/" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "title": "My Blog Post",
    "content": "This is the content of my blog post.",
    "is_published": true
  }'
```

#### Get All Posts
```bash
GET /posts/
curl -X GET "http://localhost:8000/posts/"
```

#### Get Post by ID
```bash
GET /posts/{id}
curl -X GET "http://localhost:8000/posts/1"
```

#### Update Post
```bash
PUT /posts/{id}
curl -X PUT "http://localhost:8000/posts/1" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "title": "Updated Post Title",
    "content": "Updated content",
    "is_published": true
  }'
```

#### Delete Post
```bash
DELETE /posts/{id}
curl -X DELETE "http://localhost:8000/posts/1" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

### Orders

#### Create Order
```bash
POST /orders/
curl -X POST "http://localhost:8000/orders/" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "items": [
      {
        "product_id": 1,
        "quantity": 2,
        "price": 999.99
      }
    ]
  }'
```

#### Get User Orders
```bash
GET /orders/
curl -X GET "http://localhost:8000/orders/" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

#### Get Order by ID
```bash
GET /orders/{id}
curl -X GET "http://localhost:8000/orders/1" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

#### Update Order Status
```bash
PUT /orders/{id}
curl -X PUT "http://localhost:8000/orders/1" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -d '{
    "status": "completed"
  }'
```

#### Delete Order
```bash
DELETE /orders/{id}
curl -X DELETE "http://localhost:8000/orders/1" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

## Data Models

### User
- `id`: Integer (auto-generated)
- `username`: String (unique)
- `email`: String (unique)
- `is_active`: Boolean
- `created_at`: DateTime
- `updated_at`: DateTime

### Category
- `id`: Integer (auto-generated)
- `name`: String
- `description`: String
- `created_at`: DateTime
- `updated_at`: DateTime

### Product
- `id`: Integer (auto-generated)
- `name`: String
- `description`: String
- `price`: Decimal
- `stock_quantity`: Integer
- `category_id`: Integer (foreign key)
- `is_active`: Boolean
- `created_at`: DateTime
- `updated_at`: DateTime

### Post
- `id`: Integer (auto-generated)
- `title`: String
- `content`: Text
- `author_id`: Integer (foreign key)
- `is_published`: Boolean
- `created_at`: DateTime
- `updated_at`: DateTime

### Order
- `id`: Integer (auto-generated)
- `user_id`: Integer (foreign key)
- `total_amount`: Decimal (calculated)
- `status`: String (pending, completed, cancelled)
- `created_at`: DateTime
- `updated_at`: DateTime

### OrderItem
- `id`: Integer (auto-generated)
- `product_id`: Integer (foreign key)
- `quantity`: Integer
- `price`: Decimal (at time of order)

## Error Responses

### Common HTTP Status Codes
- `200`: Success
- `201`: Created
- `400`: Bad Request
- `401`: Unauthorized (missing or invalid token)
- `403`: Forbidden (insufficient permissions)
- `404`: Not Found
- `422`: Validation Error
- `500`: Internal Server Error

### Authentication Errors
```json
{
  "detail": "Not authenticated"
}
```

### Validation Errors
```json
{
  "detail": [
    {
      "type": "missing",
      "loc": ["body", "name"],
      "msg": "Field required"
    }
  ]
}
```

### Business Logic Errors
```json
{
  "detail": "Insufficient stock for product iPhone 15"
}
```

## Environment Variables

### API Configuration (config.py)
- `SECRET_KEY`: JWT signing key
- `ACCESS_TOKEN_EXPIRE_MINUTES`: Token expiry (default: 5)
- `REFRESH_TOKEN_EXPIRE_DAYS`: Refresh token expiry (default: 7)
- `DATABASE_URL`: MySQL connection string

### Docker Environment
- `MYSQL_ROOT_PASSWORD`: MySQL root password
- `MYSQL_DATABASE`: Database name
- `MYSQL_USER`: MySQL user
- `MYSQL_PASSWORD`: MySQL password

## Development Tools

### Interactive API Testing
- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

### Automated Testing
```bash
# Run the comprehensive test script
./test_api.sh
```

### Container Management
```bash
# View running containers
sudo docker ps

# View logs
sudo docker logs python-api
sudo docker logs mysql-db

# Stop containers
sudo docker stop python-api mysql-db

# Remove containers
sudo docker rm python-api mysql-db
```

## Security Features

- **Password Hashing**: bcrypt with salt
- **JWT Tokens**: Short-lived access tokens (5 minutes)
- **Refresh Tokens**: Long-lived for token renewal (7 days)
- **CORS**: Configured for cross-origin requests
- **Input Validation**: Pydantic schemas for all requests
- **SQL Injection Protection**: SQLAlchemy ORM prevents direct SQL
- **Authorization**: Role-based access to protected endpoints

## Performance Features

- **Connection Pooling**: SQLAlchemy manages database connections
- **Async Support**: FastAPI supports async operations
- **Automatic Documentation**: Generated from code annotations
- **Request/Response Caching**: Can be added with Redis
- **Database Indexing**: On frequently queried fields

## Deployment Notes

- **Production**: Use environment variables for sensitive data
- **Database**: Use managed MySQL service for production
- **Load Balancing**: Deploy multiple API instances behind load balancer
- **Monitoring**: Add logging and health check endpoints
- **SSL/TLS**: Use HTTPS in production environment
