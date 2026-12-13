# Diretrizes Globais — Web Studio Kit (Design Editorial & AWS Low-Cost)

## 1. Padrão Visual Inegociável (Anti-AI Slop)
- **Proibido clichês visuais de IA**: nunca use gradientes neon roxo/azul em fundo escuro, grade repetitiva de 3 cards idênticos com `shadow-lg` sem hierarquia, ícones genéricos dentro de círculos coloridos em todas as seções ou tipografia padrão (`Inter`, `Roboto`, `Arial`) como fonte principal de títulos sem intenção editorial clara.
- **Memória de Design**: toda decisão estética do projeto atual reside em `docs/design/design-system.md`. Sempre leia esse arquivo antes de criar ou editar componentes e páginas.
- **Tokens antes de componentes**: nunca estilize páginas com valores mágicos soltos antes de configurar variáveis CSS semânticas (`--bg-canvas`, `--bg-surface`, `--text-primary`, `--text-muted`, `--border-subtle`, `--accent`).
- **Conteúdo autêntico**: proibido usar "Lorem ipsum". Escreva textos realistas, diretos e adequados ao mercado do cliente.

## 2. Regra de Partida Visual (Com ou Sem Referência)
- **NUNCA exija Figma, wireframes ou links de referência**.
- **Sem referência enviada**: assuma direção de arte autônoma ativando a skill `aesthetic-direction` e gere `docs/design/design-system.md`.
- **Com URL ou print em `docs/design/references/`**: ative a skill `reference-extractor` para decodificar proporções, tipografia e ritmo espacial (sem clonar copy, marca ou estrutura 1:1) e registre em `docs/design/design-system.md`.

## 3. Arquitetura Static-First & Serverless-Ready (Foco AWS Baixo Custo)
Os projetos serão hospedados com custo mínimo em **AWS S3 + CloudFront** (ou **Amplify Static**), consumindo eventuais APIs externas em **AWS Lambda + API Gateway + DynamoDB**.

### Obrigatório no Frontend:
1. **100% Exportável Estático (SSG/SPA)**:
   - O build final deve gerar apenas arquivos estáticos puros (`HTML`, `CSS`, `JS`, assets).
   - Se usar **Astro** (recomendado): mantenha `output: 'static'` e hidrate ilhas JS apenas onde indispensável (`client:visible`).
   - Se usar **Next.js**: mantenha estrita compatibilidade com `output: 'export'`, `images: { unoptimized: true }` e `trailingSlash: true`.
   - **Proibido** depender de servidor Node ativo (sem SSR em tempo de request, sem Server Actions acopladas, sem middlewares dependentes de runtime de servidor).
2. **Compatibilidade S3 / CloudFront**:
   - Garanta rotas limpas com `trailingSlash` consistente para evitar erros 403/404 em subdiretórios no S3.
   - Priorize assets leves, fontes `.woff2` com `font-display: swap`, SVGs enxutos e imagens `WebP/AVIF` com `width`/`height` ou `aspect-ratio` explícitos para zero CLS e menor tráfego de CDN.
3. **Integrações Desacopladas (Lambda + DynamoDB Friendly)**:
   - Centralize chamadas HTTP em `src/lib/api.ts` consumindo endpoints externos via variável pública (`PUBLIC_API_URL` ou `VITE_API_URL`).
   - Envie e espere payloads JSON planos, enxutos e previsíveis (adequados para modelagem chave-valor/single-table no DynamoDB).
   - Inclua estados claros de `loading`, `success`, `error`, timeout, prevenção de duplo clique (idempotência básica no front) e compatibilidade com CORS.
   - Evite chamadas de API no carregamento inicial (`onMount`) quando o dado puder ser estático no build — cada request poupada reduz custo de Lambda e DynamoDB.

### Fronteira Estrita (O que NÃO fazer):
- **NÃO gere** Terraform, CDK, CloudFormation, SAM, Dockerfile ou pipelines CI/CD, a menos que solicitado explicitamente no prompt.
- **NÃO instale** `aws-sdk` no frontend; toda comunicação externa ocorre via HTTPS `fetch` com a API.
