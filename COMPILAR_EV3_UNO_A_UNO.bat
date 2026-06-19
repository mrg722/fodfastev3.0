@echo off
set "BASE=%~dp0"
cd /d "%BASE%"
echo ============================================
echo FoodFast EV3 - COMPILAR UNO POR UNO
echo ============================================
echo.
echo ===== COMPILANDO eureka-server =====
cd /d "%BASE%eureka-server"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO eureka-server
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO autenticacion-servicio =====
cd /d "%BASE%autenticacion-servicio"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO autenticacion-servicio
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO catalogo-servicio-v2 =====
cd /d "%BASE%catalogo-servicio-v2"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO catalogo-servicio-v2
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO inventario-servicio-v2 =====
cd /d "%BASE%inventario-servicio-v2"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO inventario-servicio-v2
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO pedido-servicio =====
cd /d "%BASE%pedido-servicio"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO pedido-servicio
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO reparto-servicio =====
cd /d "%BASE%reparto-servicio"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO reparto-servicio
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO cliente-servicio =====
cd /d "%BASE%cliente-servicio"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO cliente-servicio
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO pago-servicio =====
cd /d "%BASE%pago-servicio"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO pago-servicio
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO restaurante-servicio =====
cd /d "%BASE%restaurante-servicio"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO restaurante-servicio
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO resena-servicio =====
cd /d "%BASE%resena-servicio"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO resena-servicio
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO notificacion-servicio =====
cd /d "%BASE%notificacion-servicio"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO notificacion-servicio
  pause
  exit /b 1
)
echo.
echo ===== COMPILANDO api-gateway =====
cd /d "%BASE%api-gateway"
mvn "-Djacoco.skip=true" compile
if errorlevel 1 (
  echo ERROR COMPILANDO api-gateway
  pause
  exit /b 1
)
echo.
echo TODO COMPILO CORRECTAMENTE.
pause
