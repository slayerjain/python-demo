# Quick API Reference

## Start Services
```bash
sudo docker start mysql-db python-api
```

## Test All Endpoints
```bash
./test_api.sh
```

## Common Commands

### Get Access Token
```bash
ACCESS_TOKEN=$(curl -s -X POST "http://localhost:8000/auth/login" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=testuser&password=testpassword123" | jq -r '.access_token')
```

### Quick Tests
```bash
# Health check
curl -s http://localhost:8000/health | jq

# Get all categories
curl -s http://localhost:8000/categories/ | jq

# Get all products
curl -s http://localhost:8000/products/ | jq

# Get user profile (requires auth)
curl -s -H "Authorization: Bearer $ACCESS_TOKEN" http://localhost:8000/users/me | jq
```

## Documentation URLs
- Interactive API Docs: http://localhost:8000/docs
- Alternative Docs: http://localhost:8000/redoc
- Full Documentation: ./API_DOCUMENTATION.md
