# Quran Center Attendance & Evaluation App

> An offline-first Android app for Quran memorization centers, with conflict-safe two-way sync between on-device SQLite and a PostgreSQL server.

![Python](https://img.shields.io/badge/Python-Flet-0175C2?style=flat-square)
![DDD](https://img.shields.io/badge/Architecture-Domain--Driven%20Design-444?style=flat-square)
![Android](https://img.shields.io/badge/Platform-Android-3DDC84?style=flat-square)

| | |
|---|---|
| **Role** | Full-stack developer |
| **Users** | Teachers, administrators and parents |
| **Stack** | Python, Flet (Flutter-backed), SQLAlchemy, SQLite, PostgreSQL, Domain-Driven Design, Android |

## Architecture

```mermaid
flowchart TB
    subgraph DEV[Android device - Flet app]
        UI[Flet UI<br/>teacher / admin / parent] --> APP[Application layer]
        APP --> DOM[Domain layer - DDD]
        APP --> INF[Infrastructure<br/>SQLAlchemy]
        INF --> SL[(SQLite<br/>UUID keys, soft deletes)]
        CA[Version-stamped cache] --- APP
    end

    SY[Background sync thread] <-->|bidirectional<br/>schema-version check| SL
    SY <--> PGS[(PostgreSQL server)]
    RC[Remote config<br/>credentials] --> SY

    subgraph REL[Release pipeline]
        BLD[Build APK<br/>bytecode precompile, asset resize] --> DIST[Distribution]
    end
    DIST -->|in-app auto-updater<br/>stages APK, calls installer| DEV
```

## Highlights

- **Clean DDD split** (domain / infrastructure / application) from day one, a boundary that held through the whole project without being re-flattened.
- **Conflict-safe offline sync:** on-device UUID keys, soft deletes that propagate, and remote schema-version checks.
- **Android concurrency fixes:** blocking SQLite calls on the event loop, UI updates from background threads and connection-pool contention, solved with `StaticPool`, `NullPool` and `QueuePool` strategies.
- **N+1 elimination:** about 7 queries per student per render found through profiling, then removed with a **version-stamped cache** so both UI writes and the background sync thread keep reads fresh.
- **Android distribution pipeline:** bytecode precompilation, asset resizing, a remote-config credential flow and an in-app auto-updater that stages APKs to Downloads and invokes the Android installer.

## Screenshots

Taken from the running app on a throwaway database with generated sample data only. No real student data appears.

| Login | Admin: daily view | Teacher: evaluation |
|---|---|---|
| ![Login](images/login.png) | ![Admin daily view](images/admin.png) | ![Teacher evaluation](images/teacher.png) |

Source: [Khalil96N/quran-center-management](https://github.com/Khalil96N/quran-center-management) (private).

<details>
<summary><b>ملخص بالعربية</b></summary>

<div dir="rtl">

تطبيق أندرويد لمراكز تحفيظ القرآن للمعلمين والإداريين وأولياء الأمور، يعمل بدون إنترنت مع مزامنة ثنائية الاتجاه بين SQLite و PostgreSQL.

- معمارية Domain-Driven Design واضحة (domain / infrastructure / application).
- مزامنة آمنة من تعارض البيانات: مفاتيح UUID على الجهاز، حذف ناعم، وفحص إصدار المخطط.
- إصلاح مشاكل التزامن في أندرويد والقضاء على نمط N+1 (حوالي 7 استعلامات لكل طالب في كل عرض).
- خط إنتاج كامل لحزم APK مع تحديث تلقائي داخل التطبيق.

</div>
</details>

[← All projects](../README.md)
