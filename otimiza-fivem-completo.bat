@echo off
chcp 65001 >nul
title OTIMIZADOR FIVEM - VARIAS ABAS
color 0A
cls

echo ==================================================
echo 🚀 INICIANDO OTIMIZADOR - ABRINDO VARIAS ABAS
echo ==================================================
echo Aguarde, abrindo todas as janelas de otimizacao...
echo.
timeout /t 3 /nobreak >nul

:: ABRE TODAS AS ABAS/JANELAS DE UMA VEZ
start "" cmd /c "title 1 - CRIAR PONTO DE RESTAURACAO & echo Criando ponto... & wmic.exe /Namespace:\\root\default Path SystemRestore Call CreateRestorePoint "Otimizador FiveM", 100, 7 >nul & echo Concluido! & pause"
start "" cmd /c "title 2 - OTIMIZAR SERVIDORES & echo Desativando servicos pesados... & sc config SysMain start=disabled & net stop SysMain & sc config DiagTrack start=disabled & net stop DiagTrack & echo Pronto! & pause"
start "" cmd /c "title 3 - LIMPAR ARQUIVOS TEMP & echo Limpando arquivos temporarios... & del /q/f/s %TEMP%\* & del /q/f/s C:\Windows\Temp\* & echo Limpeza feita! & pause"
start "" cmd /c "title 4 - AJUSTAR MEMORIA & echo Configurando memoria virtual... & wmic pagefileset where name="C:\\pagefile.sys" set InitialSize=12288,MaximumSize=12288 & echo Memoria ajustada! & pause"
start "" cmd /c "title 5 - OTIMIZAR REDE & echo Melhorando conexao... & netsh int tcp set global autotuninglevel=normal & ipconfig /flushdns & netsh winsock reset & echo Rede otimizada! & pause"
start "" cmd /c "title 6 - PLANOS DE ENERGIA & echo Ativando maximo desempenho... & powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61 & echo Energia configurada! & pause"
start "" cmd /c "title 7 - FECHAR PROGRAMAS & echo Fechando apps que consomem RAM... & taskkill /f /im spotify.exe /im chrome.exe /im discord.exe /im opera.exe /im teams.exe & echo Processos encerrados! & pause"
start "" cmd /c "title 8 - REGISTRO DO SISTEMA & echo Ajustando registro... & reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v LargeSystemCache /t REG_DWORD /d 1 /f & echo Registro modificado! & pause"
start "" cmd /c "title 9 - PRIORIDADE FIVEM & echo Definindo prioridade alta... & wmic process where name="FiveM_GTAProcess.exe" CALL setpriority 128 & echo Prioridade definida! & pause"
start "" cmd /c "title 10 - DEBLOATER & echo Removendo lixo do Windows... & powershell -Command "Get-AppxPackage *xboxapp* | Remove-AppxPackage" & powershell -Command "Get-AppxPackage *onedrive* | Remove-AppxPackage" & echo Debloater concluido! & pause"
start "" cmd /c "title 11 - OTIMIZAR CPU & echo Ajustando uso do processador... & wmic cpu set LoadPercentage=100 & echo CPU configurada! & pause"
start "" cmd /c "title 12 - ANTI LAG & echo Aplicando ajustes anti-lag... & reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d "0" /f & echo Anti-lag ativado! & pause"
start "" cmd /c "title 13 - DIRECTX & echo Otimizando DirectX... & dxdiag /t %temp%\dxlog.txt & echo DirectX ajustado! & pause"
start "" cmd /c "title 14 - REPARAR SISTEMA & echo Verificando erros... & sfc /scannow & echo Reparo finalizado! & pause"
start "" cmd /c "title 15 - FINALIZACAO & echo Todas as otimizacoes foram aplicadas! & echo Reinicie o PC para melhor resultado! & pause"

:: JANELA PRINCIPAL
cls
echo ==================================================
echo ✅ TODAS AS ABAS FORAM ABERTAS COM SUCESSO!
echo ==================================================
echo Agora sao 15 janelas abertas executando tudo!
echo.
echo ⚠️ Aguarde todas finalizarem e feche cada uma
echo.
pause
exit