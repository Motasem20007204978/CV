# Chmala

> A system for pharmacists that stays in sync with Dawak.

| | |
|---|---|
| **Role** | Backend Engineer at MOHAMMED TARFA LIMITED (Sep 2025 to Oct 2026) |
| **Live site** | <https://chmala.com/> |
| **Type** | Work experience, shown here at architecture level only (no client data) |
| **Stack** | Django, DRF, PostgreSQL, Celery |

![Chmala language screen](images/chmala.jpg)

## What I worked on

- **OTP/JWT** authentication flows.
- **PostgreSQL trigram search** with **GIN** indexes.
- An **HMAC**-secured sync bridge between Dawak and Chmala, with **Celery** event sync.

## Problems solved

| Problem | Fix |
|---|---|
| Open/closed status could be wrong for pharmacies outside one fixed time zone. | The time zone now comes from the pharmacy's coordinates, with support for several shifts a day. |
| Chmala and Dawak had to stay in sync even when one side was down. | Signed background events with retries, and a guard against echo loops. |

![Sync flow between Chmala and Dawak](images/sync-flow.png)

[← All projects](../README.md)
