# Azkar Devotional App

> An Islamic devotional app with tap-to-count dhikr, offline prayer times and content that updates remotely, with no new app release needed.

![Python](https://img.shields.io/badge/Python-Flet-0175C2?style=flat-square)
![Android](https://img.shields.io/badge/Platform-Android-3DDC84?style=flat-square)
![Storage](https://img.shields.io/badge/Content-S3--compatible%20JSON-FF9900?style=flat-square)

| | |
|---|---|
| **Role** | Mobile developer |
| **Source** | [azkar-ghommaryya on GitHub](https://github.com/Motasem20007204978/azkar-ghommaryya) (public, MIT) |
| **Stack** | Python, Flet (Flutter-backed), Android, Hetzner Object Storage (S3), flet-geolocator, adhanpy, pytest; Kivy/KivyMD (legacy version) |

## Content pipeline

```mermaid
flowchart LR
    ADM[Content editor] -->|versioned JSON| OS[(S3-compatible<br/>object storage)]
    OS -->|checked without<br/>blocking startup| APP

    subgraph APP[Flet Android app]
        direction TB
        R[Lazy-imported routes] --> AZ[Azkar / awrad / hikam]
        AZ --> CT[Tap-to-count<br/>day-boundary progress]
        PT[Prayer times<br/>adhan + tzdata Asia/Gaza]
    end

    BLD[flet build apk/aab] --> GD[(Google Drive)]
    GD -->|update checker| APP
```

## Highlights

- **Framework migration:** rewrote a Kivy/KivyMD prototype in **Flet** to fix Arabic RTL rendering and packaging problems.
- **Content-driven UI:** menus and sections are built from versioned JSON on S3-compatible storage, so new content needs no app release.
- **Offline prayer times** from GPS or a searchable city list, with typo-tolerant Arabic and English search, Android location-permission handling and a city list that updates without a new APK.
- **Two-stage update system:** an optional update first, then a required one with a blocking screen. Upgrades are protected by migrating saved favorites, writing files atomically and recovering from damaged data files.
- **Release hardening:** a publish script that validates versions before upload, APK checks that reject leaked files and debug signatures, `pytest` tests and a written release checklist.

<!-- Screenshots: add files to images/ and link them here, e.g. ![Prayer times](images/prayer-times.png) -->

<details>
<summary><b>ملخص بالعربية</b></summary>

<div dir="rtl">

تطبيق أذكار وأوراد وحِكَم بعدّاد للذكر وحساب أوقات الصلاة دون إنترنت ومحتوى يُحدَّث عن بُعد.

- إعادة كتابة التطبيق من Kivy/KivyMD إلى Flet لحل مشاكل عرض العربية (RTL) وتغليف أندرويد.
- نقل المحتوى إلى JSON مُصدَّر من تخزين كائنات متوافق مع S3، لفصل تحديث المحتوى عن إصدارات التطبيق.
- نظام تحديث على مرحلتين (اختياري ثم إلزامي) مع حماية المفضلة والبيانات التالفة.
- سكربت نشر المحتوى وفحوصات للـ APK واختبارات pytest وقائمة تحقق للإصدار.

</div>
</details>

[← All projects](../README.md)
