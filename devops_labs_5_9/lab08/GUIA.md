# Lab 08 — OPA, Rego y Conftest

Objetivo: comprobar las **instrucciones Dockerfile** antes de construir imágenes. En las capturas se ven las políticas `multistage_docker.rego`, `docker_sin_root.rego`, `puertos_docker.rego`, etc.; también fallos de parsing que el profesor corrigió.

Ejercicio reproducible autónomo:

```bash
cd lab08
docker run --rm -v "$PWD:/project:ro" -w /project openpolicyagent/conftest:v0.58.0 test -p policy Dockerfile.seguro
docker run --rm -v "$PWD:/project:ro" -w /project openpolicyagent/conftest:v0.58.0 test -p policy Dockerfile.inseguro
```

**Esperado:** primero PASS; segundo FAIL por `USER root`, sin multistage, y/o exposición de puerto prohibido. Este laboratorio enseña *policy as code*, no cambia tus Dockerfiles reales.

Para analizar el Dockerfile de producto del docente cuando exista:

```bash
docker run --rm -v "$PWD:/project:ro" -w /project openpolicyagent/conftest:v0.58.0 test -p policy producto-service/Dockerfile
```

Ojo: ejecutar desde la **raíz de SistemaVentas** con `policy` copiada a una subcarpeta local; o ajustar rutas de montaje.
