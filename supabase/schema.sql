-- =============================================================
-- Stage Motors AI — Supabase Schema
-- Versão 1.0 // Abril 2026
-- Projeto: stage-motors-ai
-- Região: São Paulo (sa-east-1)
-- =============================================================

-- -------------------------------------------------------------
-- TABELA: agent_executions
-- Registra cada execução de agente de IA para logging e custo
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.agent_executions (
  id              UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
  agent_name      TEXT        NOT NULL,           -- ex: stage_agent_vendas_qualificador
  input           JSONB,                          -- payload recebido pelo agente
  output          JSONB,                          -- resposta estruturada do agente
  tokens_in       INTEGER,                        -- tokens do prompt enviado
  tokens_out      INTEGER,                        -- tokens da resposta gerada
  cost_usd        NUMERIC(10, 6),                 -- custo calculado (USD)
  latency_ms      INTEGER,                        -- tempo total da execução (ms)
  status          TEXT        NOT NULL            -- 'success' | 'error' | 'handoff'
                  CHECK (status IN ('success', 'error', 'handoff')),
  error_message   TEXT,                           -- null se status = 'success'
  user_id         TEXT,                           -- id do contato (Kommo ou Telegram)
  session_id      TEXT,                           -- agrupador de conversa
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

COMMENT ON TABLE public.agent_executions IS
  'Log centralizado de execuções de agentes de IA da Stage Motors.';

-- -------------------------------------------------------------
-- ÍNDICES
-- -------------------------------------------------------------

-- Dashboard por agente (filtro mais comum)
CREATE INDEX IF NOT EXISTS idx_agent_executions_agent_created
  ON public.agent_executions (agent_name, created_at DESC);

-- Reconstrução de conversa por sessão
CREATE INDEX IF NOT EXISTS idx_agent_executions_session
  ON public.agent_executions (session_id)
  WHERE session_id IS NOT NULL;

-- Monitoramento de erros em tempo real
CREATE INDEX IF NOT EXISTS idx_agent_executions_status_created
  ON public.agent_executions (status, created_at DESC)
  WHERE status IN ('error', 'handoff');

-- -------------------------------------------------------------
-- ROW LEVEL SECURITY (RLS)
-- -------------------------------------------------------------

ALTER TABLE public.agent_executions ENABLE ROW LEVEL SECURITY;

-- Leitura: usuários autenticados (equipe via Supabase Studio)
CREATE POLICY "Leitura autenticada"
  ON public.agent_executions
  FOR SELECT
  TO authenticated
  USING (true);

-- Escrita: apenas service_role (chave do orquestrador)
-- Nota: service_role bypassa RLS por padrão no Supabase.
-- Esta policy é explícita para clareza de intenção.
CREATE POLICY "Escrita service_role"
  ON public.agent_executions
  FOR INSERT
  TO service_role
  WITH CHECK (true);

-- -------------------------------------------------------------
-- VIEW: agent_costs_daily
-- Dashboard de custos e volume por agente por dia
-- -------------------------------------------------------------
CREATE OR REPLACE VIEW public.agent_costs_daily AS
SELECT
  date(created_at AT TIME ZONE 'America/Fortaleza') AS dia,
  agent_name,
  count(*)                                          AS execucoes,
  count(*) FILTER (WHERE status = 'success')        AS sucesso,
  count(*) FILTER (WHERE status = 'error')          AS erros,
  count(*) FILTER (WHERE status = 'handoff')        AS handoffs,
  sum(tokens_in)                                    AS tokens_in_total,
  sum(tokens_out)                                   AS tokens_out_total,
  round(sum(cost_usd)::numeric, 4)                  AS custo_usd
FROM public.agent_executions
GROUP BY 1, 2
ORDER BY 1 DESC, 9 DESC;

COMMENT ON VIEW public.agent_costs_daily IS
  'Agregação diária de custo e volume por agente. Usar no dashboard de monitoramento.';
