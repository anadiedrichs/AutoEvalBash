#utilizamos la imagen de UBUNTU
FROM ubuntu:latest

# Creacion de  usuario sin privilegio 
RUN useradd -ms /bin/bash estudiante
WORKDIR /home/estudiante