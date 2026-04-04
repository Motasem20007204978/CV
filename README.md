# CV/Resume Generator with RenderCV

A professional CV/Resume generator powered by [RenderCV](https://github.com/sinaatalay/rendercv), converting YAML-based CV data into beautifully formatted PDF, Markdown, and Typst documents.

## 📋 About

This project uses RenderCV to generate professional CVs from structured YAML files. It provides a clean, version-controlled approach to maintaining and updating your CV with automatic rendering to multiple formats.

## ✨ Features

- **YAML-based CV data**: Easy to edit and version control
- **Multiple output formats**: PDF, Markdown, HTML, and Typst
- **Professional themes**: Classic and modern design options
- **Live preview**: Watch mode for real-time updates
- **Customizable design**: Full control over colors, typography, and layout

## 📁 Project Structure

```
.
├── Motasem_Mobayyed_CV.yaml    # Main CV configuration
├── AST_Based_CV.yml            # Alternative CV format
├── design.yml                  # Design configuration
├── assets/                     # Images and resources
├── rendercv_output/            # Generated CV files (gitignored)
├── requirements.txt            # Python dependencies
└── README.md                   # This file
```

## 🚀 Getting Started

### Prerequisites

- Python 3.10 or higher
- pip (Python package installer)

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
   cd YOUR_REPO_NAME
   ```

2. **Create a virtual environment** (recommended)

   ```bash
   python -m venv env

   # On Windows
   env\Scripts\activate

   # On macOS/Linux
   source env/bin/activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

### Usage

#### Generate CV

To render your CV once:

```bash
rendercv render Motasem_Mobayyed_CV.yaml
```

#### Watch Mode

For live updates while editing:

```bash
rendercv render Motasem_Mobayyed_CV.yaml --watch
```

The generated files will be available in the `rendercv_output/` directory.

#### Available Formats

- **PDF**: `rendercv_output/Motasem_Al-Mobayyed_CV.pdf`
- **Markdown**: `rendercv_output/Motasem_Al-Mobayyed_CV.md`
- **HTML**: `rendercv_output/Motasem_Al-Mobayyed_CV.html`
- **Typst**: `rendercv_output/Motasem_Al-Mobayyed_CV.typ`

## 📝 Customization

### Editing Your CV

Edit the `Motasem_Mobayyed_CV.yaml` file to update your CV content. The file includes sections for:

- Personal information (name, contact details, social networks)
- Professional summary
- Work experience
- Projects
- Education
- Courses and certifications
- Technical skills
- Languages

### Customizing Design

Modify the `design` section in the YAML file to customize:

- **Colors**: Name, headings, links, body text
- **Typography**: Font family, sizes, line spacing
- **Layout**: Margins, spacing, alignment
- **Header**: Photo positioning and styling
- **Section titles**: Style and formatting

## 🎨 Available Themes

RenderCV supports multiple built-in themes:

- `classic` (default)
- `moderncv`
- `engineeringresumes`
- `sb2nov`

Change the theme in your YAML file:

```yaml
design:
  theme: classic
```

## 📚 Documentation

For more information about RenderCV features and configuration options:

- [RenderCV Documentation](https://docs.rendercv.com/)
- [RenderCV GitHub Repository](https://github.com/sinaatalay/rendercv)

## 🤝 Contributing

Feel free to fork this repository and customize it for your own CV needs!

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🔗 Connect

- **LinkedIn**: [motasem-mbyd](https://linkedin.com/in/motasem-mbyd)
- **GitHub**: [Motasem20007204978](https://github.com/Motasem20007204978)
- **Email**: motasemalmobayyed@gmail.com

---

**Note**: Remember to update the repository URL, username, and personal information in this README after forking or cloning.
