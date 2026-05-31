@echo off
REM Diagnóstico de la configuración Maven

echo.
echo ╔════════════════════════════════════════════════════╗
echo ║          DIAGNÓSTICO - Estructura Proyecto        ║
echo ╚════════════════════════════════════════════════════╝
echo.

echo [Verificando estructura...]
if exist "src\main\java\BibliotecaServer.java" (
    echo ✓ BibliotecaServer.java encontrado en src\main\java\
) else (
    echo ✗ ERROR: BibliotecaServer.java NO está en src\main\java\
)

if exist "pom.xml" (
    echo ✓ pom.xml encontrado
) else (
    echo ✗ ERROR: pom.xml no encontrado
)

echo.
echo [Limpiando y compilando...]
call mvn clean compile -X > compile.log 2>&1

if exist "target\classes\BibliotecaServer.class" (
    echo ✓ BibliotecaServer.class compilado exitosamente
) else (
    echo ✗ ERROR: BibliotecaServer.class NO se generó
    echo Mostrando último error:
    type compile.log | findstr /I "error"
)

echo.
echo [Construcción de JAR...]
call mvn package -q

if exist "target\biblioteca-backend.jar" (
    echo ✓ JAR creado exitosamente
    echo.
    echo Ejecutando JAR...
    java -cp target\* BibliotecaServer
) else (
    echo ✗ JAR no se generó
)

pause

