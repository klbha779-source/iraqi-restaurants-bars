# 🍹 Iraqi Restaurants & Bars — Multi-Brand Website

A professional, multi-brand single-page website showcasing 5 unique Iraqi restaurants and bars. Built with vanilla HTML/CSS/JS — zero build step, instant load.

## 🏪 Restaurants

| # | Name | Accent Color |
|---|------|-------------|
| 1 | مطعم محمد الحلاج | Neon Amber |
| 2 | قيس | Neon Cyan |
| 3 | قيس ابو تيس | Neon Magenta |
| 4 | مطعم حنوش الفوشه | Neon Emerald |
| 5 | مطعم حنوشه الفوشه | Neon Violet |

## ✨ Features

- **Glassmorphism + Neumorphism** hybrid design
- **Gradient mesh** backgrounds with parallax
- **Micro-animations** and scroll-triggered reveals
- **Interactive drink cards** with hover effects
- **Dark theme** with 5 unique neon accent colors
- **Drink menu** with category filtering + search
- **Animated price counters** (IQD)
- **Custom cursor trail**
- **Dark/light theme toggle**
- **Animated loading screen**
- **Responsive mobile-first** design
- **Hash routing** for deep-linking each restaurant
- **SEO optimized** with OpenGraph + JSON-LD
- **Analytics** integrated

## 📁 Project Structure

```
├── index.html          # Main SPA entry point
├── styles.css          # Complete design system
├── script.js           # Interactivity & animations
├── data.js             # Restaurant & drink data
├── seo-head.html       # SEO meta tags snippet
├── analytics.html      # Analytics snippet
├── deploy.sh           # Deployment script
├── .github/
│   └── workflows/
│       └── deploy.yml  # GitHub Actions CI/CD
├── .gitignore
├── LICENSE
└── README.md
```

## 🚀 Deployment

**Live URL:** https://klbha779-source.github.io/iraqi-restaurants-bars/

### GitHub Pages (Automated)

Push to `main` branch triggers automatic deployment via GitHub Actions.

> **Note:** The custom GitHub Actions workflow (`.github/workflows/deploy.yml`) is included in the local repository but requires the `workflow` OAuth scope to push. To enable it, either:
> 1. Add the `workflow` scope to your GitHub token: `gh auth refresh -s workflow`
> 2. Or manually create the file at `.github/workflows/deploy.yml` using the GitHub web UI
> 3. GitHub's built-in `pages-build-deployment` workflow is already active and handles deployment automatically

### Manual Deploy

```bash
chmod +x deploy.sh
./deploy.sh
```

### Local Development

Simply open `index.html` in a browser. No build step required.

## 🛠 Tech Stack

- **HTML5** — Semantic markup, ARIA accessibility
- **CSS3** — Custom properties, Grid, Flexbox, animations
- **Vanilla JS** — ES6+, IntersectionObserver, rAF
- **GitHub Pages** — Static hosting
- **GitHub Actions** — CI/CD pipeline

## 📊 Performance

- Zero build step
- Lazy loading for images
- Critical CSS inlined
- Minified assets
- Lighthouse score target: 90+

## ♿ Accessibility

- ARIA labels and roles
- Keyboard navigation
- `prefers-reduced-motion` support
- Semantic HTML structure
- Focus management

## 📄 License

MIT License — see [LICENSE](LICENSE) for details.