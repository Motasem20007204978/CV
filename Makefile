# Build the CV PDFs: make build   (or: make one CV=cv-backend-engineer.yaml OUT=cvs/backend-engineer/x.pdf)
PY ?= python3
RENDER = rendercv render

.PHONY: setup build watch

setup:
	$(PY) -m venv env && env/bin/pip install -r requirements.txt

build:
	$(RENDER) Motasem_Mobayyed_CV.yaml -d design.yml -pdf cvs/main/Motasem_Al-Mobayyed_CV_main.pdf
	$(RENDER) cv-backend-engineer.yaml -d design.yml -pdf cvs/backend-engineer/Motasem_Al-Mobayyed_CV_backend-engineer.pdf
	$(RENDER) cv-ai-engineer.yaml -d design.yml -pdf cvs/ai-engineer/Motasem_Al-Mobayyed_CV_ai-engineer.pdf
	$(RENDER) cv-fullstack-mobile.yaml -d design.yml -pdf cvs/fullstack-mobile/Motasem_Al-Mobayyed_CV_fullstack-mobile.pdf
	$(RENDER) cv-devops-platform.yaml -d design.yml -pdf cvs/devops-platform/Motasem_Al-Mobayyed_CV_devops-platform.pdf
	$(RENDER) cv-observability-engineer.yaml -d design.yml -pdf cvs/observability-engineer/Motasem_Al-Mobayyed_CV_observability-engineer.pdf
	$(RENDER) cv-seo-engineer.yaml -d design.yml -pdf cvs/seo-engineer/Motasem_Al-Mobayyed_CV_seo-engineer.pdf
	$(RENDER) system-developer-cv.yml -d design.yml -pdf cvs/system-developer/Motasem_Al-Mobayyed_CV_system-developer.pdf

watch:
	$(RENDER) $(CV) -d design.yml --watch
