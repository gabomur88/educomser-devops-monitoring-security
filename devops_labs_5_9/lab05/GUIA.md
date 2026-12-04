# Lab 05 — Spring Boot, Eureka, RabbitMQ y resiliencia

## Arquitectura vista en clase

- `configuracion-service`: Config Server (configuraciones externas, normalmente 8888).
- `eureka-service`: registro de descubrimiento (normalmente 8761).
- `producto-service`: API REST (7070), H2 en memoria para demo.
- `pedido-service`: API REST (7071), H2, llama a producto y publica eventos.
- RabbitMQ: cola `pedido.queue`, broker AMQP 5672; el productor y consumidor se desacoplan.
- Resilience4j: Circuit Breaker de dependencia `productoServiceCB`, con fallback configurado.

**Antes de arrancar:** inspecciona los archivos `pom.xml`, propiedades y carpetas de la versión clonada, porque las configuraciones pueden haber cambiado desde las capturas.

```bash
cd ~/devops/educomser-sistemaventas/SistemaVentas
find . -name 'pom.xml' -o -name 'application.properties' -o -name 'docker-compose.yaml'
find . -name '*properties' -print
grep -R -n 'eureka.client\|spring.config.import\|server.port\|rabbitmq\|circuitbreaker' --include='*.properties' . | head -80
```

Si existe el `pom.xml` padre Maven, compila después de verificar la versión de JDK exigida:

```bash
mvn -B -DskipTests package
```

**No iniciar con `java -jar` sin revisar qué Config Server, Eureka y RabbitMQ requiere la configuración.** Primero se levanta la infraestructura de la carpeta del docente con `docker compose -f RUTA_REAL up -d` (la ruta real se determina con `find`), después Config Server/Eureka y finalmente las aplicaciones.

## Validaciones (solo si arrancaron)

```bash
curl -i http://localhost:8761/
curl -i http://localhost:7070/actuator/health
curl -i http://localhost:7071/actuator/health
curl -i http://localhost:7070/actuator/prometheus
```

Prueba funcional de clase, siempre usando una BD de laboratorio:

```bash
curl -i -X POST http://localhost:7070/api/v1/productos \
  -H 'Content-Type: application/json' \
  -d '{"nombre":"Laptop Lenovo","precio":3500.00}'
# Cambia el idProducto según el ID realmente devuelto:
curl -i -X POST http://localhost:7071/api/v1/pedidos \
  -H 'Content-Type: application/json' \
  -d '{"idProducto":1,"cantidad":2,"total":150.00}'
```

**Explicación:** Eureka = directorio telefónico de servicios; Circuit Breaker = cortacircuitos que evita insistir en una dependencia caída; RabbitMQ = intermediario de mensajes; el consumidor puede procesar el evento de pedido aunque esté desacoplado del request HTTP.

Resultado esperado de capturas: `HTTP/1.1 200` para crear producto y pedido, con total calculado `7000.0`; no es evidencia de tu ejecución.
