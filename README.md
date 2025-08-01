# Python REST API with JWT Authentication

A comprehensive REST API built with FastAPI, SQLAlchemy, MySQL, and JWT authentication, fully containerized with Docker.

## Features

- **FastAPI** framework with automatic API documentation
- **JWT Authentication** with configurable token expiry (default: 5 minutes)
- **MySQL Database** with SQLAlchemy ORM
- **4 CRUD Objects**:
  - Users (with authentication)
  - Categories
  - Products (with category relationships)
  - Posts (user-authored content)
  - Orders (with order items and stock management)
- **Docker & Docker Compose** for easy deployment
- **phpMyAdmin** for database management
- **CORS** middleware for cross-origin requests

## Quick Start

### Using Docker (Recommended)

1. Clone the repository and navigate to the project directory
2. Ensure Docker is installed and your user has Docker permissions:
   ```bash
   # Add user to docker group (if needed)
   sudo usermod -aG docker $USER
   # Log out and log back in, or run:
   newgrp docker
   ```
3. Start the services:
   ```bash
   ./start.sh
   ```
   Or manually:
   ```bash
   docker compose up -d
   ```

The API will be available at:
- **API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs
- **phpMyAdmin**: http://localhost:8080

### Manual Setup

1. Install Python 3.11+ and MySQL
2. Run the development setup script:
   ```bash
   ./setup_dev.sh
   ```
3. Update the `.env` file with your MySQL connection details
4. Activate the virtual environment and run:
   ```bash
   source venv/bin/activate
   uvicorn app.main:app --reload
   ```

## API Endpoints

### Authentication
- `POST /auth/register` - Register a new user
- `POST /auth/login` - Login and get JWT tokens
- `POST /auth/refresh` - Refresh access token

### Users
- `GET /users/` - Get all users
- `GET /users/me` - Get current user profile
- `GET /users/{user_id}` - Get user by ID
- `PUT /users/{user_id}` - Update user profile
- `DELETE /users/{user_id}` - Delete user account

### Categories
- `GET /categories/` - Get all categories
- `GET /categories/{category_id}` - Get category by ID
- `POST /categories/` - Create new category (requires auth)
- `PUT /categories/{category_id}` - Update category (requires auth)
- `DELETE /categories/{category_id}` - Delete category (requires auth)

### Products
- `GET /products/` - Get all products (with optional category filter)
- `GET /products/{product_id}` - Get product by ID
- `POST /products/` - Create new product (requires auth)
- `PUT /products/{product_id}` - Update product (requires auth)
- `DELETE /products/{product_id}` - Delete product (requires auth)

### Posts
- `GET /posts/` - Get all posts (with optional author filter)
- `GET /posts/my-posts` - Get current user's posts (requires auth)
- `GET /posts/{post_id}` - Get post by ID
- `POST /posts/` - Create new post (requires auth)
- `PUT /posts/{post_id}` - Update post (requires auth, author only)
- `DELETE /posts/{post_id}` - Delete post (requires auth, author only)

### Orders
- `GET /orders/` - Get user's orders (requires auth)
- `GET /orders/{order_id}` - Get order by ID (requires auth, owner only)
- `POST /orders/` - Create new order (requires auth)
- `PUT /orders/{order_id}` - Update order status (requires auth, owner only)
- `DELETE /orders/{order_id}` - Delete order (requires auth, owner only)

## JWT Configuration

The JWT token expiry can be configured in the `.env` file:

```env
ACCESS_TOKEN_EXPIRE_MINUTES=5  # Access token expiry (default: 5 minutes)
REFRESH_TOKEN_EXPIRE_DAYS=7    # Refresh token expiry (default: 7 days)
SECRET_KEY=your-secret-key     # JWT secret key (change in production)
```

## Database Schema

The application includes the following tables:
- `users` - User accounts with authentication
- `categories` - Product categories
- `products` - Products with category relationships
- `posts` - User-authored blog posts
- `orders` - Customer orders
- `order_items` - Individual items within orders

## Development

### Running Tests
```bash
# Add your test commands here
pytest
```

### Database Migrations
The application uses SQLAlchemy to automatically create tables. For production, consider using Alembic for database migrations.

### Environment Variables
- `DATABASE_URL` - MySQL connection string
- `SECRET_KEY` - JWT secret key
- `ACCESS_TOKEN_EXPIRE_MINUTES` - Access token expiry in minutes
- `REFRESH_TOKEN_EXPIRE_DAYS` - Refresh token expiry in days

## Production Deployment

1. Update the `.env` file with production values
2. Change the `SECRET_KEY` to a secure random string
3. Configure proper CORS origins in `main.py`
4. Use a production WSGI server like Gunicorn
5. Set up proper database backups
6. Configure SSL/HTTPS

## API Documentation

FastAPI automatically generates interactive API documentation available at `/docs` (Swagger UI) and `/redoc` (ReDoc).

## License

This project is open source and available under the MIT License.
