# DevOps Monitoring, Observability & Security

Laboratorios prácticos de monitoreo, observabilidad, microservicios y seguridad DevSecOps, desarrollados durante la especialización DevOps de Educomser.

**Instructor:** Ing. Rubén Gonzalo Soria Soria

## Tecnologías

- Docker y Docker Compose
- Spring Boot y Java
- Netflix Eureka
- RabbitMQ
- Prometheus y Grafana
- Elasticsearch, Logstash, Kibana y Filebeat
- GitHub Actions
- Snyk y Trivy
- CycloneDX y SBOM
- Open Policy Agent (OPA) y Conftest
- OpenTelemetry y Jaeger

## Estructura del repositorio

```text
.
├── 20261117/
│   └── monitoreo_php/
│       └── Laboratorio Laravel y monitoreo
├── devops_labs_5_9/
│   ├── lab05/   Spring Boot y Eureka
│   ├── lab06/   Observabilidad y ELK
│   ├── lab07/   CI/CD y DevSecOps
│   ├── lab08/   OPA, Rego y Conftest
│   └── lab09/   OpenTelemetry y Jaeger
└── README.md
```

## Laboratorios

### Lab 05 - Microservicios
Arquitectura de microservicios con Spring Boot, registro de servicios mediante Eureka y comunicación asíncrona con RabbitMQ.

### Lab 06 - Centralización de logs
Integración de Elasticsearch, Logstash, Kibana y Filebeat para centralizar, consultar y filtrar registros por microservicio.

### Lab 07 - CI/CD y DevSecOps
Pipeline de GitHub Actions con análisis de dependencias, escaneo de seguridad, generación de SBOM y reportes SARIF.

### Lab 08 - Policy as Code
Validación de políticas de seguridad para Dockerfiles utilizando Open Policy Agent, Rego y Conftest.

### Lab 09 - Trazabilidad distribuida
Instrumentación de microservicios Java con OpenTelemetry y visualización de trazas mediante Jaeger.

## Estado

Los laboratorios 05 y 06 cuentan con validaciones locales satisfactorias.

Los laboratorios 07, 08 y 09 incluyen materiales y procedimientos que requieren completar sus validaciones independientes.

## Seguridad

No se incluyen credenciales, tokens, archivos .env reales ni claves privadas.

## Objetivo

Consolidar experiencia práctica en automatización, observabilidad, diagnóstico de sistemas distribuidos y seguridad en pipelines de entrega continua.
