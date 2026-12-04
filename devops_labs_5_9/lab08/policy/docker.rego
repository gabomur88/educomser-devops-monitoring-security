package main

# Conftest parsea Dockerfile como lista de instrucciones.
# Usa sintaxis Rego v1.
import rego.v1

deny contains msg if {
  some instruction in input
  upper(instruction.Cmd) == "USER"
  lower(trim_space(instruction.Value[0])) == "root"
  msg := "No ejecutar como root"
}

deny contains msg if {
  count([i | some i in input; upper(i.Cmd) == "FROM"]) < 2
  msg := "Se requiere Dockerfile multi-stage con al menos dos FROM"
}

deny contains msg if {
  some instruction in input
  upper(instruction.Cmd) == "EXPOSE"
  some value in instruction.Value
  value == "22"
  msg := "No exponer puerto SSH 22"
}
