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

![Admin dashboard (user details blurred)](images/admin-dashboard.png)

![Swagger page of the platform REST API](images/api-swagger.png)
<sub>Admin CMS dashboard: content counts, items needing review and a site-readiness gauge. The account area is blurred.</sub>

## What it is

A complete website for a school that revives the Islamic sciences: video, audio and written lessons grouped into series, a book library, news and activities, photo albums, a scholars directory and Arabic search, all editable from a content-management dashboard. It runs in production on its own server.

## Architecture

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

## Key engineering decisions

| Problem | Decision | Result |
|---|---|---|
| Slow homepage under repeated reads | Redis cache-aside with time-versioned, signal-driven invalidation and a database fallback | Homepage queries **11 to 0**, response time **127 ms to 37 ms** (measured on generated data) |
| Two editors overwriting each other in the CMS | Hybrid locking: a SHA-256 row fingerprint checked on save, under a short `select_for_update` lock | A stale save is refused; no migration needed |
| Large media files blocked by the 50 MB nginx limit | Resumable multipart uploads straight from the browser to S3-compatible storage | Files up to 2 GB bypass the app server |
| Leaked or shared upload tokens | Tokens bound to the uploading user; 10-minute part URLs, 1-hour save token | Limits the damage of a leaked token |
| AI agents suggesting content changes | MCP server with a propose-then-approve queue instead of direct writes | No suggestion goes live without admin approval |
| Arabic search quality | Text normalization plus PostgreSQL trigram indexes | Typo-tolerant Arabic search |
| Unknown behaviour under load | Load test with Locust and Claude Code on a local 2-core copy with generated data | 100 simultaneous visitors at **91 ms** p95, no errors |
| Query regressions | Tests that pin query counts for every page and API list | Regressions fail the build |

## Also delivered

- DRF REST API with JWT authentication and OpenAPI documentation.
- Technical SEO (sitemaps, JSON-LD), MkDocs documentation and a manual test plan.
- Deployment on Docker, Nginx, Cloudflare and Coolify with a written runbook.
- Diagnosed a missing download progress bar to Traefik Gzip compression, and fixed slow YouTube imports by adding Gunicorn threads.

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
