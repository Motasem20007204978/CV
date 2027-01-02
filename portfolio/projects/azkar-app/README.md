# Azkar Devotional App

> An Islamic devotional app with tap-to-count dhikr, offline prayer times and content that updates remotely, with no new app release needed.

![Python](https://img.shields.io/badge/Python-Flet-0175C2?style=flat-square)
![Android](https://img.shields.io/badge/Platform-Android-3DDC84?style=flat-square)
![Storage](https://img.shields.io/badge/Content-S3--compatible%20JSON-FF9900?style=flat-square)

| | |
|---|---|
| **Role** | Mobile developer |
| **Source** | [azkar-ghommaryya on GitHub](https://github.com/Motasem20007204978/azkar-ghommaryya) (public, MIT) |
| **Stack** | Python, Flet (Flutter-backed), Android, Hetzner Object Storage (S3), flet-geolocator, adhanpy, pytest |

## Problem

Daily azkar and prayer times have to work offline, and the texts need fixing and extending without shipping a new app each time.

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

- **Content-driven UI:** menus and sections are built from versioned JSON on S3-compatible storage, so new content needs no app release.
- **Offline prayer times** from GPS or a searchable city list, with typo-tolerant Arabic and English search, Android location-permission handling and a city list that updates without a new APK.
- **Two-stage update system:** an optional update first, then a required one with a blocking screen. Upgrades are protected by migrating saved favorites, writing files atomically and recovering from damaged data files.
- **Release hardening:** a publish script that validates versions before upload, APK checks that reject leaked files and debug signatures, `pytest` tests and a written release checklist.

## Bugs and issues solved

| Symptom | Cause | Fix |
|---|---|---|
| A damaged data file could stop the app from starting | Files could be left partly written | Atomic saves, and damaged files no longer block startup |
| The splash screen could not paint until loading finished, then waited a fixed 3 seconds | App state was built on the UI thread | Load it in a background thread and leave when ready (1.2 s minimum) |
| Previous and next arrows were swapped in the reader | Right-to-left layout | Swapped them back |
| The strict release build failed on Windows | The script expanded the APK name too early and called `make` again | Name the APK first and run the checks directly |
| Dependencies with known vulnerabilities | Old versions of certifi, msgpack and oauthlib | Upgraded them |

## Screenshots

<img src="images/azkar-home.png" width="250" alt="Azkar app: home" /> <img src="images/azkar-tasbih.png" width="250" alt="Azkar app: tasbih counter" /> <img src="images/azkar-city-picker.png" width="250" alt="Azkar app: city picker" />

<details>
<summary><b>ملخص بالعربية</b></summary>

<div dir="rtl">

تطبيق أذكار وأوراد وحِكَم بعدّاد للذكر وحساب أوقات الصلاة دون إنترنت ومحتوى يُحدَّث عن بُعد.

- نقل المحتوى إلى JSON مُصدَّر من تخزين كائنات متوافق مع S3، لفصل تحديث المحتوى عن إصدارات التطبيق.
- نظام تحديث على مرحلتين (اختياري ثم إلزامي) مع حماية المفضلة والبيانات التالفة.
- سكربت نشر المحتوى وفحوصات للـ APK واختبارات pytest وقائمة تحقق للإصدار.

</div>
</details>

[← All projects](../README.md)
