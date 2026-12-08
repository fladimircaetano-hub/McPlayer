-- ============================================================================
-- 010 — LIMPAR TODOS OS APARELHOS (devices) DO PAINEL
-- ============================================================================
-- ATENÇÃO: esta ação é IRREVERSÍVEL. Antes de rodar:
--   1) Painel -> Configuração -> "Baixar backup" (salva um JSON com tudo).
--   2) Confirme que deseja apagar TODOS os aparelhos cadastrados.
--
-- O que este script faz:
--   * Apaga TODAS as linhas de public.devices (aparelhos / "apps cadastrados").
--   * Os CLIENTES são preservados: o vínculo com o aparelho fica nulo
--     (a FK clients.device_id é ON DELETE SET NULL).
--   * As LISTAS (playlists) NÃO são apagadas.
--   * O histórico de auditoria (audit_logs) NÃO é apagado.
--
-- Como rodar:
--   Supabase -> SQL Editor -> cole este arquivo -> Run.
-- ============================================================================

begin;

delete from public.devices;

commit;

-- Conferência: deve retornar 0.
select count(*) as aparelhos_restantes from public.devices;


-- ============================================================================
-- OPCIONAL (descomente se quiser limpar também clientes/listas/histórico).
-- ============================================================================
-- begin;
--   delete from public.clients;    -- apaga todos os clientes
--   delete from public.playlists;  -- apaga todas as listas
--   delete from public.audit_logs; -- apaga o histórico de auditoria
-- commit;
