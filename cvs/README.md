# CVs

One CV per target role, written in YAML and rendered to PDF with [RenderCV](https://github.com/rendercv/rendercv). Each folder has a README with the focus of that version and a ready-to-download PDF.

| CV | Focus | PDF | Source |
|---|---|---|---|
| [General-purpose CV](main/README.md) | Full picture: system-design decisions, backend, mobile, DevOps and scraping work. | [PDF](main/Motasem_Al-Mobayyed_CV_main.pdf) | [`Motasem_Mobayyed_CV.yaml`](../Motasem_Mobayyed_CV.yaml) |
| [Backend engineering](backend-engineer/README.md) | Production REST APIs, PostgreSQL, caching, async workers, security and deployment. | [PDF](backend-engineer/Motasem_Al-Mobayyed_CV_backend-engineer.pdf) | [`cv-backend-engineer.yaml`](../cv-backend-engineer.yaml) |
| [AI integration](ai-engineer/README.md) | LLM integration (OpenAI, Anthropic), an MCP server with a human-in-the-loop approval queue, AI medicine recognition, WhatsApp Flows automation. | [PDF](ai-engineer/Motasem_Al-Mobayyed_CV_ai-engineer.pdf) | [`cv-ai-engineer.yaml`](../cv-ai-engineer.yaml) |
| [Full-stack and mobile](fullstack-mobile/README.md) | Arabic/RTL web interfaces with Django, HTMX and Tailwind, plus offline-first Android apps with Flet and Flutter. | [PDF](fullstack-mobile/Motasem_Al-Mobayyed_CV_fullstack-mobile.pdf) | [`cv-fullstack-mobile.yaml`](../cv-fullstack-mobile.yaml) |
| [Platform and DevOps](devops-platform/README.md) | Docker, Nginx, Cloudflare and Coolify deployments, S3-compatible storage, observability, runbooks and backup procedures. | [PDF](devops-platform/Motasem_Al-Mobayyed_CV_devops-platform.pdf) | [`cv-devops-platform.yaml`](../cv-devops-platform.yaml) |
| [Observability and performance](observability-engineer/README.md) | OpenTelemetry, Prometheus, Grafana and Loki, query-count tests, caching and circuit breakers. | [PDF](observability-engineer/Motasem_Al-Mobayyed_CV_observability-engineer.pdf) | [`cv-observability-engineer.yaml`](../cv-observability-engineer.yaml) |
| [Technical SEO](seo-engineer/README.md) | Sitemaps, JSON-LD structured data, metadata, site performance and caching on Django sites. | [PDF](seo-engineer/Motasem_Al-Mobayyed_CV_seo-engineer.pdf) | [`cv-seo-engineer.yaml`](../cv-seo-engineer.yaml) |
| [Database systems](system-developer/README.md) | Production databases, secure schemas, reports and data extraction for non-technical teams, backups and access control. | [PDF](system-developer/Motasem_Al-Mobayyed_CV_system-developer.pdf) | [`system-developer-cv.yml`](../system-developer-cv.yml) |

> `ATS-tested.yaml` (an ATS-oriented variant) has no PDF here: it references a photo, `assets/profile.png`, that is not in the repository right now.

## Build a CV

Requires Python 3.10+.

```bash
python -m venv env
env\Scripts\activate          # Windows  (macOS/Linux: source env/bin/activate)
pip install -r requirements.txt   # installs rendercv[full]; the plain package cannot render PDFs

# Or on macOS/Linux, render all CVs: make setup && make build

# Render one CV to PDF (example: backend)
rendercv render cv-backend-engineer.yaml -d design.yml -pdf cvs/backend-engineer/Motasem_Al-Mobayyed_CV_backend-engineer.pdf
```

Live preview while editing: `rendercv render <file>.yaml --watch`.

## Design

Layout and typography are shared by every CV in [`design.yml`](../design.yml): theme `classic`, Source Sans 3, 0.7 in margins. Edit it once to restyle all CVs.
