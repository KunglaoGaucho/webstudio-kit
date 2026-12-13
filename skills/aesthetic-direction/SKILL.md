---
name: aesthetic-direction
description: Use ao iniciar um novo site, landing page ou redesign quando o usuário NÃO fornecer link ou imagem de referência. Define direção de arte, tipografia, cores e ritmo espacial em docs/design/design-system.md.
---

# Direção Estética Autônoma

Consulte o arquivo `archetypes.md` nesta mesma pasta para selecionar bases testadas e siga este processo:

1. **Escolha UM Arquétipo Dominante** alinhado ao posicionamento do negócio (evite misturar estilos conflitantes).
2. **Sistema Tipográfico**:
   - Escolha um par com contraste claro de função: Display/Títulos + Corpo/UI (+ Mono opcional apenas para números, tags técnicas e metadados).
   - Aplique `clamp()` fluido nos títulos principais, `letter-spacing` levemente negativo em tamanhos grandes (`-0.02em` a `-0.035em`), `text-wrap: balance` em títulos e largura de leitura de `55ch` a `68ch` nos parágrafos.
3. **Paleta Calibrada (60-30-10)**:
   - `60%` Superfície principal (`--bg-canvas`, evite `#FFFFFF` ou `#000000` puros sem matiz tonal, exceto em Swiss/Brutalismo estrito).
   - `30%` Superfícies secundárias, tipografia e divisores sutis (`1px` de baixo contraste).
   - `10%` Cor de acento reservada para CTAs primários e destaques focais.
4. **Ritmo Espacial**:
   - Alterne densidade entre dobras (ex.: Hero amplo e respirado -> Prova social enxuta -> Grid assimétrico editorial -> Seção de destaque com inversão tonal -> CTA limpo).
5. **Documentação**:
   - Grave todas as escolhas em `docs/design/design-system.md` antes de codificar os componentes.
