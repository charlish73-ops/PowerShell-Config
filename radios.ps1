## Script de Radio Dominicana para Windows 11 usando MPV

$Emisoras = [ordered]@{
    "1"  = @{ Nombre = "Fuego 90 La Salsera"; Url = "https://radiordomi.com/8390/stream/1/" }
    "2"  = @{ Nombre = "LATIDO";             Url = "https://rstream.hostdime.com/proxy/latidos?mp=/8880" }
    "3"  = @{ Nombre = "LA KALLE";           Url = "https://radio.telemicro.com.do/lakallesantiago/live.mp3" }
    "4"  = @{ Nombre = "K Q 94.5";           Url = "https://radio.yaservers.com:9990/stream/1/" }
    "5"  = @{ Nombre = "MIX 104.5";          Url = "https://radiordomi.com/8608/stream" }
    "6"  = @{ Nombre = "CIMA 100.5";         Url = "https://sonicpanel.streaming10.net/8146/stream/1/" }
    "7"  = @{ Nombre = "SUPER K";            Url = "https://sonic.radiostreaminglatino.com/8298/stream/1/" }
    "8"  = @{ Nombre = "TOP LATINA 101.7";   Url = "https://stream.zeno.fm/rprhbqiwozovv" }
    "9"  = @{ Nombre = "CALIENTE 104.1";     Url = "https://stream.zeno.fm/2wr9tlnoomqtv" }
    "10" = @{ Nombre = "TROPICAL SALSA";     Url = "https://stream.zeno.fm/2wr9tlnoomqtv" }
    "11" = @{ Nombre = "ZOL 106.5 FM";       Url = "https://stream.zeno.fm/w6x7q7dtpy5tv" }
    "12" = @{ Nombre = "ALOFOKE 99.3 FM";    Url = "https://radiordomi.com/8566/stream" }
    "13" = @{ Nombre = "MORTAL";             Url = "https://radio.telemicro.com.do/mortal104" }
    "14" = @{ Nombre = "RAICES";             Url = "https://radiordomi.com/8680/stream/1/" }
    "15" = @{ Nombre = "Z 101";              Url = "https://27383.live.streamtheworld.com/Z101FM_SC" }
    "16" = @{ Nombre = "RUMBA";              Url = "https://stream.zeno.fm/eticl2rpposvv" }
    "17" = @{ Nombre = "DISCO 106";          Url = "https://radiordomi.com:8118/stream/1/" }
}

while ($true) {
    Clear-Host
    Write-Host "--- Elige una emisora de radio ---" -ForegroundColor Cyan
    foreach ($key in $Emisoras.Keys) {
        Write-Host "$key) $($Emisoras[$key].Nombre)"
    }
    Write-Host "----------------------------------"
    $Opcion = Read-Host "Escribe el numero de la emisora o 'q' para salir"

    if ($Opcion -eq 'q') {
        # Cierra únicamente las instancias de radio activas al salir
        Get-Process mpv -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -like "*Radio*" } | Stop-Process -Force
        break
    }

    if ($Emisoras.Contains($Opcion)) {
        # Cierra cualquier emisora anterior que estuviera sonando antes de abrir la nueva
        Get-Process mpv -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -like "*Radio*" } | Stop-Process -Force
        
        $Seleccion = $Emisoras[$Opcion]
        Write-Host "¡Reproduciendo $($Seleccion.Nombre)!" -ForegroundColor Green
        
        # Abre la radio con un título identificativo para no interferir con tus videos normales
        Start-Process "mpv" -ArgumentList $Seleccion.Url, "--no-video", "--title=Radio: $($Seleccion.Nombre)"
    }
    else {
        Write-Host "Opcion no valida. Intenta de nuevo." -ForegroundColor Red
        Start-Sleep -Seconds 1
    }
}