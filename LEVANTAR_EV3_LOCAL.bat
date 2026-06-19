@echo off
set "BASE=%~dp0"
cd /d "%BASE%"
echo ============================================
echo FoodFast EV3 FINAL REAL - Levantamiento local H2
echo ============================================
echo Cierra estas ventanas con CTRL+C al terminar.
echo.
start "EUREKA 8761" cmd /k "cd /d ""%BASE%eureka-server"" && mvn spring-boot:run"
timeout /t 20 /nobreak
start "autenticacion-servicio 8090" cmd /k "cd /d ""%BASE%autenticacion-servicio"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "catalogo-servicio-v2 8081" cmd /k "cd /d ""%BASE%catalogo-servicio-v2"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "inventario-servicio-v2 8082" cmd /k "cd /d ""%BASE%inventario-servicio-v2"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "pedido-servicio 8083" cmd /k "cd /d ""%BASE%pedido-servicio"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "reparto-servicio 8084" cmd /k "cd /d ""%BASE%reparto-servicio"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "cliente-servicio 8085" cmd /k "cd /d ""%BASE%cliente-servicio"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "pago-servicio 8086" cmd /k "cd /d ""%BASE%pago-servicio"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "restaurante-servicio 8087" cmd /k "cd /d ""%BASE%restaurante-servicio"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "resena-servicio 8088" cmd /k "cd /d ""%BASE%resena-servicio"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "notificacion-servicio 8089" cmd /k "cd /d ""%BASE%notificacion-servicio"" && mvn spring-boot:run -Dspring-boot.run.profiles=h2 -Djacoco.skip=true"
timeout /t 8 /nobreak
start "API GATEWAY 8080" cmd /k "cd /d ""%BASE%api-gateway"" && mvn spring-boot:run"

echo Revisar Eureka: http://localhost:8761
echo Revisar Gateway: http://localhost:8080/actuator/health
pause
