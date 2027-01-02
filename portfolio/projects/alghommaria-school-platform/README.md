# Alghommaria School Platform

> A live Arabic (RTL) school website with an admin CMS, REST API and an AI-agent integration, designed, built and deployed by a single developer.

[![Live](https://img.shields.io/badge/live-alghommaria.org-1a4731?style=flat-square)](https://alghommaria.org/)
![Python](https://img.shields.io/badge/Python-Django%20%7C%20DRF-3776AB?style=flat-square)
![Infra](https://img.shields.io/badge/Infra-Docker%20%7C%20Nginx%20%7C%20Cloudflare-2496ED?style=flat-square)

| | |
|---|---|
| **Role** | Sole developer: system design, backend, deployment (volunteer) |
| **Period** | 2026-07 to present |
| **Live site** | <https://alghommaria.org/> |
| **Stack** | Python, Django, DRF, HTMX, Tailwind CSS, PostgreSQL, Redis, S3-compatible storage, Gunicorn, Docker, Nginx, Cloudflare, Coolify, MCP |

## 1. Context

A complete website for a school that revives the Islamic sciences: video, audio and written lessons grouped into series, a book library, news and activities, photo albums, a scholars directory and Arabic search, all editable from a content-management dashboard. It runs in production on its own server.

I am the only developer: system design, backend, deployment and operations, as a volunteer.

```mermaid
flowchart LR
    U[Visitors / Browser] -->|HTTPS| CF[Cloudflare]
    CF --> NX[Nginx]
    NX --> DJ

    subgraph DJ[Django - 10 apps, layered pattern]
        direction TB
        V[HTMX-aware views] --> S[Services]
        API[DRF REST API<br/>JWT + OpenAPI] --> S
        S --> M[Models]
        ADM[Admin CMS<br/>optimistic concurrency]
    end

    DJ --> RD[(Redis cache<br/>fail-safe)]
    DJ --> PG[(PostgreSQL<br/>trigram GIN search)]
    U -.->|resumable multipart upload<br/>signed tokens, up to 2 GB| S3[(S3-compatible storage)]
    AG[AI agents] --> MCP[MCP server]
    MCP -->|propose content fixes| Q[Approval queue]
    Q -->|admin approves| ADM
```

## 2. Problem

The school needed an Arabic site that non-technical staff can run, with lessons and books up to 2 GB, on one small server. That meant keeping pages fast, and keeping editors, retries and AI agents from damaging each other's content.

## 3. Decisions and trade-offs

| Need | Decision | Instead of |
|---|---|---|
| Faster homepage | Redis cache-aside for plain data, signal-driven invalidation, database fallback | Caching rendered HTML |
| Two editors on one item | SHA-256 row fingerprint checked under `select_for_update` | A version column and a migration |
| Large media files | Resumable multipart upload from the browser to S3-compatible storage | Sending files through the app server (50 MB limit) |
| Leaked upload tokens | Tokens bound to the user, 10-minute part URLs, 1-hour save token | Long-lived, shareable upload links |
| AI agents editing content | MCP server with a propose-then-approve queue | Direct writes |
| Arabic search | Text normalization and PostgreSQL trigram indexes | Plain `icontains` |
| Query regressions | Tests that pin query counts for pages and API lists | Manual checking |

## 4. Measurements

**Caching** (generated data): homepage queries **11 to 0**, response time **127 ms to 37 ms**.

**Load test** with Locust and Claude Code, on a local 2-core copy of the stack with about ten times the live content. The live site was not touched, and these are not the production server's figures.

| Simultaneous visitors | Pages/s | p95 | Errors |
|---:|---:|---:|---:|
| 100 | 21.6 | 91 ms | 0% |
| 300 | 64.0 | 346 ms | 0% |
| 400 | 76.0 | 1.9 s | 0% |

![Load test: p95 response time and pages per second by visitors](images/load-test.png)

The first bottleneck was CPU spent rendering HTML in Python. PostgreSQL, Nginx, Redis and memory still had room. Redis and the database cache performed about the same at this size.

**Slow query** found with `EXPLAIN (ANALYZE, BUFFERS)` on a local PostgreSQL 16 with 1,000 albums and 60,000 generated photos (production runs 17 with far less data, so this is headroom, not a change visitors would notice today).

| Album query | Before | After |
|---|---:|---:|
| "Other albums" (3) | 130 ms, 6,051 buffers | 0.24 ms, 25 buffers |
| Gallery page (12) | 130 ms, 6,056 buffers | 0.86 ms, 90 buffers |

![Album query time before and after](images/album-query.png)

## 5. Bugs and issues solved

| Symptom | Cause | Fix |
|---|---|---|
| Downloads showed no size or progress bar | Proxy Gzip removed `Content-Length` (Nginx slicing also sent chunked responses) | Turned proxy Gzip off and served non-Range media requests unsliced |
| A resent form or retried request created a duplicate row | Create paths had no request key | Added an idempotency layer |
| An API update could overwrite a newer edit | The client's read version was never sent back | `ETag` on read, `If-Match` under a row lock, 412 when stale |
| A download during an edit lost the counter or refused the save | `save()` wrote every column, including the counter | Counter excluded from the edit and its version check |
| A burst of messages passed the contact form limit | The counter was read before saving and raised after | Reserve the slot atomically with Redis `incr` |
| A finished upload was lost when the form had another error | The upload token was not rendered back | Keep the validated token on the redisplayed form |
| A slow YouTube import blocked a whole worker | One request per Gunicorn worker | 4 threads per worker and a longer timeout |
| Album cards slowed down as photos grew | Every album's photos were counted before `LIMIT` | Correlated count, `EXISTS` and a partial index |

## 6. Screenshots and links

![Homepage of a local copy](images/homepage.png)
<sub>Homepage, from a local copy. Hero photo of Al-Aqsa: Godot13, Wikimedia Commons, CC BY-SA 4.0.</sub>

![Admin dashboard (user details blurred)](images/admin-dashboard.png)
<sub>Admin CMS dashboard: content counts, items needing review and a site-readiness gauge. The account area is blurred.</sub>

![Swagger page of the platform REST API](images/api-swagger.png)
<sub>Swagger page of the REST API.</sub>

[Live site](https://alghommaria.org/) · The source code is private.

## Stack and delivery

Python, Django, DRF (JWT, OpenAPI), HTMX, Tailwind CSS, PostgreSQL, Redis, S3-compatible storage, Gunicorn, Docker, Nginx, Cloudflare, Coolify, MCP. Also delivered: technical SEO (sitemaps, JSON-LD), MkDocs documentation, a manual test plan and a deployment runbook.

<details>
<summary><b>ملخص بالعربية</b></summary>

<div dir="rtl">

موقع كامل للمدرسة الغمارية لإحياء العلوم باللغة العربية (RTL)، بنيته من الصفر حتى النشر على الإنتاج: دروس مرئية ومسموعة ومكتوبة مرتبة في سلاسل، مكتبة كتب، أخبار وأنشطة، ألبومات صور، علماء، وبحث عربي، مع لوحة إدارة محتوى.

- هيكلة الموقع في 10 تطبيقات Django بنمط طبقي موحد.
- كاش Redis آمن عند الفشل: الصفحة الرئيسية من 11 استعلاماً إلى صفر.
- رفع ملفات حتى 2 جيجابايت مباشرة إلى S3 مع إمكانية الاستئناف.
- واجهة REST محمية بـ JWT مع توثيق OpenAPI.
- خادم MCP يتيح لوكلاء الذكاء الاصطناعي اقتراح تعديلات تمر عبر موافقة المسؤول.
- نشر بـ Docker / Nginx / Cloudflare / Coolify مع دليل تشغيل.

</div>
</details>

[← All projects](../README.md)
