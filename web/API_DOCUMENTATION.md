# Customer API Documentation

Base URL: `http://localhost:8080/api/customers`

## Endpoints

### 1. Get All Customers

**GET** `/api/customers?page=0&size=10&sortBy=id&sortDir=asc`

**Response: 200 OK**

```json
{
  "customers": [
    {
      "id": 1,
      "customerCode": "C001",
      "fullName": "John Doe",
      "email": "john.doe@example.com",
      "phone": "+15550101",
      "address": "123 Main St, New York, NY 10001",
      "status": "ACTIVE",
      "createdAt": "2026-05-21T10:00:00"
    }
  ],
  "currentPage": 0,
  "totalItems": 5,
  "totalPages": 1,
  "sortBy": "id",
  "sortDir": "asc"
}
```

### 2. Get Customer by ID

**GET** `/api/customers/{id}`

**Response: 200 OK**

```json
{
  "id": 1,
  "customerCode": "C001",
  "fullName": "John Doe",
  "email": "john.doe@example.com",
  "phone": "+15550101",
  "address": "123 Main St, New York, NY 10001",
  "status": "ACTIVE",
  "createdAt": "2026-05-21T10:00:00"
}
```

### 3. Create Customer

**POST** `/api/customers`

```json
{
  "customerCode": "C006",
  "fullName": "David Miller",
  "email": "david.miller@example.com",
  "phone": "+15550106",
  "address": "999 Broadway, Seattle, WA 98101",
  "status": "ACTIVE"
}
```

**Response: 201 Created**

```json
{
  "id": 6,
  "customerCode": "C006",
  "fullName": "David Miller",
  "email": "david.miller@example.com",
  "phone": "+15550106",
  "address": "999 Broadway, Seattle, WA 98101",
  "status": "ACTIVE",
  "createdAt": "2026-05-21T10:00:00"
}
```

### 4. Update Customer

**PUT** `/api/customers/{id}`

```json
{
  "customerCode": "C006",
  "fullName": "David Miller Jr.",
  "email": "david.miller.jr@example.com",
  "phone": "+15550107",
  "address": "1000 Broadway, Seattle, WA 98101",
  "status": "ACTIVE"
}
```

### 5. Partial Update Customer

**PATCH** `/api/customers/{id}`

```json
{
  "fullName": "David Partially Updated"
}
```

**Response: 200 OK** returns the updated customer.

### 6. Delete Customer

**DELETE** `/api/customers/{id}`

**Response: 200 OK**

```json
{
  "message": "Customer deleted successfully"
}
```

### 7. Search Customers

**GET** `/api/customers/search?keyword=john`

Searches customer code, full name, and email.

### 8. Filter by Status

**GET** `/api/customers/status/ACTIVE`

Allowed values: `ACTIVE`, `INACTIVE`.

### 9. Advanced Search

**GET** `/api/customers/advanced-search?name=jane&email=example.com&status=ACTIVE`

All query parameters are optional.

## Validation Rules

- `customerCode`: required, 3-20 characters, pattern `^C\d{3,}$`
- `fullName`: required for POST/PUT, 2-100 characters
- `email`: required for POST/PUT, valid email format
- `phone`: optional, pattern `^\+?[0-9]{10,20}$`
- `address`: optional, maximum 500 characters
- `status`: optional, `ACTIVE` or `INACTIVE`

## Error Responses

### 400 Bad Request

```json
{
  "timestamp": "2026-05-21T10:00:00",
  "status": 400,
  "error": "Validation Failed",
  "message": "Invalid input data",
  "path": "/api/customers",
  "details": [
    "customerCode: Customer code must start with C followed by at least 3 digits"
  ]
}
```

### 404 Not Found

```json
{
  "timestamp": "2026-05-21T10:00:00",
  "status": 404,
  "error": "Not Found",
  "message": "Customer not found with id: 999",
  "path": "/api/customers/999",
  "details": null
}
```

### 409 Conflict

```json
{
  "timestamp": "2026-05-21T10:00:00",
  "status": 409,
  "error": "Conflict",
  "message": "Email already exists: john.doe@example.com",
  "path": "/api/customers",
  "details": null
}
```

### 500 Internal Server Error

```json
{
  "timestamp": "2026-05-21T10:00:00",
  "status": 500,
  "error": "Internal Server Error",
  "message": "Unexpected server error",
  "path": "/api/customers",
  "details": null
}
```
