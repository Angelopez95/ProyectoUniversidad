@echo off
REM Script para compilar y ejecutar Biblioteca Backend

echo.
echo ╔════════════════════════════════════════════════════╗
echo ║     BIBLIOTECA BACKEND - Compilación y Ejecución   ║
echo ╚════════════════════════════════════════════════════╝
echo.

echo [1/3] Limpiando build anterior...
call mvn clean -q

echo [2/3] Compilando código...
call mvn compile -q
if errorlevel 1 (
    echo ✗ Error en compilación
    pause
    exit /b 1
)
echo ✓ Compilación exitosa

echo [3/3] Ejecutando servidor...
echo.
call mvn exec:java

