@echo off
cd C:\Users\Admini\McPlayer\dashboard
echo.
echo ==========================================
echo  INICIANDO PAINEL DASHBOARD McPlayer
echo ==========================================
echo.
echo O servidor sera iniciado na porta 8765
echo Acesse de outros dispositivos na mesma rede Wi-Fi
echo.
echo ----------------------------------------
echo URLs de acesso:
echo.
echo  LOCAL:      http://127.0.0.1:8765
echo NA REDE:    http://192.168.0.102:8765
echo (use o IP da sua rede se diferente)
echo.
echo ==========================================
echo PRESSIONE CTRL+SHIFT+R APOS ABRIR PARA ATUALIZAR CACHE
echo ==========================================
echo.
start python -m http.server 8765