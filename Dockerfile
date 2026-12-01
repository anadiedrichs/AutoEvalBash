#utilizamos la imagen de UBUNTU
FROM ubuntu:latest

# Creacion de  usuario sin privilegio 
RUN useradd -ms /bin/bash estudiante

#el contenedor arranca como estudiante
USER estudiante

#Defino el directorio de trabajo
WORKDIR /home/estudiante

