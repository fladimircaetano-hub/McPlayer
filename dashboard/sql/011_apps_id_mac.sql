-- ============================================================================
-- 011_apps_id_mac.sql - ID e MAC informativos dos apps
--
-- O cadastro de app deixou de pedir a regex do código: agora o painel mostra
-- "ID do app" e "MAC do app" apenas como informação. Esses valores NÃO são
-- usados para validar o check-in nem o código do aparelho.
--
-- Rode este script uma vez no SQL Editor do Supabase (role postgres/service_role).
-- Enquanto ele não for rodado, o painel continua salvando o app sem esses dois
-- campos (fallback), mas ID/MAC não ficam gravados.
-- ============================================================================

alter table public.apps
  add column if not exists app_id text not null default '';

alter table public.apps
  add column if not exists app_mac text not null default '';

comment on column public.apps.app_id is
  'ID informativo do app (ex.: nome do pacote). Não valida check-in.';
comment on column public.apps.app_mac is
  'MAC informativo do app. Não valida check-in.';

-- Atualiza o cadastro dos apps já conhecidos (opcional).
update public.apps
   set app_id = 'com.mcplayer.app'
 where lower(name) = 'mcplayer'
   and coalesce(app_id, '') = '';

update public.apps
   set app_id = 'com.nexplay.app'
 where lower(name) = 'nexplay'
   and coalesce(app_id, '') = '';
