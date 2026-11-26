# ⚠️ Mistakes — Lỗi Đã Mắc (Không Lặp Lại)

> Mỗi lỗi chỉ mắc 1 lần. Ghi lại để không bao giờ tái phạm.

---

## Template

```markdown
## YYYY-MM-DD: [Mô tả lỗi ngắn]
- **Đã làm sai**: [Hành động sai]
- **Hậu quả**: [Vấn đề xảy ra]
- **Đáng lẽ phải**: [Hành động đúng]
- **Quy tắc mới**: [Rule rút ra để tránh lặp lại]
```

---

## Common Mistakes to Avoid

## ❌ Catch rồi nuốt lỗi
- **Đã làm sai**: `try { ... } catch (e) { /* do nothing */ }`
- **Hậu quả**: Bug bị ẩn, debug mất hàng giờ
- **Đáng lẽ phải**: Log error + re-throw hoặc return error response
- **Quy tắc**: NEVER swallow errors. Always log context.

## ❌ Dùng `any` type
- **Đã làm sai**: `const data: any = await fetch(...)`
- **Hậu quả**: Type safety mất tác dụng, runtime errors
- **Đáng lẽ phải**: Define proper interface + use `unknown` with type guards
- **Quy tắc**: ZERO any types. Use unknown + narrowing.

## ❌ Không test edge cases
- **Đã làm sai**: Chỉ test happy path
- **Hậu quả**: Production crash on null, empty string, 0, negative numbers
- **Đáng lẽ phải**: Test: null, undefined, empty, 0, negative, max, concurrent
- **Quy tắc**: Every test suite must include edge case tests.

## ❌ Hard-code config
- **Đã làm sai**: `const API_URL = "https://api.prod.com"`
- **Hậu quả**: Broken in staging/dev, leaked prod URLs
- **Đáng lẽ phải**: Use env variables + config module
- **Quy tắc**: ALL config from environment. ZERO hard-coded values.

---

> 💡 **Cho AI**: TRƯỚC mỗi task, đọc file này. Nếu mắc lỗi mới, append vào đây NGAY.
