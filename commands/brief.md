---
description: Inicia a direção visual do site (do zero ou com link/print opcional) e gera docs/design/design-system.md
---

Analise o pedido: "$ARGUMENTS"

1. Verifique se o usuário incluiu alguma URL no texto acima ou se existem imagens em `docs/design/references/`:
   - **Se SIM**: use a skill `reference-extractor` para extrair os princípios visuais e adaptar ao negócio.
   - **Se NÃO**: NÃO peça referências; use imediatamente a skill `aesthetic-direction` e proponha a melhor direção estética autoral.
2. Crie ou atualize `docs/design/design-system.md` contendo:
   - Conceito estético e tom da marca;
   - Par tipográfico (com links de importação otimizados e escala `clamp()`);
   - Tokens semânticos completos de cor, borda, raio e espaçamento;
   - Arquitetura das seções da página com variação de ritmo visual;
   - Contratos de API externa previstos (se houver formulário/integração Lambda).
3. Apresente um resumo objetivo e aguarde aprovação antes de codificar a página inteira.
