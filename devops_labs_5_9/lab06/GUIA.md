# Lab 06 — Métricas, Zipkin y ELK

Capturas del profesor: `monitoreo/docker-compose.yaml`, `monitoreo/prometheus.yml`, `Logging/docker-compose.yaml`, `Logging/filebeat.yml`, `Logging/logstash.conf`.

## Revisión inicial

```bash
cd ~/devops/educomser-sistemaventas/SistemaVentas
find . -iname '*compose*.y*ml' -o -iname '*prometheus*.yml' -o -iname '*filebeat*.yml' -o -iname '*logstash*.conf'
```

Si los archivos de clase están disponibles, **prioriza** revisarlos y usarlos en vez de sobrescribirlos con plantillas. El compose de apoyo `observabilidad.demo.yml` de esta carpeta sirve solo para Zipkin, Jaeger y RabbitMQ de manera separada. Comprueba que los puertos 9411, 16686, 4317, 4318, 15672 y 5672 estén libres.

```bash
docker compose -p edu-observabilidad -f devops_labs_5_9/lab06/observabilidad.demo.yml config
docker compose -p edu-observabilidad -f devops_labs_5_9/lab06/observabilidad.demo.yml up -d
docker compose -p edu-observabilidad -f devops_labs_5_9/lab06/observabilidad.demo.yml ps
```

Desde **la carpeta que contenga lab06**, o sustituye la ruta por la ubicación real.

Visitas: Zipkin http://localhost:9411 ; Jaeger http://localhost:16686 ; RabbitMQ http://localhost:15672 (credenciales de laboratorio en compose). **No expongas estos puertos en Internet**.

## Prometheus y Grafana del profesor

- Prometheus normalmente en http://localhost:9090 ; Grafana en http://localhost:3000.
- Consulta PromQL: `jvm_memory_used_bytes{area="nonheap"}`; verificar jobs `producto-service` (7070) y `pedido-service` (7071).
- Grafana: selector `instance=host.docker.internal:7070` en el dashboard Spring Boot.

## ELK

Ruta conceptual: `*.log -> Filebeat -> Logstash:5044 -> Elasticsearch:9200 -> Kibana:5601`.

En `filebeat.yml`, las capturas muestran dos entradas para `/var/log/apps/*.log` y `/var/log/apps2/*.log`, campos `service: producto-service` / `pedido-service`, y salida Logstash. En el compose de Logging se montan logs del host como volumen RO. En WSL **NO pegues** la ruta `/home/rusok/...` del docente: usa `${PWD}/logs` (si trabajas desde raíz) o ruta absoluta de tu usuario. Verifica que esos archivos existen.

```bash
find logs -maxdepth 1 -type f -name '*.log' -printf '%f\n'
curl -s http://localhost:9200/_cluster/health?pretty
curl -s 'http://localhost:9200/_cat/indices?v'
```

En Kibana crea data view `microservicios-logs-*`, campo temporal `@timestamp`. Verifica un `traceId` de un pedido real, no uno de las capturas. No publiques logs de aplicación que contengan datos personales.
