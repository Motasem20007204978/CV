# Scraping & Automation Pipelines

> Data-extraction systems for dynamic websites and public APIs, built for throughput, clean output and fault tolerance.

![Python](https://img.shields.io/badge/Python-Selenium%20%7C%20BeautifulSoup-3776AB?style=flat-square)
![Parallel](https://img.shields.io/badge/Parallel-Multiprocessing-444?style=flat-square)

## Pipeline

```mermaid
flowchart LR
    T[Dynamic sites / public APIs] --> W

    subgraph W[Extraction workers - multiprocessing]
        S1[Selenium]
        S2[BeautifulSoup / Requests]
    end

    W --> CL[Cleaning + regex sanitization]
    CL --> DB[(SQLite<br/>100,000+ records)]
    CL --> JS[JSON datasets]
    CL --> IM[Image processing - PIL] --> PDF[PDF files]
    W -.-> LG[Error handling + logging]
```

## Projects

| Project | Stack | Outcome |
|---|---|---|
| **Maroof business data scraping** | Python, SQLite, multiprocessing | **100,000+ business records** from public APIs into a normalized database; multiprocessing cut extraction time by **over 60%**; optimized inserts and fault-tolerant runs |
| **Atyab Tabkha recipe scraper** *(TechCare work, 2025)* | Python, Selenium, BeautifulSoup, multiprocessing | Parallel extraction of dynamically rendered recipes into structured **JSON** |
| **Manga scraping automation** | Python, Selenium, PIL, regex | Automated extraction and conversion of large image sets into **PDF files**, with regex-sanitized naming, structured storage, error handling and logging |

![Scraped magazine records exported as a table](images/excel-output.jpg)
<sub>Sample output: 1,380 magazine records ([source](https://github.com/Motasem20007204978/Web_Scraping_Projects)).</sub>

<details>
<summary><b>ملخص بالعربية</b></summary>

<div dir="rtl">

أنظمة استخراج وأتمتة بيانات من مواقع ديناميكية وAPIs عامة:

- استخراج أكثر من 100,000 سجل تجاري في قاعدة بيانات منظمة، وتقليل الزمن بأكثر من 60% بالمعالجة المتوازية.
- استخراج وصفات من مواقع ديناميكية إلى مجموعات JSON منظمة بمعمارية قابلة لإعادة الاستخدام.
- أتمتة تحويل أعداد كبيرة من الصور إلى ملفات PDF مع تسمية وتخزين منظّم ومعالجة أخطاء وسجلات.

</div>
</details>

[← All projects](../README.md)
