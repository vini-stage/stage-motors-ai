# Stage Motors AI — Repositório de Governança

> Fonte da verdade para todos os agentes de IA da Stage Motors.
> Versão 1.0 // Abril 2026

---

## O que é este repositório

Este repo centraliza a governança, padrões e arquivos base usados pelos agentes de IA da Stage Motors. É consultado por:

- **A equipe** — para entender como os agentes funcionam e criar novos
- **Os próprios agentes** — que referenciam arquivos via URL raw do GitHub

**URL raw base:**
```
https://raw.githubusercontent.com/vini-stage/stage-motors-ai/main/
```

---

## Estrutura

```
stage-motors-ai/
├── docs/
│   ├── PADRAO_AGENTES.md       ← leia primeiro antes de criar qualquer agente
│   ├── IDENTIDADE_VISUAL.md    ← cores, tipografia, tom de voz
│   └── GOVERNANCA.md           ← quem pode fazer o quê, custos, dados
├── supabase/
│   └── schema.sql              ← DDL completo para rodar no Supabase
├── agents/
│   ├── _template/              ← copie aqui ao criar um novo agente
│   ├── vendas/                 ← agentes de qualificação e vendas
│   ├── oficina/                ← agentes de kanban e preparação
│   └── financeiro/             ← agentes de F&I
├── shared/
│   ├── prompts/
│   │   └── contexto_stage_motors.md   ← bloco fixo de contexto (referenciado por todos)
│   ├── assets/                        ← logos (adicionar manualmente)
│   └── templates/
│       └── documento_base.html        ← template HTML para PDFs
└── .gitignore
```

---

## Como criar um novo agente

1. Leia `docs/PADRAO_AGENTES.md` inteiro
2. Copie o template: `cp -r agents/_template agents/<domínio>/<nome-do-agente>`
3. Preencha os placeholders em `system_prompt.md` e `tool_blueprint.json`
4. Siga o checklist em `docs/PADRAO_AGENTES.md#7-checklist-para-criar-novo-agente`
5. Registre o agente na tabela abaixo

---

## Agentes Ativos

| Nome | Domínio | Função | Status |
|---|---|---|---|
| `stage_agent_oficina_kanban` | oficina | Kanban de preparação via WhatsApp | produção |

---

## Equipe

| Pessoa | Papel |
|---|---|
| Vinícius Santos | Dono, responsável pelo repo |
| Tatiana Sousa | Sócia |
| Arthur Arcoverde | Vendas |
| Edson Brito | Preparação / Oficina |
| Nayara Soares | F&I |

---

## Links rápidos

- [Padrão de Agentes](docs/PADRAO_AGENTES.md)
- [Identidade Visual](docs/IDENTIDADE_VISUAL.md)
- [Governança](docs/GOVERNANCA.md)
- [Schema Supabase](supabase/schema.sql)
- [Template de Agente](agents/_template/)
- [Contexto Stage Motors](shared/prompts/contexto_stage_motors.md)
