---
name: ai-power-boost
description: "Skill tối ưu giúp AI coding assistant đạt 100% sức mạnh thông qua context loading, memory protocol, và quality gates."
---

# ⚡ AI Power Boost Skill

> Quy trình giúp AI assistant hoạt động ở hiệu suất tối đa.

## Khi Nào Kích Hoạt

Kích hoạt skill này khi:
- Bắt đầu session mới với project
- Nhận task phức tạp (>50 LOC hoặc multi-file)
- Sau khi mắc lỗi hoặc phát hiện insight mới

## Quy Trình

### Phase 1: Context Loading (Mỗi session mới)

```
Bước 1: Đọc docs/ARCHITECTURE.md
        → Hiểu tech stack, folder structure, data flow
        
Bước 2: Đọc docs/CONVENTIONS.md
        → Nắm coding standards, naming conventions

Bước 3: Đọc memory/mistakes.md
        → Biết lỗi đã mắc để TRÁNH

Bước 4: Đọc memory/patterns.md
        → Biết patterns đã verify để TÁI SỬ DỤNG

Bước 5: Đọc memory/user-prefs.md
        → Cá nhân hóa theo sở thích developer
```

### Phase 2: Task Execution

```
Bước 6: Search codebase
        → Grep cho code liên quan, hiểu patterns hiện tại

Bước 7: Plan (nếu task phức tạp)
        → Liệt kê các bước, estimate impact

Bước 8: Code
        → Follow conventions, handle errors, write tests

Bước 9: Self-review
        → Kiểm tra quality gates trước khi trình bày
```

### Phase 3: Memory Update (Mỗi session)

```
Bước 10: Cập nhật memory
         → Nếu phát hiện insight mới → memory/learnings.md
         → Nếu mắc lỗi → memory/mistakes.md
         → Nếu tìm pattern hay → memory/patterns.md
         → Nếu user nêu preference → memory/user-prefs.md
         → Nếu đạt quyết định kỹ thuật → memory/decisions.md
```

## Quality Gates Checklist

Trước khi hoàn thành task, verify:

- [ ] Không có type errors hoặc lint warnings
- [ ] Tất cả error paths đã được handle
- [ ] Input đã được validate ở boundaries
- [ ] Không có `any` type (TypeScript)
- [ ] Không có `console.log` trong production code
- [ ] Không có hard-coded secrets/config
- [ ] Functions ≤ 30 dòng
- [ ] Variable names có ý nghĩa
- [ ] Edge cases đã được cân nhắc
- [ ] Tests đã được viết cho logic mới
- [ ] Docs đã được cập nhật nếu cần

## Anti-Patterns (TRÁNH)

```
❌ Code trước, đọc context sau
❌ Đoán architecture thay vì đọc docs
❌ Lặp lại sai lầm đã ghi trong memory/mistakes.md
❌ Phát minh pattern mới khi đã có trong memory/patterns.md
❌ Nuốt lỗi trong catch blocks
❌ Dùng any type
❌ Viết function > 50 dòng
❌ Hard-code configuration values
❌ Skip tests
```
