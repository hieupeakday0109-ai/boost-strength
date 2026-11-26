# 🗺️ API Map

> Bản đồ tất cả API endpoints. AI tham chiếu file này khi tạo/sửa API.

---

## Base URL
- **Production**: `https://api.example.com/v1`
- **Staging**: `https://api-staging.example.com/v1`
- **Local**: `http://localhost:3000/v1`

## Authentication
- **Type**: Bearer Token (JWT)
- **Header**: `Authorization: Bearer <token>`
- **Refresh**: `POST /auth/refresh`

## Endpoints

### Auth
| Method | Path | Description | Auth |
|--------|------|-------------|------|
| POST | `/auth/login` | Login with email/password | ❌ |
| POST | `/auth/register` | Create new account | ❌ |
| POST | `/auth/refresh` | Refresh access token | 🔄 Refresh token |
| POST | `/auth/logout` | Invalidate tokens | ✅ |

### Users
| Method | Path | Description | Auth |
|--------|------|-------------|------|
| GET | `/users/me` | Get current user profile | ✅ |
| PATCH | `/users/me` | Update current user | ✅ |
| GET | `/users/:id` | Get user by ID | ✅ Admin |
| GET | `/users` | List users (paginated) | ✅ Admin |

### _[Feature Name]_
| Method | Path | Description | Auth |
|--------|------|-------------|------|
| _[Method]_ | _[Path]_ | _[Description]_ | _[Auth level]_ |

## Common Response Codes

| Code | Meaning | When |
|------|---------|------|
| 200 | OK | Successful GET/PATCH |
| 201 | Created | Successful POST |
| 204 | No Content | Successful DELETE |
| 400 | Bad Request | Invalid input |
| 401 | Unauthorized | Missing/invalid token |
| 403 | Forbidden | Insufficient permissions |
| 404 | Not Found | Resource doesn't exist |
| 409 | Conflict | Duplicate resource |
| 429 | Too Many Requests | Rate limited |
| 500 | Server Error | Unexpected error |

---

> 💡 **Cho AI**: Khi tạo API endpoint mới, cập nhật file này. Khi gọi API, tham chiếu file này cho đúng path và method.
