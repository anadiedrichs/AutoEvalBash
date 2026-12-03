#!/bin/bash
# jugar.sh - Verifica si el estudiante resolvió el nivel en curso



# ----- Rutas que usa el script -----
# Archivo oculto donde se guarda en qué nivel está el estudiante
# En la carpeta de root para que el estudiante no pueda borrarlo ni cambiarlo
ESTADO="/root/.nivel_actual"
# Archivo del Nivel 1: tiene que poder leerse
BANDERA1="/home/estudiante/secreto/.bandera.txt"
# Archivo del Nivel 2: tiene que estar borrado
PESADO="/home/estudiante/datos/backup_2024.tar.gz"
# Archivo del Nivel 3: ahí el estudiante guarda la clave que encontró en el log
RESPUESTA3="/home/estudiante/respuesta3.txt"


# ----- Leer el nivel actual -----
# Si el archivo de estado no existe, es la primera vez: arranca en el nivel 1
if [ ! -f "$ESTADO" ]; then
    echo 1 > "$ESTADO"
fi
# Guarda en la variable NIVEL el número que está escrito en el archivo
NIVEL=$(cat "$ESTADO")


# ----- Verificar el nivel en el que está -----

if [ "$NIVEL" = "1" ]; then
    # -r pregunta: ¿se puede leer el archivo?
    # Como el script corre como root (y root puede leer todo),
    # con "sudo -u estudiante" hacemos la pregunta como si fuera el estudiante
    if sudo -u estudiante test -r "$BANDERA1"; then
        echo "¡Bien! Nivel 1 superado."
        # Pasa al nivel 2 escribiendo un 2 en el archivo de estado
        echo 2 > "$ESTADO"
        echo ""
        echo "NIVEL 2: hay un archivo muy pesado en la carpeta datos."
        echo "Encontralo y eliminalo. Después ejecutá: jugar"
        exit 0
    else
        echo "Todavía no se puede leer la bandera."
        echo "Pista: buscá archivos ocultos con 'ls -la' y revisá sus permisos."
        exit 1
    fi

elif [ "$NIVEL" = "2" ]; then
    # ! -f pregunta: ¿el archivo YA NO existe?
    if [ ! -f "$PESADO" ]; then
        echo "¡Bien! Nivel 2 superado."
        # Pasa al nivel 3
        echo 3 > "$ESTADO"
        echo ""
        echo "NIVEL 3: en la carpeta logs hay un registro del sistema."
        echo "Encontrá la línea con el error y copiá la clave BANDERA{...}"
        echo "en un archivo llamado respuesta3.txt. Después ejecutá: jugar"
        exit 0
    else
        echo "El archivo pesado sigue ahí."
        echo "Pista: usá 'ls -lh datos' para ver los tamaños y 'rm' para borrar."
        exit 1
    fi

elif [ "$NIVEL" = "3" ]; then
    # Primero revisa que el estudiante haya creado el archivo de respuesta
    if [ ! -f "$RESPUESTA3" ]; then
        echo "Todavía no creaste el archivo respuesta3.txt."
        echo "Pista: usá 'grep ERROR logs/sistema.log' para encontrar la clave."
        exit 1
    # grep -q busca el texto sin mostrar nada: solo dice si lo encontró o no
    elif grep -q "BANDERA{Has_superado_nivel3}" "$RESPUESTA3"; then
        echo "¡Bien! Nivel 3 superado."
        # Marca el juego como terminado
        echo 4 > "$ESTADO"
        echo ""
        echo "¡Felicitaciones! Completaste todos los niveles."
        exit 0
    else
        echo "La clave de respuesta3.txt no es correcta."
        echo "Pista: buscá la línea que dice ERROR en el log."
        exit 1
    fi

else
    # Si el nivel es 4 (o cualquier otro número), ya terminó todo
    echo "Ya completaste todos los niveles. ¡Bien hecho!"
    exit 0
fi