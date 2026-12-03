#!/bin/bash
# jugar.sh - Verifica si el estudiante resolvió el Nivel 1

ARCHIVO="/home/estudiante/secreto/.bandera.txt"

if [ ! -f "$ARCHIVO" ]; then
    echo "El archivo .bandera.txt no existe."
    exit 1
elif [ -r "$ARCHIVO" ]; then
    echo "¡Bien! Nivel 1 superado."
    exit 0
else
    echo "Todavía no se puede leer la bandera."
    echo "Pista: buscá archivos ocultos con 'ls -la' y revisá sus permisos."
    exit 1
fi