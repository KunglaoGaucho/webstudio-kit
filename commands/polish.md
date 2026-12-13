---
description: Valida o site visualmente no Playwright (desktop e mobile), audita UX/acessibilidade e testa o build estático
---

Execute o ciclo completo de acabamento:

1. Garanta que o servidor de desenvolvimento esteja rodando localmente.
2. Use o Playwright MCP para abrir a página em `1440x900` (desktop) e `390x844` (mobile), inspecionando todas as dobras e tirando screenshots se necessário.
3. Aplique o checklist completo da skill `web-guidelines-audit` (overflow horizontal, contraste, tipografia, estados de foco/hover e formulários).
4. Corrija imediatamente no código qualquer desalinhamento, falta de respiro ou quebra responsiva detectada.
5. Rode o comando de build do projeto para confirmar que a exportação 100% estática (pronta para S3/CloudFront) conclui sem avisos ou erros.
