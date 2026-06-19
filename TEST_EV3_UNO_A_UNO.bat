@echo off
set "BASE=%~dp0"
cd /d "%BASE%"
echo ============================================
echo FoodFast EV3 - TEST UNO POR UNO
echo ============================================
echo.
echo ===== TEST eureka-server =====
cd /d "%BASE%eureka-server"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST eureka-server
  pause
  exit /b 1
)
echo.
echo ===== TEST autenticacion-servicio =====
cd /d "%BASE%autenticacion-servicio"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST autenticacion-servicio
  pause
  exit /b 1
)
echo.
echo ===== TEST catalogo-servicio-v2 =====
cd /d "%BASE%catalogo-servicio-v2"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST catalogo-servicio-v2
  pause
  exit /b 1
)
echo.
echo ===== TEST inventario-servicio-v2 =====
cd /d "%BASE%inventario-servicio-v2"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST inventario-servicio-v2
  pause
  exit /b 1
)
echo.
echo ===== TEST pedido-servicio =====
cd /d "%BASE%pedido-servicio"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST pedido-servicio
  pause
  exit /b 1
)
echo.
echo ===== TEST reparto-servicio =====
cd /d "%BASE%reparto-servicio"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST reparto-servicio
  pause
  exit /b 1
)
echo.
echo ===== TEST cliente-servicio =====
cd /d "%BASE%cliente-servicio"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST cliente-servicio
  pause
  exit /b 1
)
echo.
echo ===== TEST pago-servicio =====
cd /d "%BASE%pago-servicio"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST pago-servicio
  pause
  exit /b 1
)
echo.
echo ===== TEST restaurante-servicio =====
cd /d "%BASE%restaurante-servicio"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST restaurante-servicio
  pause
  exit /b 1
)
echo.
echo ===== TEST resena-servicio =====
cd /d "%BASE%resena-servicio"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST resena-servicio
  pause
  exit /b 1
)
echo.
echo ===== TEST notificacion-servicio =====
cd /d "%BASE%notificacion-servicio"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST notificacion-servicio
  pause
  exit /b 1
)
echo.
echo ===== TEST api-gateway =====
cd /d "%BASE%api-gateway"
mvn "-Djacoco.skip=true" test
if errorlevel 1 (
  echo ERROR EN TEST api-gateway
  pause
  exit /b 1
)
echo.
echo TODOS LOS TEST PASARON.
pause
