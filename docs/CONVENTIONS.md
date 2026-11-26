# 📏 Conventions — [Project Name]

> Source of truth cho coding standards. Tất cả AI providers đều tham chiếu file này.
> **Cập nhật lần cuối**: YYYY-MM-DD

---

## 1. Naming Conventions

| Element | Convention | Example |
|---------|-----------|---------|
| Variables | camelCase | `userName`, `isActive` |
| Functions | camelCase, verb prefix | `getUserById()`, `validateInput()` |
| Classes | PascalCase | `UserService`, `PaymentController` |
| Interfaces/Types | PascalCase, no prefix | `UserProfile`, `ApiResponse` |
| Constants | UPPER_SNAKE | `MAX_RETRIES`, `API_BASE_URL` |
| Files (components) | PascalCase | `UserProfile.tsx` |
| Files (utilities) | kebab-case | `date-utils.ts` |
| Directories | kebab-case | `user-profile/`, `api-client/` |
| DB columns | snake_case | `created_at`, `user_id` |
| ENV variables | UPPER_SNAKE | `DATABASE_URL`, `API_KEY` |
| CSS classes | kebab-case | `nav-header`, `btn-primary` |
| Test files | same name + `.test` | `auth.service.test.ts` |

## 2. File Size Limits

| Element | Max | Khi vượt quá |
|---------|-----|-------------|
| Function | 30 dòng | Tách thành helper functions |
| File | 300 dòng | Tách thành modules |
| Class | 200 dòng | Tách responsibilities |
| Component | 150 dòng | Tách thành sub-components |
| Test file | 500 dòng | Nhóm theo describe blocks |

## 3. Import Order

```typescript
// 1. External packages (node_modules)
import express from 'express';
import { z } from 'zod';

// 2. Internal modules (absolute paths)
import { UserService } from '@/features/users/user.service';
import { logger } from '@/shared/logger';

// 3. Relative imports
import { validateRequest } from './middleware';

// 4. Type imports
import type { UserProfile } from '@/types';
```

## 4. Error Handling

```typescript
// ✅ ĐÚNG: Custom error classes
class AppError extends Error {
  constructor(
    message: string,
    public statusCode: number,
    public code: string
  ) {
    super(message);
    this.name = 'AppError';
  }
}

// ✅ ĐÚNG: Explicit error handling
try {
  const user = await userService.findById(id);
  if (!user) throw new AppError('User not found', 404, 'USER_NOT_FOUND');
  return user;
} catch (error) {
  logger.error('Failed to find user', { id, error });
  throw error; // Re-throw, don't swallow
}

// ❌ SAI: Nuốt lỗi
try { doSomething(); } catch (e) { /* silence */ }

// ❌ SAI: Throw string
throw 'Something went wrong';
```

## 5. Function Patterns

```typescript
// ✅ ĐÚNG: Fail fast, guard clauses
function processPayment(amount: number, currency: string): PaymentResult {
  if (amount <= 0) throw new AppError('Invalid amount', 400, 'INVALID_AMOUNT');
  if (!SUPPORTED_CURRENCIES.includes(currency)) {
    throw new AppError('Unsupported currency', 400, 'UNSUPPORTED_CURRENCY');
  }

  // Happy path
  const payment = createPayment(amount, currency);
  return payment;
}

// ❌ SAI: Nested if-else
function processPayment(amount: number, currency: string) {
  if (amount > 0) {
    if (SUPPORTED_CURRENCIES.includes(currency)) {
      // deeply nested...
    }
  }
}
```

## 6. API Response Format

```typescript
// Success
{
  "success": true,
  "data": { /* payload */ },
  "meta": { "page": 1, "total": 100 }
}

// Error
{
  "success": false,
  "error": {
    "code": "USER_NOT_FOUND",
    "message": "User with ID 123 not found",
    "details": { /* optional debug info */ }
  }
}
```

## 7. Git Conventions

```
# Commit message format
<type>(<scope>): <description>

# Types
feat:     Tính năng mới
fix:      Sửa lỗi
refactor: Refactor code (không thay đổi behavior)
docs:     Chỉ thay đổi documentation
test:     Thêm/sửa tests
chore:    Build, CI, deps, tooling
perf:     Cải thiện performance

# Examples
feat(auth): add OAuth2 Google login
fix(payments): handle duplicate webhook events
refactor(users): extract validation to middleware
```

## 8. Testing Conventions

```typescript
describe('UserService', () => {
  describe('findById', () => {
    it('should return user when found', async () => {
      // Arrange
      const mockUser = createMockUser({ id: '123' });
      userRepo.findById.mockResolvedValue(mockUser);

      // Act
      const result = await userService.findById('123');

      // Assert
      expect(result).toEqual(mockUser);
    });

    it('should throw when user not found', async () => {
      userRepo.findById.mockResolvedValue(null);
      await expect(userService.findById('999')).rejects.toThrow('User not found');
    });
  });
});
```

---

> 💡 **Cho AI**: File này là source of truth cho code style. KHÔNG tự sáng tạo conventions mới — follow những gì đã định ở đây.
