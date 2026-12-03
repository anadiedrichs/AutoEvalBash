
#utilizamos la imagen de UBUNTU
FROM ubuntu:latest

# Creacion de  usuario sin privilegio 
RUN useradd -ms /bin/bash estudiante

#Defino el directorio de trabajo
WORKDIR /home/estudiante


#------ nivel 1 permisos y archivos ocultos ------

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

#el contenedor arranca como estudiante
USER estudiante