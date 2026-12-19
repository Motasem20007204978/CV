# Motasem Al-Mobayyed

**Portfolio site:** <https://motasem20007204978.github.io/CV/> (source: [`index.html`](index.html))

**Backend Software Engineer** based in Gaza, Palestine. I turn business requirements into scalable, secure systems, with explicit trade-offs across caching, concurrency, search and security. Production work in Python, Django, PostgreSQL, Redis, Flet and Flutter, delivered with Docker, Nginx and CI/CD.

[![LinkedIn](https://img.shields.io/badge/LinkedIn-motasem--mbyd-0A66C2?style=flat-square&logo=linkedin)](https://linkedin.com/in/motasem-mbyd)
[![GitHub](https://img.shields.io/badge/GitHub-Motasem20007204978-181717?style=flat-square&logo=github)](https://github.com/Motasem20007204978)
[![Khamsat](https://img.shields.io/badge/Khamsat-motasem__anwar-2E7D32?style=flat-square)](https://khamsat.com/user/motasem_anwar)
[![Mostaql](https://img.shields.io/badge/Mostaql-Motasem2000-2386C8?style=flat-square)](https://mostaql.com/u/Motasem2000)
[![Forlanso](https://img.shields.io/badge/Forlanso-profile-444?style=flat-square)](https://www.forlanso.com/ar/motasem-al-mobayyed)
[![Live site](https://img.shields.io/badge/live-alghommaria.org-1a4731?style=flat-square)](https://alghommaria.org/)

## Contents

| Section | What you will find |
|---|---|
| [Projects](portfolio/projects/README.md) | Seven case studies with architecture diagrams and engineering decisions |
| [Websites](portfolio/websites/README.md) | Live sites: Alghommaria, Dawakapp, TechCare |
| [Certifications](portfolio/certifications/README.md) | Coursera certifications, education and training |
| [Skills](portfolio/skills/README.md) | Technology map and system-design focus |
| [CVs](cvs/README.md) | Eight role-focused CVs with downloadable PDFs and the YAML sources |

## Featured: Alghommaria School Platform

A live Arabic (RTL) school platform that I designed, built and deployed alone.

![Admin dashboard](portfolio/projects/alghommaria-school-platform/images/admin-dashboard.png)

- Redis cache-aside with a database fallback: homepage queries **11 to 0**, response time **127 ms to 37 ms** (measured on generated data).
- Resumable direct-to-S3 uploads up to 2 GB, with user-bound, short-lived tokens.
- MCP server where AI-agent suggestions need admin approval before going live.
- Hybrid locking (SHA-256 row fingerprint plus `select_for_update`) so editors cannot overwrite each other.

[Read the case study](portfolio/projects/alghommaria-school-platform/README.md) · [Visit the site](https://alghommaria.org/)

## CVs

Role-focused versions, each with a PDF: [General](cvs/main/README.md) · [Backend](cvs/backend-engineer/README.md) · [AI integration](cvs/ai-engineer/README.md) · [Full-stack and mobile](cvs/fullstack-mobile/README.md) · [Platform and DevOps](cvs/devops-platform/README.md) · [Observability](cvs/observability-engineer/README.md) · [Technical SEO](cvs/seo-engineer/README.md) · [Database systems](cvs/system-developer/README.md)

## All projects

| Project | Summary |
|---|---|
| [Alghommaria School Platform](portfolio/projects/alghommaria-school-platform/README.md) | Live Django platform with CMS, REST API, MCP server and S3 uploads |
| [Dawak Platform](portfolio/projects/dawak-platform/README.md) | Real-time pharmacy discovery SaaS with AI recognition and WhatsApp dispatch |
| [Quran Center App](portfolio/projects/quran-center-app/README.md) | Offline-first Android app with SQLite to PostgreSQL sync |
| [Azkar Devotional App](portfolio/projects/azkar-app/README.md) | Android app with remote content and offline prayer times |
| [REST API Platforms](portfolio/projects/rest-api-platforms/README.md) | Social media, food delivery, B2B leads and drug-store backends |
| [Scraping & Automation](portfolio/projects/scraping-automation/README.md) | 100,000+ records extracted, time cut by over 60% |
| [Rawdat Al-Mutoon](portfolio/projects/rawdat-al-mutoon/README.md) | In development: offline-first Flutter app with signed updates |

## Contact

- Email: motasemalmobayyed@gmail.com
- LinkedIn: [motasem-mbyd](https://linkedin.com/in/motasem-mbyd)
- GitHub: [Motasem20007204978](https://github.com/Motasem20007204978)
- Freelance: [Khamsat](https://khamsat.com/user/motasem_anwar) · [Mostaql](https://mostaql.com/u/Motasem2000) · [Forlanso](https://www.forlanso.com/ar/motasem-al-mobayyed)

> Client projects are shown at architecture level only. No client data or credentials appear here.

---

The CVs are written in YAML and rendered with [RenderCV](https://github.com/rendercv/rendercv); build steps are in [`cvs/README.md`](cvs/README.md). Licensed under [MIT](LICENSE).
