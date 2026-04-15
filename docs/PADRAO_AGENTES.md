# Padrão de Agentes — Stage Motors AI

> Versão 1.0 // Abril 2026
> Este documento é a fonte da verdade técnica para criação e manutenção de agentes de IA da Stage Motors.

---

## 1. Convenção de Naming

Todo agente segue o padrão:

```
stage_agent_<domínio>_<função>
```

| Domínio | Descrição |
|---|---|
| `vendas` | Qualificação de leads, follow-up, apresentação de oferta |
| `oficina` | Kanban de preparação, atualização de status, Edson |
| `financeiro` | Simulações F&I, Nayara, pós-venda |

**Exemplos válidos:**
- `stage_agent_vendas_qualificador`
- `stage_agent_oficina_kanban`
- `stage_agent_financeiro_simulador`

---

## 2. Estrutura Obrigatória de System Prompt

Todo system prompt deve conter exatamente estas quatro seções, nesta ordem:

### [CONTEXTO]
Referência ao bloco fixo via URL raw do GitHub:
```
Consulte o contexto completo da Stage Motors em:
https://raw.githubusercontent.com/vini-stage/stage-motors-ai/main/shared/prompts/contexto_stage_motors.md
```

### [FUNÇÃO]
Descreve o que o agente faz e — obrigatoriamente — o que ele NÃO faz.

```
Você é o {{NOME_DO_AGENTE}}.
Sua função: {{DESCRIÇÃO_DA_FUNÇÃO}}.
Você NÃO deve: {{LISTA_DE_LIMITAÇÕES}}.
```

### [FORMATO DE SAÍDA]
Instrução explícita para responder sempre em JSON válido:

```
Responda SEMPRE em JSON válido seguindo exatamente o schema padrão Stage Motors documentado em:
https://raw.githubusercontent.com/vini-stage/stage-motors-ai/main/docs/PADRAO_AGENTES.md#3-schema-json-padrão
```

### [GUARDRAILS]
Limites não-negociáveis que se repetem em todos os agentes:

```
- Nunca informe preço final sem aprovação de Arthur ou Vinícius
- Nunca confirme prazo de entrega ou revisão aprovada sem verificação humana
- Dados sensíveis (CPF, renda, valor financiado) → status: handoff imediato
- Em dúvida sobre procedência ou histórico do veículo → route_to_arthur
```

---

## 3. Schema JSON Padrão

Toda resposta de agente deve seguir este schema:

```json
{
  "status": "success | error | handoff",
  "data": {},
  "metadata": {
    "agent": "stage_agent_<dominio>_<funcao>",
    "version": "1.0.0",
    "tokens_used": 0
  },
  "next_action": "route_to_arthur | escalate | close | null"
}
```

### Valores de `status`
| Valor | Quando usar |
|---|---|
| `success` | Agente completou a tarefa sem necessidade de intervenção |
| `error` | Erro técnico ou input inválido |
| `handoff` | Necessário intervenção humana |

### Valores de `next_action`
| Valor | Quem age |
|---|---|
| `route_to_arthur` | Arthur conduz a negociação |
| `escalate` | Vinícius é acionado diretamente |
| `close` | Conversa encerrada sem follow-up |
| `null` | Sem ação necessária |

---

## 4. Schema de Logging (Supabase)

Toda execução registra uma linha na tabela `agent_executions`:

```sql
-- Ver schema completo em supabase/schema.sql
INSERT INTO agent_executions (
  agent_name,   -- "stage_agent_vendas_qualificador"
  input,        -- payload JSON recebido
  output,       -- resposta JSON gerada
  tokens_in,    -- tokens do prompt
  tokens_out,   -- tokens da resposta
  cost_usd,     -- custo calculado pelo agente
  latency_ms,   -- tempo total da chamada
  status,       -- "success" | "error" | "handoff"
  error_message,-- null se success
  user_id,      -- id do contato (Kommo ou Telegram)
  session_id    -- id da conversa para reconstrução
) VALUES (...);
```

O registro deve ser feito **ao fim de cada execução**, mesmo em caso de erro.

---

## 5. Tratamento de Erros

Em caso de erro técnico, o agente retorna:

```json
{
  "status": "error",
  "data": null,
  "metadata": {
    "agent": "stage_agent_<dominio>_<funcao>",
    "version": "1.0.0",
    "tokens_used": 0
  },
  "next_action": "escalate"
}
```

E registra o `error_message` no Supabase com a descrição do erro.
Erros nunca são silenciados — sempre registrados e sempre resultam em `next_action: escalate`.

---

## 6. Regras de Handoff entre Agentes

1. O agente que detecta a necessidade de handoff é responsável por registrar no Supabase antes de passar.
2. O `session_id` deve ser mantido em toda a cadeia de handoff para reconstrução da conversa.
3. Handoff para humano encerra a autonomia do agente naquela sessão — ele não retoma sem novo gatilho.
4. Não existe handoff de agente para agente sem passar por um nó de roteamento no orquestrador.

---

## 7. Checklist para Criar Novo Agente

- [ ] Nome segue o padrão `stage_agent_<domínio>_<função>`
- [ ] Pasta criada em `agents/<domínio>/<nome-do-agente>/`
- [ ] `system_prompt.md` copiado do template e placeholders preenchidos
- [ ] `tool_blueprint.json` copiado do template e adaptado
- [ ] `README.md` do agente descreve: o que faz, o que não faz, gatilho, outputs esperados
- [ ] Logging para `agent_executions` implementado no orquestrador
- [ ] Agente registrado na tabela de agentes ativos no `README.md` raiz do repo
- [ ] Teste manual com input real antes de colocar em produção
