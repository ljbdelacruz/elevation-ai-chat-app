# Sample URLs for Chatty Client App

## Web App URL Examples

### Basic URL (Full Configuration)
```
http://localhost:8080/?integrationKey=YOUR_INTEGRATION_KEY&partnerCustomerId=YOUR_CUSTOMER_ID&baseUrl=YOUR_API_URL
```

### Example with Actual Values
```
http://localhost:8080/?integrationKey=1234&partnerCustomerId=1ee&baseUrl=http://localhost:3000
```

### Using .env for baseUrl (Recommended)
```
http://localhost:8080/?integrationKey=1234&partnerCustomerId=1ee
```
*Note: baseUrl will be automatically loaded from .env file*

## Alternative Parameter Names

The package supports multiple parameter name formats:

### Integration Key
- `integrationKey=1234`
- `integration_key=1234`

### Partner Customer ID
- `partnerCustomerId=1ee`
- `partner_customer_id=1ee`
- `customerId=1ee`
- `customer_id=1ee`

### Base URL
- `baseUrl=http://localhost:3000`
- `base_url=http://localhost:3000`
- `apiUrl=http://localhost:3000`
- `api_url=http://localhost:3000`

## Complete Examples

### Example 1: Local Development
```
http://localhost:8080/?integrationKey=1234&partnerCustomerId=1ee&baseUrl=http://localhost:3000
```

### Example 2: Production with HTTPS
```
https://yourapp.com/?integrationKey=prod_key_123&partnerCustomerId=customer_456&baseUrl=https://api.yourcompany.com
```

### Example 3: Using Alternative Parameter Names
```
http://localhost:8080/?integration_key=1234&customer_id=1ee&api_url=http://localhost:3000
```

### Example 4: Using .env for baseUrl
```
http://localhost:8080/?integrationKey=1234&partnerCustomerId=1ee
```
*Requires .env file with:*
```env
BASE_URL=http://localhost:3000
```

### Example 5: Testing with Different Customers
```
http://localhost:8080/?integrationKey=1234&partnerCustomerId=customer_001
http://localhost:8080/?integrationKey=1234&partnerCustomerId=customer_002
http://localhost:8080/?integrationKey=1234&partnerCustomerId=customer_003
```

## URL Template for Quick Copy-Paste

### Template
```
http://localhost:8080/?integrationKey=CHANGE_ME&partnerCustomerId=CHANGE_ME&baseUrl=CHANGE_ME
```

### Your Configuration
Replace the following values:
- `CHANGE_ME` (integrationKey) → Your integration key
- `CHANGE_ME` (partnerCustomerId) → Your customer ID
- `CHANGE_ME` (baseUrl) → Your API endpoint (or remove this parameter to use .env)

## Testing Different Scenarios

### Scenario 1: Test with Mock Data
```
http://localhost:8080/?integrationKey=test_key&partnerCustomerId=test_customer&baseUrl=http://localhost:3000
```

### Scenario 2: Test Multiple Tenants
```
# Tenant A
http://localhost:8080/?integrationKey=tenant_a_key&partnerCustomerId=tenant_a_customer

# Tenant B
http://localhost:8080/?integrationKey=tenant_b_key&partnerCustomerId=tenant_b_customer
```

### Scenario 3: Test Different Environments
```
# Development
http://localhost:8080/?integrationKey=dev_key&partnerCustomerId=dev_customer&baseUrl=http://localhost:3000

# Staging
http://localhost:8080/?integrationKey=staging_key&partnerCustomerId=staging_customer&baseUrl=https://staging-api.example.com

# Production
https://yourapp.com/?integrationKey=prod_key&partnerCustomerId=prod_customer&baseUrl=https://api.example.com
```

## URL Encoding

If your values contain special characters, make sure to URL encode them:

### Example with Special Characters
```
# Before encoding
integrationKey=my-key@123!
partnerCustomerId=customer#456

# After encoding
integrationKey=my-key%40123%21
partnerCustomerId=customer%23456

# Full URL
http://localhost:8080/?integrationKey=my-key%40123%21&partnerCustomerId=customer%23456
```

## Quick Reference

| Parameter | Required | Example Value | Notes |
|-----------|----------|---------------|-------|
| `integrationKey` | Yes | `1234` | Your API integration key |
| `partnerCustomerId` | Yes | `1ee` | Customer/tenant identifier |
| `baseUrl` | No | `http://localhost:3000` | Falls back to .env BASE_URL |

## For Deployment

### Production URL Format
```
https://your-domain.com/?integrationKey={KEY}&partnerCustomerId={CUSTOMER_ID}
```

### With Dynamic Values (for embedding)
```html
<!-- Example: Embedding in an iframe -->
<iframe src="https://your-domain.com/?integrationKey=<%= integration_key %>&partnerCustomerId=<%= customer_id %>"></iframe>
```

### JavaScript Dynamic URL Generation
```javascript
const integrationKey = 'your_key';
const customerId = 'customer_123';
const chatUrl = `https://your-domain.com/?integrationKey=${integrationKey}&partnerCustomerId=${customerId}`;

window.open(chatUrl, '_blank');
```

## Testing Checklist

- [ ] Test with all required parameters
- [ ] Test with .env baseUrl
- [ ] Test with URL baseUrl override
- [ ] Test with alternative parameter names
- [ ] Test with URL-encoded special characters
- [ ] Test on different screen sizes
- [ ] Test with actual API endpoint
- [ ] Test error handling (invalid keys)
