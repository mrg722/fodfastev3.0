# FoodFast EV3 FINAL REAL AUDITADO

Esta versión NO es esqueleto vacío. Está basada en los microservicios originales subidos:
- `7microservicios.zip`
- `3microserviciosrar.zip`
- Auth corregido
- Inventario base real

## Correcciones aplicadas

1. Carpetas planas: cada servicio tiene `pom.xml` directo en su carpeta.
2. POM con Maven Compiler Plugin y Lombok annotation processor.
3. Eureka Client agregado a todos los microservicios de negocio.
4. `application-h2.properties` para levantar local con H2.
5. `src/test/resources/application.properties` y `application-test.properties` con H2 para tests.
6. `JwtService` compatible con Auth/Inventario: Base64 o UTF-8.
7. Dockerfile en cada servicio.
8. API Gateway con rutas `lb://` por Eureka.
9. Docker Compose para levantar todo en modo H2.

## Orden obligatorio para probar

Primero NO levantar todo.

1. Ejecutar `LIMPIAR_TARGETS_EV3.bat`.
2. Ejecutar `COMPILAR_EV3_UNO_A_UNO.bat`.
3. Si todo compila, ejecutar `TEST_EV3_UNO_A_UNO.bat`.
4. Solo después ejecutar `LEVANTAR_EV3_LOCAL.bat`.

## Puertos

- Gateway: 8080
- Catálogo: 8081
- Inventario: 8082
- Pedido: 8083
- Reparto: 8084
- Cliente: 8085
- Pago: 8086
- Restaurante: 8087
- Reseña: 8088
- Notificación: 8089
- Auth: 8090
- Eureka: 8761

## Nota importante

No se debe mezclar con carpetas anteriores ni ejecutar desde otra ruta. Descomprimir y trabajar desde una sola raíz.
