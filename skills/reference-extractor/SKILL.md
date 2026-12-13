---
name: reference-extractor
description: Use APENAS quando o usuário fornecer espontaneamente uma URL de inspiração ou imagem em docs/design/references/. Extrai vocabulário visual sem clonar conteúdo.
---

# Extração de DNA Visual (Sem Clonagem)

1. **Se o usuário enviou uma URL**:
   - Use o Playwright MCP para abrir a página em `1440x900`.
   - Capture screenshot do Hero e de 1-2 seções intermediárias.
   - Inspecione estilos computados dos elementos-chave (`font-family`, escala entre `h1`/`h2`/`p`, `letter-spacing`, `background-color`, `border-radius` e `padding` vertical das seções).
2. **Se o usuário colocou prints em `docs/design/references/`**:
   - Analise proporção de espaço negativo, relação de contraste, densidade do grid e estilo de botões/cards.
3. **Síntese Autoral**:
   - Traduza os *princípios estruturais* para a marca do usuário em `docs/design/design-system.md`.
   - **Estritamente proibido**: copiar copy, nomes, ativos gráficos originais, SVGs proprietários ou clonar a página 1:1.
