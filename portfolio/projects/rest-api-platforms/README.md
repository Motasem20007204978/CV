# REST API Platforms

> Production REST backends for four domains: social media, food delivery, B2B leads and drug-store inventory. They share one proven stack: Django, DRF, Redis, Celery and Docker.

![Django](https://img.shields.io/badge/Django-DRF-092E20?style=flat-square)
![Auth](https://img.shields.io/badge/Auth-JWT%20%7C%20OAuth%20%7C%20OTP-444?style=flat-square)
![Deploy](https://img.shields.io/badge/Deploy-Docker%20%7C%20Gunicorn%20%7C%20Nginx-2496ED?style=flat-square)

![Technology stack](images/tech-stack.png)

## Shared architecture

```mermaid
flowchart LR
    CL[Web / Mobile clients] -->|JWT / OAuth / OTP| NX[Nginx]
    NX --> GU[Gunicorn]
    GU --> DJ[Django + DRF<br/>RBAC, Swagger UI]
    DJ --> PG[(PostgreSQL)]
    DJ <--> RD[(Redis<br/>cache + broker)]
    RD --> CE[Celery workers<br/>notifications, workflows]
    CE --> PG
    DJ <-->|Django Channels| WS[WebSockets<br/>chat, real-time notifications]
    WS --> CL
    DJ -.-> PM[Prometheus metrics]
```

## The four platforms

| Platform | Role | What it does | Stack highlights |
|---|---|---|---|
| **Social Media Platform API** ([source](https://github.com/Motasem20007204978/Social_Media_API)) | Lead backend developer | Posts, real-time chat and notifications | JWT and OAuth, Redis caching, Celery tasks, Prometheus |
| **Food Delivery Management System** | Backend developer | Orders, online payments, restaurant management, geo-based targeting | Multi-role RBAC, OTP authentication, PostgreSQL schema tuning, Celery notifications |
| **Leads Management System (B2B)** | Backend developer | Authentication, payments and the full lead lifecycle with real-time allocation | OTP authentication, RBAC, Redis caching, background processing |
| **Drug Store Management System** ([source](https://github.com/Motasem20007204978/Drug_Store_MS_Project)) | Lead backend developer | Drug inventory, orders, users and notifications | Token authentication, RBAC for Admin and Pharmacy roles, WebSocket notifications, Swagger UI, PyScript frontend |

## Screenshot

![Swagger UI of the Social Media API](images/social-api-swagger.png)
<sub>Swagger UI of the Social Media Platform API.</sub>

## Common practices

- Secure authentication (JWT, OAuth, OTP) with role-based access control.
- Redis caching and Celery background work to keep requests fast under concurrency.
- Real-time features over WebSockets where the product needs them.
- Deployment with Docker, Gunicorn and Nginx, documented with Swagger or OpenAPI.

> The Social Media API and Drug Store projects have public source code (linked above). The food delivery and leads systems are client work, so their code is private; architecture and approach are available to discuss.

<details>
<summary><b>ملخص بالعربية</b></summary>

<div dir="rtl">

مجموعة واجهات REST خلفية آمنة وقابلة للتوسع نفّذتها لقطاعات مختلفة:

- منصة تواصل اجتماعي: منشورات ودردشة وإشعارات لحظية، مصادقة JWT و OAuth، كاش Redis ومهام Celery.
- توصيل طعام: طلبات ومدفوعات وإدارة مطاعم، OTP وصلاحيات متعددة الأدوار (RBAC) واستهداف جغرافي.
- إدارة العملاء المحتملين (B2B): مدفوعات ودورة حياة آلية للعملاء وتوزيع لحظي.
- إدارة مخزون أدوية: صلاحيات Admin/Pharmacy وإشعارات WebSockets وتوثيق Swagger.

</div>
</details>

[← All projects](../README.md)
