Invoke-Expression (&starship init powershell)

function reproducir {
    $playlistPath = "$HOME\Music\playlist.txt"
    $mpvPath = "C:\Archivos de programa\MPV Player\mpv.exe"
    
    if (Test-Path $playlistPath) {
        Write-Host "Iniciando reproducción automática desde playlist.txt..." -ForegroundColor Green
        & $mpvPath --playlist=$playlistPath
    } else {
        Write-Host "No se encontró el archivo playlist.txt en la carpeta Música." -ForegroundColor Red
    }
}


function radio {
    $scriptPath = "$HOME\Music\radios.ps1"
    if (Test-Path $scriptPath) {
        $env:Path += ";C:\Archivos de programa\MPV Player"
        powershell -ExecutionPolicy Bypass -File $scriptPath
    } else {
        Write-Host "No se encontró el archivo radios.ps1 en la carpeta Música." -ForegroundColor Red
    }
}

# Configuración de Autocompletado e Historial con PSReadLine
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -HistoryNoDuplicates
Set-PSReadLineOption -EditMode Emacs
Set-PSReadLineKeyHandler -Key RightArrow -Function AcceptSuggestion

# Tecla derecha (RightArrow) para aceptar la sugerencia del autocompletado
Set-PSReadLineKeyHandler -Key RightArrow -Function AcceptSuggestion