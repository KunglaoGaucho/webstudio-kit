---
name: web-guidelines-audit
description: Use ao revisar páginas finalizadas, rodar /polish ou auditar qualidade visual, acessibilidade, responsividade e prontidão para deploy estático AWS.
---

# Auditoria Rigorosa de Qualidade Web

Valide no código e no navegador via Playwright MCP:
1. **Responsividade Real (`1440px`, `768px`, `390px`)**:
   - Zero overflow horizontal (`document.documentElement.scrollWidth <= window.innerWidth`).
   - Espaçamentos verticais adaptados no mobile e alvos de toque com mínimo de `44x44px`.
2. **Tipografia & Contraste**:
   - Contraste mínimo WCAG AA (`4.5:1` texto normal, `3:1` títulos grandes).
   - Nenhuma linha órfã estranha nos títulos principais do Hero.
3. **Semântica & Acessibilidade**:
   - Hierarquia única de `<h1>` seguido por `<h2>`/`<h3>` lógicos, landmarks (`<header>`, `<main>`, `<nav>`, `<footer>`), `alt` descritivo em imagens e `<label>` vinculado em todos os campos de formulário.
4. **Checklist Static-First (S3/CloudFront)**:
   - Nenhum link interno quebrado, imagens com dimensões definidas (zero CLS) e `npm run build` gerando pasta estática limpa sem erros.
