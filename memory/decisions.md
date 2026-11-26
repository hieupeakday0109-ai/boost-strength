# 🤝 Decisions — Quyết Định Đã Thống Nhất

> Những quyết định kỹ thuật đã thống nhất với developer. AI phải tuân theo.

---

## Template

```markdown
## YYYY-MM-DD: [Quyết định]
- **Context**: [Tại sao phải quyết định]
- **Decision**: [Chọn gì]
- **Reason**: [Lý do]
- **Impact**: [Ảnh hưởng đến code/workflow]
```

---

## Ví dụ

## 2024-01-01: Dùng Zod cho validation
- **Context**: Cần validate input ở API boundary
- **Decision**: Dùng Zod thay vì Joi hoặc manual validation
- **Reason**: Type inference tốt, nhẹ, TypeScript-first
- **Impact**: Mọi API endpoint phải dùng Zod schema

---

> 💡 **Cho AI**: Khi developer nói "từ giờ dùng X thay vì Y" hoặc "luôn làm theo cách này", ghi vào đây.
