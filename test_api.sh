#!/bin/bash

# Test script for the Python REST API
# This script demonstrates all available API endpoints
# 
# Usage: ./test_api.sh
# 
# Prerequisites:
# - API server running on localhost:8000
# - jq installed (sudo apt install jq)
# 
# API Documentation: http://localhost:8000/docs

BASE_URL="http://localhost:8000"
USERNAME="testuser"
EMAIL="test@example.com"
PASSWORD="testpassword123"

echo "=== Testing Python REST API ==="
echo "Base URL: $BASE_URL"
echo

# Test health endpoint
echo "1. Testing health endpoint..."
curl -s "$BASE_URL/health" | jq '.'
echo
sleep 0.5

# Test registration
echo "2. Testing user registration..."
REGISTER_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/register" \
  -H "Content-Type: application/json" \
  -d "{\"username\":\"$USERNAME\",\"email\":\"$EMAIL\",\"password\":\"$PASSWORD\"}")
echo $REGISTER_RESPONSE | jq '.'
echo
sleep 0.5

# Test login
echo "3. Testing user login..."
LOGIN_RESPONSE=$(curl -s -X POST "$BASE_URL/auth/login" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=$USERNAME&password=$PASSWORD")
echo $LOGIN_RESPONSE | jq '.'

# Extract access token
ACCESS_TOKEN=$(echo $LOGIN_RESPONSE | jq -r '.access_token')
echo "Access Token: $ACCESS_TOKEN"
echo
sleep 0.5

# Test protected endpoint
echo "4. Testing protected endpoint (user profile)..."
curl -s -X GET "$BASE_URL/users/me" \
  -H "Authorization: Bearer $ACCESS_TOKEN" | jq '.'
echo
sleep 0.5

# Test category creation
echo "5. Testing category creation..."
CATEGORY_RESPONSE=$(curl -s -X POST "$BASE_URL/categories/" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -d '{"name":"Electronics","description":"Electronic products and gadgets"}')
echo $CATEGORY_RESPONSE | jq '.'

CATEGORY_ID=$(echo $CATEGORY_RESPONSE | jq -r '.id')
echo "Category ID: $CATEGORY_ID"
echo
sleep 0.5

# Test product creation
echo "6. Testing product creation..."
PRODUCT_RESPONSE=$(curl -s -X POST "$BASE_URL/products/" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -d "{\"name\":\"iPhone 15\",\"description\":\"Latest iPhone model\",\"price\":999.99,\"stock_quantity\":10,\"category_id\":$CATEGORY_ID}")
echo $PRODUCT_RESPONSE | jq '.'

PRODUCT_ID=$(echo $PRODUCT_RESPONSE | jq -r '.id')
echo "Product ID: $PRODUCT_ID"
echo
sleep 0.5

# Test post creation
echo "7. Testing post creation..."
POST_RESPONSE=$(curl -s -X POST "$BASE_URL/posts/" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -d '{"title":"My First Post","content":"This is the content of my first post about the API."}')
echo $POST_RESPONSE | jq '.'

POST_ID=$(echo $POST_RESPONSE | jq -r '.id')
echo "Post ID: $POST_ID"
echo
sleep 0.5

# Test order creation
echo "8. Testing order creation..."
ORDER_RESPONSE=$(curl -s -X POST "$BASE_URL/orders/" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $ACCESS_TOKEN" \
  -d "{\"items\":[{\"product_id\":$PRODUCT_ID,\"quantity\":2}]}")
echo $ORDER_RESPONSE | jq '.'

ORDER_ID=$(echo $ORDER_RESPONSE | jq -r '.id')
echo "Order ID: $ORDER_ID"
echo
sleep 0.5

# Test getting all data
echo "9. Testing data retrieval..."
echo "Categories:"
curl -s "$BASE_URL/categories/" | jq '.'
echo
sleep 0.5

echo "Products:"
curl -s "$BASE_URL/products/" | jq '.'
echo
sleep 0.5

echo "Posts:"
curl -s "$BASE_URL/posts/" | jq '.'
echo
sleep 0.5

echo "Orders:"
curl -s -X GET "$BASE_URL/orders/" \
  -H "Authorization: Bearer $ACCESS_TOKEN" | jq '.'
echo

echo "=== API Testing Complete ==="
