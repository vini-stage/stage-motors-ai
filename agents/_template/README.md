# Template de Agente Stage Motors

Use este template toda vez que criar um novo agente. Siga os passos abaixo.

---

## Como usar

### 1. Copiar o template

```bash
cp -r agents/_template agents/<domínio>/<stage_agent_dominio_funcao>
```

Exemplo:
```bash
cp -r agents/_template agents/vendas/stage_agent_vendas_qualificador
```

### 2. Preencher os placeholders

Em `system_prompt.md`, substitua:
- `{{NOME_DO_AGENTE}}` → nome amigável (ex: "Qualificador de Leads")
- `{{stage_agent_dominio_funcao}}` → nome técnico (ex: `stage_agent_vendas_qualificador`)
- `{{DESCRIÇÃO_DETALHADA_DO_QUE_O_AGENTE_FAZ}}` → o que ele faz
- `{{LIMITAÇÃO_1}}`, `{{LIMITAÇÃO_2}}` → o que ele NÃO faz
- `{{CAMPOS_ESPECÍFICOS_DESTE_AGENTE}}` → campos do `data` no JSON de retorno

Em `tool_blueprint.json`, substitua todos os `{{PLACEHOLDER}}` com os valores reais do agente.

### 3. Documentar no README do agente

Renomeie este arquivo e preencha as seções:
- O que faz
- O que não faz
- Gatilho (o que aciona o agente)
- Input esperado
- Output esperado
- Dependências (outros agentes ou sistemas)

### 4. Seguir o checklist completo

Ver `docs/PADRAO_AGENTES.md#7-checklist-para-criar-novo-agente`

---

## Estrutura após criação

```
agents/<domínio>/<nome-do-agente>/
├── system_prompt.md    ← system prompt final (sem placeholders)
├── tool_blueprint.json ← configuração da ferramenta de automação
└── README.md           ← documentação do agente
```
