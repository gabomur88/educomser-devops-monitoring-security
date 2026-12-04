# Educomser — Laboratorios 05–09 (SistemaVentas)

**Entorno:** WSL Ubuntu + Docker Desktop + VS Code. **Fuente del profesor:** https://github.com/WinTux/20261112 .

> Material de reconstrucción basado en capturas del 23 nov–2 dic de 2026. NO es una copia certificada de la solución original del docente. No ha sido ejecutado en tu WSL. Los comandos que afectan contenedores solo actúan en proyectos independientes. No hagas `docker volume prune` ni `docker compose down -v`.

## Preparación segura

```bash
cd ~/devops
mkdir -p educomser-sistemaventas
cd educomser-sistemaventas
git clone https://github.com/WinTux/20261112.git SistemaVentas
cd SistemaVentas
ls -la
find . -maxdepth 2 -type f | sort | head -80
git status --short
docker version
docker compose version
java -version
mvn -version
```

Si `git clone` indica que la carpeta ya existe, **no** la borres: revisa primero su contenido.

## Orden recomendado

1. [05 Spring Boot y Eureka](lab05/GUIA.md) — comprensión y arranque del sistema del profesor.
2. [06 Observabilidad y ELK](lab06/GUIA.md) — colectores auxiliares; usa los compose existentes del docente cuando estén presentes.
3. [07 CI + escaneo](lab07/GUIA.md) — workflow **propuesto**; nunca subas claves al repositorio.
4. [08 OPA/Rego](lab08/GUIA.md) — reglas y pruebas seguras.
5. [09 SBOM + Jaeger](lab09/GUIA.md) — Compose y comandos de instrumentación.

### Checklist de cierre

- [ ] `producto-service` y `pedido-service` responden a solicitudes de prueba
- [ ] Eureka muestra servicios registrados
- [ ] RabbitMQ muestra publicación/consumo de eventos
- [ ] Una traza cruza `pedido-service -> producto-service` en Zipkin o Jaeger
- [ ] Prometheus recolecta métricas y Grafana consulta la fuente
- [ ] Filebeat entrega un log que puede filtrarse en Kibana por `traceId`
- [ ] Un GitHub Actions de una copia/fork corre completo en verde
- [ ] Trivy y Snyk generan resultados documentados (vulnerabilidades no se silencian)
- [ ] `conftest test` distingue Dockerfile bueno y malo
- [ ] SBOM CycloneDX para los dos servicios se conserva como artefacto

Las imágenes originales muestran una ejecución verde de acciones del *profesor*, **no** resultados del entorno del alumno.
