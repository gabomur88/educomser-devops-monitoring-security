#!/usr/bin/env bash
set -u
printf '\n=== Ambiente ===\n'
pwd
command -v git || true
command -v java || true
command -v mvn || true
command -v docker || true
printf '\n=== Docker ===\n'
docker version 2>&1 | head -25 || true
printf '\n=== Puertos de los labs ===\n'
ss -ltn | grep -E ':(7070|7071|8761|8888|9411|16686|4317|4318|9090|3000|9200|5601|5672|15672) ' || true
printf '\n=== Estado proyecto Laravel (no tocado) ===\n'
if [ -d "$HOME/devops/educomser-iac/educomser_full_labs_monitoreo/20261117/.git" ]; then
 git -C "$HOME/devops/educomser-iac/educomser_full_labs_monitoreo/20261117" status --short
fi
