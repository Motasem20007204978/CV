# Dawak Platform

> A real-time pharmacy discovery SaaS: an AI pipeline recognizes the requested medicine, and a ranked dispatcher asks nearby pharmacies over WhatsApp.

![Django](https://img.shields.io/badge/Django-6.0-092E20?style=flat-square)
![Realtime](https://img.shields.io/badge/Realtime-Celery%20%7C%20Redis%20%7C%20WebSockets-DC382D?style=flat-square)
![Observability](https://img.shields.io/badge/Observability-OpenTelemetry%20%7C%20Prometheus-E6522C?style=flat-square)

| | |
|---|---|
| **Role** | Backend Engineer at MOHAMMED TARFA LIMITED (Sep 2025 to Oct 2026), on an existing product |
| **Live site** | <https://dawakapp.com/> |
| **Type** | Work experience, shown here at architecture level only (no client data) |
| **Stack** | Django 6.0, PostgreSQL, Celery, Redis, WebSockets, Twilio, Docker, AWS S3, n8n, OpenAI and Anthropic SDKs, OpenTelemetry (Jaeger), Prometheus |

## Architecture

```mermaid
flowchart LR
    C[Customer request] --> AI[AI medicine recognition<br/>OpenAI / Anthropic SDKs]
    AI --> RK[Ranking engine<br/>GPS filter + timezone-aware<br/>atomic PostgreSQL counters]
    RK --> DP[Ranked dispatch orchestrator<br/>Celery + Redis<br/>atomic claim, idempotent transitions]
    DP -->|WhatsApp Flows<br/>Meta Cloud API| PH[Pharmacies]
    PH -->|response| DP
    DP -->|WebSockets| C

    subgraph OBS[Observability and resilience]
        OT[OpenTelemetry -> Jaeger]
        PR[Prometheus]
        CB[Circuit breakers - Redis]
    end
    DP -.-> OBS
    DJ[Django 6.0 multi-tenant API] --- PG[(PostgreSQL)]
    DJ --- S3[(AWS S3)]
    DJ --- DP
```

## What I built

- **AI medicine recognition:** a pipeline on the OpenAI and Anthropic SDKs that turns a free-form request into a medicine match and drives the dispatch orchestrator.
- **Multi-channel dispatch:** WhatsApp Flows through the Meta Cloud API, with **atomic claiming** and **idempotent state transitions** on Redis, so two pharmacies cannot claim the same request.
- **Ranking engine:** GPS-based filtering with timezone-aware daily resets (`timezonefinder`), using atomic PostgreSQL counters.
- **Resilience and observability:** distributed tracing with OpenTelemetry and Jaeger, Prometheus metrics, and Redis-backed circuit breakers around external providers.
- **Multi-tenant design** and production deployment on Docker.

## Problems solved

| Problem | Fix |
|---|---|
| A reply about one medicine hid the pharmacy from searches for all other medicines. | State is tracked per medicine and pharmacy. |
| A partial WhatsApp reply could erase earlier answers. | Replies are merged. |
| Pharmacies were asked about medicines already found elsewhere. | Requests go out one at a time, and confirmed medicines are dropped from unsent ones. |
| Webhook signature verification failed. | The raw body is verified before it is parsed. |
| Linking pharmacies between the two systems. | Admin actions to sync them, switch their backend and fetch working hours from Google Maps. |

![Medicine search flow](images/search-flow.png)

![Admin sync actions flow](images/admin-sync-flow.png)

## Why it matters

Pharmacy search is time-sensitive and many parties act at once. The design focuses on correctness under concurrency (claims and transitions that are safe to retry) and on being able to see what the system is doing in production.

![Dawak medicine search](images/medicine-search.jpg)

![My role on Dawak](images/my-role.jpg)

<details>
<summary><b>ملخص بالعربية</b></summary>

<div dir="rtl">

منصة SaaS لاكتشاف الصيدليات في الوقت الفعلي، عملت عليها كمهندس Backend في MOHAMMED TARFA LIMITED.

- التعرّف الآلي على الأدوية باستخدام OpenAI و Anthropic وتوجيه الطلبات بترتيب ذكي.
- إرسال متعدد القنوات عبر WhatsApp Flows (Meta Cloud API) مع حجز ذري وعمليات متماثلة باستخدام Redis.
- محرك ترتيب يعتمد على الموقع الجغرافي ومناطق زمنية دقيقة وعدّادات ذرية في PostgreSQL.
- مراقبة كاملة: OpenTelemetry (Jaeger) و Prometheus و Circuit Breakers.

</div>
</details>

[← All projects](../README.md)
