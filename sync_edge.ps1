$ARQUIVO_BUFFER = "dados_offline.json"

# Cria o ficheiro de buffer
echo '{"temperatura": 25, "status": "ok"}' > $ARQUIVO_BUFFER
Write-Host "-> Dados locais guardados no buffer da Borda (Offline)" -ForegroundColor Yellow
Write-Host "-> A verificar conectividade com o servidor central..." -ForegroundColor Cyan

# Testa a ligação à internet
if (Test-Connection -ComputerName 8.8.8.8 -Count 1 -Quiet) {
    Write-Host "-> [SUCESSO] Rede online! A sincronizar dados pendentes com a Cloud..." -ForegroundColor Green
    Get-Content $ARQUIVO_BUFFER
    Remove-Item $ARQUIVO_BUFFER
    Write-Host "-> Sincronizacao concluida. Buffer local limpo." -ForegroundColor Green
} else {
    Write-Host "-> [FALHA] Rede instavel. A manter dados no buffer local para envio posterior." -ForegroundColor Red
}