# ✅ Patterns — Giải Pháp Đã Verify

> Patterns đã được test và chứng minh hoạt động tốt. Ưu tiên dùng lại thay vì phát minh mới.

---

## Template

```markdown
## [Tên Pattern]
- **Dùng khi**: [Tình huống]
- **Code**: [File hoặc snippet]
- **Verified**: [Ngày] — [Kết quả]
```

---

## Retry with Exponential Backoff
- **Dùng khi**: Gọi external API, network requests
- **Code**:
```typescript
async function withRetry<T>(
  fn: () => Promise<T>,
  maxRetries = 3,
  baseDelay = 1000
): Promise<T> {
  for (let i = 0; i <= maxRetries; i++) {
    try {
      return await fn();
    } catch (error) {
      if (i === maxRetries) throw error;
      const delay = baseDelay * Math.pow(2, i) + Math.random() * 100;
      await new Promise(r => setTimeout(r, delay));
    }
  }
  throw new Error('Unreachable');
}
```
- **Verified**: Dùng cho payment webhooks, email sending

## Guard Clause Pattern
- **Dùng khi**: Validate input đầu function
- **Code**:
```typescript
function processOrder(order: Order): Result {
  // Guard clauses — fail fast
  if (!order) throw new AppError('Order required', 400);
  if (order.items.length === 0) throw new AppError('Empty order', 400);
  if (order.total <= 0) throw new AppError('Invalid total', 400);

  // Happy path — clean, un-nested
  const payment = charge(order.total);
  const shipment = ship(order.items);
  return { payment, shipment };
}
```

## Repository Pattern
- **Dùng khi**: Data access layer
- **Code**:
```typescript
interface UserRepository {
  findById(id: string): Promise<User | null>;
  findByEmail(email: string): Promise<User | null>;
  create(data: CreateUserInput): Promise<User>;
  update(id: string, data: UpdateUserInput): Promise<User>;
  delete(id: string): Promise<void>;
}
```
- **Verified**: Dễ mock trong tests, dễ swap DB implementation

## Result Type Pattern
- **Dùng khi**: Function có thể thất bại nhưng không muốn throw
- **Code**:
```typescript
type Result<T, E = Error> =
  | { success: true; data: T }
  | { success: false; error: E };

function parseConfig(raw: string): Result<Config> {
  try {
    const config = JSON.parse(raw);
    return { success: true, data: config };
  } catch (error) {
    return { success: false, error: new Error('Invalid config') };
  }
}
```

---

> 💡 **Cho AI**: Khi cần giải quyết vấn đề, kiểm tra file này trước. Nếu có pattern phù hợp → dùng lại. Nếu tìm ra pattern mới hay → thêm vào đây.
