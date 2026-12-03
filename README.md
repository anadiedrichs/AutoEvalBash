# AutoEvalBash

# Desafíos de Linux con Docker

Entorno interactivo y reproducible para practicar administración de sistemas Linux con verificación automática de niveles.

## Requisitos previos

- Docker instalado y en ejecución.
- Windows con **WSL 2** y Ubuntu instalado.
- **Docker Desktop** con la integración para WSL 2 activada.
- **Git**.

## Cómo construir y ejecutar el entorno

1. Clonar el repositorio:

 >  git clone https://github.com/anadiedrichs/AutoEvalBash/

 >  cd AutoEvalBash

3. Construir la imagen Docker:

  > docker build -t desafio-linux .

4. Iniciar el contenedor de forma interactiva:

  > docker run -it --rm desafio-linux

## Cómo jugar y verificar tu progreso

Dentro del contenedor, el comando principal es:

```bash
jugar
```

`jugar` hace dos cosas:

1. Si todavía no resolviste el nivel actual, te muestra la consigna o una **pista**.
2. Si ya lo resolviste, te muestra un mensaje de **éxito** y te desbloquea el **siguiente nivel**.

Con eso, el ciclo es siempre el mismo:

1. Ejecutá `jugar` para ver la consigna.
2. Resolvé el desafío con comandos de Linux.
3. Volvé a ejecutar `jugar` para verificar.

##  Los desafíos

### Nivel 1 — Permisos y archivos ocultos
En tu carpeta personal hay un directorio con un archivo **oculto** que guarda una bandera (`BANDERA{...}`). El archivo no tiene ningún permiso, así que al principio no lo vas a poder leer.

**Objetivo:** encontrar el archivo y devolverle el permiso de lectura para poder ver la bandera.

Comandos que te pueden servir: `ls -la`, `cd`, `cat`, `chmod`.

### Nivel 2 — Gestión de archivos
En la carpeta `datos` alguien dejó un archivo muy pesado que ocupa espacio de más.

**Objetivo:** identificar cuál es el archivo pesado y eliminarlo.

Comandos que te pueden servir: `ls -lh`, `du -h`, `rm`.

### Nivel 3 — Búsqueda en logs
En la carpeta `logs` hay un archivo de registro (`sistema.log`) con cientos de líneas. Entre todas ellas hay **una sola línea de error** que esconde una bandera.

**Objetivo:** encontrar esa línea sin leer el archivo entero y guardar la bandera en el archivo `~/respuesta3.txt`.

Comandos que te pueden servir: `wc -l`, `grep`, `>` (redirección).