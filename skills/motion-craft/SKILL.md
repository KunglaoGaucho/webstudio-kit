---
name: motion-craft
description: Use ao criar transições CSS, efeitos de hover, revelação no scroll, menus móveis ou animações com Motion/GSAP.
---

# Coreografia & Movimento Intencional

1. **Curvas e Tempos**:
   - Microinterações de UI (`hover`, `focus`, `active`): `140ms` a `200ms` com `cubic-bezier(0.2, 0, 0, 1)`.
   - Revelação editorial de entrada: `450ms` a `650ms` com desaceleração limpa `cubic-bezier(0.22, 1, 0.36, 1)`.
   - Evite efeitos elásticos exagerados (`bounce`), rotações gratuitas ou parallax pesado que prejudique a leitura.
2. **Leveza & Custo Zero de Runtime**:
   - Priorize CSS puro (`transition`, `@keyframes`, `IntersectionObserver` leve) antes de instalar bibliotecas pesadas de animação.
   - Anime exclusivamente `transform` e `opacity`.
   - Respeite sempre `@media (prefers-reduced-motion: reduce)` removendo deslocamentos e mantendo opacidade imediata.
