# Script de arranque para Biblioteca Prototipo
# Ejecutar en PowerShell: .\start.ps1

Write-Host "╔════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   BIBLIOTECA PROTOTIPO - Script de arranque   ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Verificar Java
Write-Host "[1/4] Verificando Java..." -ForegroundColor Yellow
try {
    $javaVersion = java -version 2>&1
    if ($javaVersion -match "11|12|13|14|15|16|17|18|19|20") {
        Write-Host "✓ Java encontrado" -ForegroundColor Green
    } else {
        Write-Host "⚠ Versión de Java puede no ser compatible (requiere 11+)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "✗ Java no encontrado. Instala Java JDK 11+" -ForegroundColor Red
    exit 1
}

# Verificar Maven
Write-Host "[2/4] Verificando Maven..." -ForegroundColor Yellow
try {
    $mvnVersion = mvn -version 2>&1
    Write-Host "✓ Maven encontrado" -ForegroundColor Green
} catch {
    Write-Host "✗ Maven no encontrado. Instala Maven" -ForegroundColor Red
    exit 1
}

# Compilar
Write-Host "[3/4] Compilando proyecto..." -ForegroundColor Yellow
mvn clean install -q
if ($?) {
    Write-Host "✓ Proyecto compilado exitosamente" -ForegroundColor Green
} else {
    Write-Host "✗ Error en compilación. Revisa el output arriba." -ForegroundColor Red
    exit 1
}

# Ejecutar servidor
Write-Host "[4/4] Iniciando servidor BibliotecaServer..." -ForegroundColor Yellow
Write-Host ""
Write-Host "╔════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║   SERVIDOR INICIADO ✓                         ║" -ForegroundColor Green
Write-Host "║   Puerto: 4567                                ║" -ForegroundColor Green
Write-Host "║   URL: http://localhost:4567                  ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "PRÓXIMO PASO:" -ForegroundColor Green
Write-Host "En otra ventana PowerShell, ejecuta uno de estos comandos:" -ForegroundColor Cyan
Write-Host "  • npx http-server ." -ForegroundColor White
Write-Host "  • python -m http.server 8000" -ForegroundColor White
Write-Host ""
Write-Host "Luego abre: http://localhost:8080 (o :8000)" -ForegroundColor Cyan
Write-Host ""

mvn exec:java

