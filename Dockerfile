
#utilizamos la imagen de UBUNTU
FROM ubuntu:latest

# Creacion de  usuario sin privilegio 
RUN useradd -ms /bin/bash estudiante

#Defino el directorio de trabajo
WORKDIR /home/estudiante


#------ nivel 1 permisos y archivos ocultos ------

# Mensaje de bienvenida con la consigna del Nivel 1
# Se agrega al .bashrc para que aparezca cada vez que se abre la terminal
RUN echo 'echo "=== Desafío Linux ==="' >> /home/estudiante/.bashrc
RUN echo 'echo "NIVEL 1: hay un archivo oculto en la carpeta secreto."' >> /home/estudiante/.bashrc
RUN echo 'echo "Encontralo y hacé que lo puedas leer. Después ejecutá: jugar"' >> /home/estudiante/.bashrc

# crea la carpeta donde se esconde la bandera
RUN mkdir /home/estudiante/secreto
# crea el archivo oculto 
RUN echo "BANDERA{Has_superado_nivel1}" > /home/estudiante/secreto/.bandera.txt
# Dueño de la carpeta: estudiante (los RUN se ejecutan como root)
RUN chown estudiante:estudiante /home/estudiante/secreto
# Dueño del archivo: estudiante, para que pueda cambiar sus permisos
RUN chown estudiante:estudiante /home/estudiante/secreto/.bandera.txt
# Quita todos los permisos: el estudiante deberá devolver la lectura
RUN chmod 000 /home/estudiante/secreto/.bandera.txt


# ----  NIVEL 2: archivo pesado ------
RUN mkdir /home/estudiante/datos
# Backup viejo y pesado (el que hay que borrar)
RUN dd if=/dev/zero of=/home/estudiante/datos/backup_2024.tar.gz bs=1m count=100
# Backup actual y chico (engañoso: NO hay que borrarlo)
RUN dd if=/dev/zero of=/home/estudiante/datos/backup_2026.tar.gz bs=1m count=10
# Archivos importantes que NO hay que borrar
RUN echo "informe de ventas" > /home/estudiante/datos/informe.txt
RUN echo "lista de contactos" > /home/estudiante/datos/contactos.txt
RUN echo "inventario de equipos" > /home/estudiante/datos/inventario_de_equipos.txt
# Le damos la carpeta al estudiante para que pueda borrar
RUN chown -R estudiante:estudiante /home/estudiante/datos


#------ nivel 3 busqueda en logs con grep ------

# crea la carpeta donde va a estar el log
RUN mkdir /home/estudiante/logs
# copia el log desde el repo (carpeta logs/) a la carpeta del estudiante
COPY logs/sistema.log /home/estudiante/logs/sistema.log
# Dueño de la carpeta y del log: estudiante (COPY lo deja como root)
RUN chown -R estudiante:estudiante /home/estudiante/logs


#------ etapa 4 script de autoevaluacion ------

# instala sudo (para que el estudiante pueda correr el verificador como root)
RUN apt-get update
RUN apt-get install -y sudo

# copia el script verificador: solo root puede leerlo
COPY jugar.sh /usr/local/bin/jugar.sh
RUN chown root:root /usr/local/bin/jugar.sh

RUN chmod 711 /usr/local/bin/jugar.sh 

# permiso = estudiante puede ejecutar SOLO ese script como root, sin contraseña
RUN echo "estudiante ALL=(root) NOPASSWD: /usr/local/bin/jugar.sh" > /etc/sudoers.d/jugar
RUN chmod 440 /etc/sudoers.d/jugar

# crea el comando global jugar: lo unico que hace es llamar al script con sudo
RUN echo "sudo /usr/local/bin/jugar.sh" > /usr/local/bin/jugar
# (755 porque bash necesita leerlo; no tiene nada secreto, solo una linea)
RUN chmod 755 /usr/local/bin/jugar

#el contenedor arranca como estudiante
USER estudiante