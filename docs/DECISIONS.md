# 📋 Architecture Decision Records

> Lịch sử các quyết định kỹ thuật quan trọng và lý do đằng sau chúng.

---

## Template

```markdown
## ADR-XXX: [Title]
**Date**: YYYY-MM-DD
**Status**: Proposed | Accepted | Deprecated | Superseded by ADR-XXX
**Deciders**: [Ai quyết định]

### Context
Vấn đề hoặc nhu cầu dẫn đến quyết định này.

### Decision
Chọn phương án nào và cụ thể thế nào.

### Alternatives Considered
1. **Phương án A**: [Mô tả] — Pros: ... / Cons: ...
2. **Phương án B**: [Mô tả] — Pros: ... / Cons: ...

### Consequences
- ✅ Positive: ...
- ⚠️ Negative: ...
- 📌 Follow-up: ...
```

---

## ADR-001: Feature-Based Folder Structure

**Date**: _[Ngày bắt đầu project]_
**Status**: Accepted

### Context
Cần chọn cách tổ chức thư mục: theo type (controllers/, models/, services/) hay theo feature (auth/, users/, payments/).

### Decision
Chọn **feature-based structure**. Mỗi feature là một thư mục chứa tất cả files liên quan.

### Alternatives Considered
1. **Type-based**: `controllers/`, `models/`, `services/` — Quen thuộc nhưng khó scale, phải nhảy giữa nhiều thư mục.
2. **Domain-driven**: Quá phức tạp cho giai đoạn đầu.

### Consequences
- ✅ Dễ navigate: mở 1 folder = thấy hết code liên quan
- ✅ Dễ delete: xóa feature = xóa 1 folder
- ✅ AI-friendly: AI đọc context 1 folder thay vì scatter across project
- ⚠️ Shared code cần đặt riêng trong `shared/`

---

> 💡 **Cho AI**: Trước khi đề xuất thay đổi kiến trúc lớn, kiểm tra file này. Nếu đã có ADR liên quan, follow quyết định đó hoặc đề xuất supersede nó với lý do rõ ràng.
