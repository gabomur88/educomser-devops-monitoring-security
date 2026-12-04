# Lab 07 — GitHub Actions, Snyk, Trivy

Este workflow propuesto está en `lab07/ci-seguridad-ejemplo.yml`. En una **copia/fork tuyo** del repositorio docente, copia a `.github/workflows/ci-seguridad.yml` y ajústalo a la versión de Java del `pom.xml`.

Puntos de clase: GitHub Actions con PostgreSQL de servicio, `mvn -pl producto-service,pedido-service -am package -DskipTests`, escaneo Snyk (dependencias), Trivy (filesystem / imagen), GitHub Secrets: `SNYK_TOKEN`, `DB_USERNAME`, `DB_PASSWORD`. Trivy de imagen requiere construir previamente Dockerfiles válidos.

**Nunca usar contraseñas literales reales en YAML ni en logs.** `continue-on-error` en el ejemplo está desactivado: fallos reales quedan visibles. Si hay vulnerabilidades, se corrige la dependencia y se documenta; no se elimina seguridad para obtener verde.

Tu repo no necesita JDK 25 automáticamente; verifica `pom.xml`. En capturas el docente usó JDK 25.

Revisa resultados en `Actions -> CI seguridad SistemaVentas -> job build`. Un run verde del docente no garantiza que corra igual en otro repositorio.
