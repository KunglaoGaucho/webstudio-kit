---
name: design-tokens-ui
description: Use ao estruturar CSS global, Tailwind config, variáveis de tema e componentes base (botões, inputs, cards, navbar, formulários, primitivos shadcn/Radix).
---

# Engenharia de Tokens & Componentes Elegantes

1. **Camada Semântica Obrigatória**:
   - Declare em `:root` os tokens do `docs/design/design-system.md`: `--bg-canvas`, `--bg-surface`, `--bg-elevated`, `--text-primary`, `--text-secondary`, `--border-subtle`, `--accent`, `--accent-foreground`, `--radius-sm`, `--radius-md`, `--radius-lg`.
2. **Despadronização de Bibliotecas**:
   - Se usar Tailwind ou shadcn/ui, nunca mantenha a aparência default. Ajuste raios de borda, altura de inputs/botões, peso das fontes, foco (`focus-visible`) e substitua sombras pesadas por bordas sutis ou contraste de superfície.
3. **Acabamento Óptico**:
   - Raios concêntricos em cards aninhados: `raio_externo = raio_interno + padding`.
   - `font-variant-numeric: tabular-nums` em preços, métricas, datas e contadores.
   - Botões e inputs com estados visuais nítidos para `hover`, `active`, `focus-visible`, `disabled` e `loading`.
