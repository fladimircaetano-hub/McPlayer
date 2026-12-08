# Status do Dashboard McPlayer/NexPlay

## Link do Painel
**Produção:** `https://dashboard-mc-player.vercel.app/`
*(Pode retornar 404 se o deploy ainda não terminou ou houve erro na integração GitHub-Vercel)*

## Execução Local (Funciona Imediatamente)
```
cd C:\Users\Admini\McPlayer\dashboard
python -m http.server 8765
```
Acesse: `http://127.0.0.1:8765/`

## GitHub Repository
`https://github.com/fladimircaetano-hub/McPlayer`

## Último Commit no Dashboard
`c47ca5b - remove package.json (reverting to original state)`

## Histórico de Tentativas de Deploy
1. `012ee0c` - atualizar versionamento v20261126b ✅ (push OK)
2. `665a7d5` - atualizar versionamento v20261126c ✅ (push OK)
3. `97b415d` - atualizar versionamento v20261126d ✅ (push OK)
4. `fd8cc24` - add package.json for Vercel deployment ✅ (push OK)
5. `c8ea17e` - add vercel.json config ✅ (push OK)
6. `52bf4d7` - remove vercel.json (reverting) ✅ (push OK)
7. `fd8cc24` - add package.json for Vercel deployment ✅ (push OK)
8. `c47ca5b` - remove package.json (reverting) ✅ (push OK)

## Problema Identificado
A integração GitHub-Vercel não está conseguindo deployar o projeto automaticamente. Os arquivos estão corretos, mas o Vercel retorna "DEPLOYMENT_NOT_FOUND".

## Soluções Possíveis
1. **Acessar painel Vercir:** https://vercel.com → reconectar repositório GitHub
2. **Disparar deploy manual:** Usar Vercel CLI ou interface web
3. **Usar versão local:** `python -m http.server 8765` (funciona imediatamente)
4. **Aguardar:** Vercel pode resolver sozinho em alguns minutos

## Funcionalidades do Dashboard
- Login administrativo com e-mail/senha
- Visão geral de estatísticas e aparelhos
- Gestão de listas M3U e Xtream Codes
- Cadastro de aparelhos por MAC + código
- Conversor M3U para Xtream Codes
- Gestão de clientes com WhatsApp e vencimento
- Configuração de apps (McPlayer, NexPlay, CaetanoPlayer)
- Servidores Xtream para teste de login
- Backup/export de dados
- Auditoria de ações