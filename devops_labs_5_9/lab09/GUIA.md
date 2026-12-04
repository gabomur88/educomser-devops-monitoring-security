# Lab 09 — SBOM, OpenTelemetry y Jaeger

Capturas del 1 y 2 dic: workflow `primero.yml` usa `anchore/sbom-action`, formato `cyclonedx-json` para `producto-service` y `pedido-service`; luego sube artefactos y explora Snyk/Trivy. Otras capturas: un `opentelemetry-javaagent.jar` con `-Dotel.exporter.otlp.endpoint=http://localhost:4317` y Jaeger all-in-one en puertos 16686, 4317, 4318.

## SBOM de dependencia con Syft vía contenedor

Desde la **raíz SistemaVentas** (solo lectura):

```bash
mkdir -p evidence/sbom
docker run --rm -v "$PWD:/src:ro" -v "$PWD/evidence/sbom:/out" anchore/syft:v1.38.2 dir:/src/producto-service -o cyclonedx-json=/out/producto-service-sbom.json
docker run --rm -v "$PWD:/src:ro" -v "$PWD/evidence/sbom:/out" anchore/syft:v1.38.2 dir:/src/pedido-service -o cyclonedx-json=/out/pedido-service-sbom.json
ls -lh evidence/sbom
```

Syft escanea lo encontrado en el directorio; para dependencias Maven completas, compila primero y compara con resultados de `anchore/sbom-action` en GitHub Actions. No subir SBOM que contenga metadatos internos sensibles a un repo público sin revisar.

## Jaeger y OpenTelemetry

Arrancar Jaeger usando `lab06/observabilidad.demo.yml` **solo si los puertos están libres**. El agente Java **debe descargarse desde las releases oficiales** y verificarse checksum; no se incluye JAR de terceros.

Ejemplo *ilustrativo* para los procesos Java (requiere que `opentelemetry-javaagent.jar` esté realmente presente y sea una versión compatible):

```bash
java -javaagent:./opentelemetry-javaagent.jar \
  -Dotel.service.name=producto-service \
  -Dotel.exporter.otlp.endpoint=http://localhost:4317 \
  -Dotel.exporter.otlp.protocol=grpc \
  -Dotel.metrics.exporter=none \
  -Dotel.logs.exporter=none \
  -jar producto-service/target/producto-service-0.0.1-SNAPSHOT.jar
```

El `pedido-service` necesitará otro `-Dotel.service.name=pedido-service` y su JAR correspondiente, más los servidores Eureka/configuración/broker activos. `http://localhost:16686/search`: selecciona servicio, busca trazas y compara latencia y errores. Si solo hay un span por servicio, verifica si los headers de contexto HTTP se propagan entre cliente y servidor.

## Distinción

- **Eureka**: dónde están los servicios.
- **OpenTelemetry**: instrumenta y exporta telemetría de solicitudes.
- **Jaeger**: almacena y permite analizar las trazas enviadas.
- **Zipkin**: visualizador alternativo de trazas.
- **SBOM**: inventario de librerías y versiones, útil para evaluar vulnerabilidades.

La captura del 2 dic muestra trazas `producto-service` en Jaeger, pero no prueba aún una traza de múltiples servicios en tu equipo.
