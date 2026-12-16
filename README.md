# Motasem Al-Mobayyed — CV

A professional CV powered by [RenderCV](https://github.com/sinaatalay/rendercv), maintaining resume data in YAML and rendering it to PDF, Markdown, HTML, and Typst.

## About

**Motasem Al-Mobayyed** — Senior Backend Engineer & AI Systems Architect based in Gaza, Palestine.  
Specializing in Python, Django, scalable RESTful APIs, real-time systems, and AI Agentic workflows.

- **Email**: motasemalmobayyed@gmail.com
- **LinkedIn**: [motasem-mbyd](https://linkedin.com/in/motasem-mbyd)
- **GitHub**: [Motasem20007204978](https://github.com/Motasem20007204978)

## Project Structure

```
.
├── Motasem_Mobayyed_CV.yaml    # Main CV content (experience, projects, skills, etc.)
├── ATS-tested.yaml             # ATS-optimized variant
├── system-developer-cv.yml     # System-developer-focused variant
├── design.yml                  # Design/layout configuration (theme, fonts, colors)
├── assets/
│   └── profile.png             # Profile photo
├── rendercv_output/            # Generated output files (gitignored — run render to produce)
├── requirements.txt            # Python dependencies (rendercv==2.6)
└── README.md
```

## Getting Started

### Prerequisites

- Python 3.10+

### Installation

```bash
# Clone the repository
git clone https://github.com/Motasem20007204978/cv.git
cd cv

# Create and activate a virtual environment
python -m venv env

# Windows
env\Scripts\activate

# macOS/Linux
source env/bin/activate

# Install dependencies
pip install -r requirements.txt
```

### Generate Output Files

The `rendercv_output/` directory is gitignored and not included in the repository.  
Run this command to generate all output files locally:

```bash
rendercv render Motasem_Mobayyed_CV.yaml
```

This produces the following files in `rendercv_output/`:

| File | Format |
|---|---|
| `Motasem_Al-Mobayyed_CV.pdf` | PDF (print-ready) |
| `Motasem_Al-Mobayyed_CV.md` | Markdown |
| `Motasem_Al-Mobayyed_CV.html` | HTML |
| `Motasem_Al-Mobayyed_CV.typ` | Typst source |

### Watch Mode (live reload while editing)

```bash
rendercv render Motasem_Mobayyed_CV.yaml --watch
```

## Customization

### CV Content

Edit `Motasem_Mobayyed_CV.yaml`. Sections include:

- Personal info (name, headline, photo, location, contact, social networks)
- Summary
- Experience
- Projects
- Education
- Courses & certifications
- Skills
- Languages

### Design

Edit `design.yml` to control:

- **Theme**: `classic` (currently active), `moderncv`, `engineeringresumes`, `sb2nov`
- **Colors**: name, headline, links, section titles, body, footer
- **Typography**: font family (`Source Sans 3`), sizes, line spacing, alignment
- **Layout**: page margins (0.7in), header alignment, photo position/size
- **Templates**: footer, date formats, entry layouts

## Tech Stack

| Skill Area | Technologies |
|---|---|
| Backend & AI | Python, Django 6.0, DRF, PydanticAI, CrewAI, OpenAI/Anthropic SDKs, Celery, Redis, WebSockets |
| Databases | PostgreSQL, SQLite, query optimization, PII encryption |
| API & Security | RESTful APIs, JWT, OAuth, RBAC, Circuit Breakers, Idempotency |
| DevOps | Docker, Gunicorn, Nginx, Linux, Makefiles, Pre-commit hooks |
| Observability | OpenTelemetry, Prometheus, Grafana, Loki, Jaeger |
| Automation | Selenium, BeautifulSoup, Multiprocessing, Meta Cloud API |

## License

[MIT](LICENSE)
