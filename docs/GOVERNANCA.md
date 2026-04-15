# Governança de Agentes de IA — Stage Motors

> Versão 1.0 // Abril 2026

---

## 1. Quem Pode Criar e Editar Agentes

| Ação | Responsável |
|---|---|
| Criar novo agente | Vinícius Santos |
| Editar system prompt existente | Vinícius Santos |
| Editar `contexto_stage_motors.md` | Vinícius Santos |
| Editar docs de governança | Vinícius Santos |
| Testar agente em homologação | Qualquer membro da equipe |
| Reportar comportamento incorreto | Qualquer membro da equipe |

---

## 2. Processo de Criação de Novo Agente

1. Seguir o checklist em `docs/PADRAO_AGENTES.md#7-checklist-para-criar-novo-agente`
2. Criar branch `feat/agent-<nome>` no repositório
3. Copiar template de `agents/_template/` para `agents/<domínio>/<nome>/`
4. Preencher system prompt, blueprint e README do agente
5. Testar com pelo menos 5 inputs representativos antes de abrir PR
6. Registrar o agente no `README.md` raiz na tabela de agentes ativos
7. Merge na `main` — agente entra em produção

---

## 3. Política de Custos

### Orçamento mensal de tokens (OpenAI GPT-4o-mini)

| Categoria | Limite mensal estimado |
|---|---|
| Agentes de vendas (qualificação) | U$30 |
| Agentes de oficina | U$10 |
| Agentes financeiros | U$10 |
| **Total** | **U$50** |

### Monitoramento

- Verificar a view `agent_costs_daily` no Supabase Studio semanalmente
- Se um agente ultrapassar 40% do orçamento mensal sozinho → revisar prompts
- Alertas de custo são responsabilidade de Vinícius

### Otimização

- Preferir GPT-4o-mini para qualificação e triagem
- Reservar modelos maiores apenas se GPT-4o-mini não entregar qualidade suficiente
- Sempre registrar `tokens_in`, `tokens_out` e `cost_usd` em `agent_executions`

---

## 4. Política de Dados Sensíveis

### Dados que NUNCA transitam por agentes

- CPF, RG, CNH do cliente
- Dados bancários
- Renda declarada ou comprovada
- Senha ou token de acesso a sistemas

### Dados que transitam mas não são armazenados em `input`/`output`

- Número de WhatsApp do cliente (armazenar só em `user_id`, nunca no payload)
- Nome completo (usar apenas nome ou apelido)

### Dados que podem ser registrados normalmente

- Interesse em veículo específico (modelo, cor, faixa de preço)
- Estágio no funil (lead frio, quente, proposta enviada)
- Histórico de interação (sem dados pessoais identificáveis)

### Incidente de dados

Se um agente registrar dado sensível indevidamente no Supabase:
1. Vinícius é notificado imediatamente
2. O registro é deletado manualmente via Supabase Studio
3. O agente é suspenso até revisão do sistema prompt

---

## 5. Política de Dados de Terceiros (capital operacional)

O capital operacional inclui R$800k de investidores terceiros. Nenhum dado financeiro detalhado (margem por unidade, custo de aquisição, resultado mensal) é processado por agentes de IA sem aprovação explícita de Vinícius e Tatiana.
