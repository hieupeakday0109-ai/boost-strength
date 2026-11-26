# 📋 Feature Specification Template

> Dùng template này để spec tính năng mới trước khi code.

---

## Feature: [Tên tính năng]

**Author**: [Tên]
**Date**: YYYY-MM-DD
**Status**: Draft | In Review | Approved | In Progress | Done
**Priority**: P0 (Critical) | P1 (High) | P2 (Medium) | P3 (Low)
**Estimated effort**: [S/M/L/XL]

---

### 1. Problem Statement
> Vấn đề gì cần giải quyết? Ai gặp vấn đề này? Impact?

_[Mô tả vấn đề]_

### 2. Proposed Solution
> Giải pháp đề xuất? High-level approach?

_[Mô tả giải pháp]_

### 3. User Stories

```
As a [role],
I want to [action],
So that [benefit].
```

### 4. Acceptance Criteria

- [ ] _[Criteria 1]_
- [ ] _[Criteria 2]_
- [ ] _[Criteria 3]_

### 5. Technical Design

#### Data Model
```
_[Schema/model changes]_
```

#### API Changes
| Method | Path | Description |
|--------|------|-------------|
| _[Method]_ | _[Path]_ | _[Description]_ |

#### Dependencies
- _[Thư viện/service cần thêm]_

### 6. Edge Cases & Error Handling
- _[Edge case 1]_: Handle bằng cách _[...]_
- _[Edge case 2]_: Handle bằng cách _[...]_

### 7. Testing Plan
- [ ] Unit tests cho _[...]_
- [ ] Integration tests cho _[...]_
- [ ] E2E test cho _[...]_

### 8. Rollout Plan
- [ ] Feature flag: `ENABLE_[FEATURE_NAME]`
- [ ] Gradual rollout: 1% → 10% → 50% → 100%
- [ ] Rollback plan: _[...]_

### 9. Open Questions
- [ ] _[Question 1]_
- [ ] _[Question 2]_
