---
name: mistake-ledger
description: Use SEMPRE antes de escrever ou alterar código para consultar erros já corrigidos pelo usuário, e use IMEDIATAMENTE quando o usuário apontar um erro ou correção sua para registrar em ledger.md e evitar reincidência.
---

# Registro de Erros Corrigidos (Anti-Reincidência)

Este arquivo protege o projeto contra falhas que já aconteceram e foram corrigidas pelo usuário.

1. **Antes de codificar ou refatorar**:
   - Leia `ledger.md` dentro desta mesma pasta (`mistake-ledger/ledger.md`).
   - Trate cada entrada como uma proibição ou regra ativa na tarefa atual.
2. **Quando o usuário corrigir um erro seu**:
   - Não dê desculpas longas; identifique o que falhou e anexe uma nova entrada em `ledger.md` seguindo o padrão:
     - **Data**: YYYY-MM-DD
     - **Contexto / Escopo**: (ex.: layout, CSS, formulário, Astro, build)
     - **O que deu errado**: descrição objetiva da falha
     - **Regra para nunca mais repetir**: instrução clara e verificável
3. **Sem commitar**:
   - Registrar no `ledger.md` NÃO autoriza `git add`, `git commit` ou `git push`. Deixe o Git para o usuário.
