# 🏗️ Architecture — [Project Name]

> **Cập nhật lần cuối**: YYYY-MM-DD
> **Tech Stack**: [Liệt kê ở đây]

---

## 1. Tổng Quan Hệ Thống

```
┌─────────────────────────────────────────────────────┐
│                    CLIENT LAYER                      │
│  ┌─────────┐  ┌─────────┐  ┌─────────────────────┐ │
│  │   Web   │  │ Mobile  │  │   CLI / API Client  │ │
│  └────┬────┘  └────┬────┘  └──────────┬──────────┘ │
│       └─────────────┼─────────────────┘             │
└─────────────────────┼───────────────────────────────┘
                      │ HTTPS / WebSocket
┌─────────────────────┼───────────────────────────────┐
│                 API GATEWAY                          │
│  ┌──────────────────┼──────────────────────────┐    │
│  │  Auth │ Rate Limit │ Routing │ Validation   │    │
│  └──────────────────┼──────────────────────────┘    │
└─────────────────────┼───────────────────────────────┘
                      │
┌─────────────────────┼───────────────────────────────┐
│              SERVICE LAYER                           │
│  ┌─────────┐  ┌─────────┐  ┌─────────────────────┐ │
│  │ Feature │  │ Feature │  │   Shared Services   │ │
│  │  Svc A  │  │  Svc B  │  │  (Auth, Notify...)  │ │
│  └────┬────┘  └────┬────┘  └──────────┬──────────┘ │
└───────┼─────────────┼─────────────────┼─────────────┘
        │             │                 │
┌───────┼─────────────┼─────────────────┼─────────────┐
│              DATA LAYER                              │
│  ┌─────────┐  ┌─────────┐  ┌─────────────────────┐ │
│  │   DB    │  │  Cache  │  │   Queue / Events    │ │
│  │ (Postgres│  │ (Redis) │  │   (Kafka/SQS)      │ │
│  └─────────┘  └─────────┘  └─────────────────────┘ │
└─────────────────────────────────────────────────────┘
```

## 2. Tech Stack

| Layer | Technology | Lý do chọn |
|-------|-----------|------------|
| Frontend | _[React/Vue/Svelte]_ | _[Lý do]_ |
| Backend | _[Node/Python/Go]_ | _[Lý do]_ |
| Database | _[Postgres/MongoDB]_ | _[Lý do]_ |
| Cache | _[Redis/Memcached]_ | _[Lý do]_ |
| Queue | _[Kafka/SQS/BullMQ]_ | _[Lý do]_ |
| Hosting | _[Vercel/AWS/GCP]_ | _[Lý do]_ |
| CI/CD | _[GitHub Actions]_ | _[Lý do]_ |

## 3. Folder Structure

```
src/
├── features/              # Feature-based modules
│   ├── auth/
│   │   ├── auth.controller.ts
│   │   ├── auth.service.ts
│   │   ├── auth.repository.ts
│   │   ├── auth.types.ts
│   │   └── auth.test.ts
│   ├── users/
│   └── payments/
├── shared/                # Shared utilities
│   ├── database/
│   ├── logger/
│   ├── errors/
│   └── middleware/
├── config/                # Configuration
└── types/                 # Global type definitions
```

## 4. Data Flow

```
Request → Middleware (Auth, Validate) → Controller → Service → Repository → DB
                                                        ↓
Response ← Controller ← Service (business logic) ← Repository ← DB
                                   ↓
                            Events/Side-effects → Queue → Workers
```

## 5. Key Design Decisions

| Decision | Choice | Alternatives Considered | Rationale |
|----------|--------|------------------------|-----------|
| _[Quyết định 1]_ | _[Chọn gì]_ | _[Các lựa chọn khác]_ | _[Lý do]_ |

## 6. External Dependencies

| Service | Purpose | Env Variable | Docs |
|---------|---------|-------------|------|
| _[Service]_ | _[Mục đích]_ | _[VAR_NAME]_ | _[URL]_ |

## 7. Performance Budgets

| Metric | Target | Current |
|--------|--------|---------|
| API Response (p95) | < 200ms | _[Đo]_ |
| Page Load (LCP) | < 2.5s | _[Đo]_ |
| Bundle Size | < 200KB | _[Đo]_ |
| DB Query (p95) | < 50ms | _[Đo]_ |

---

> 💡 **Cho AI**: Khi nhận task mới, luôn đọc file này trước để hiểu kiến trúc. Nếu thay đổi nào ảnh hưởng đến kiến trúc, cập nhật file này.
