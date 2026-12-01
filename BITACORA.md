### Etapa 1 - 

### Etapa 2 - creación de Dockerfile
Construí la imagen con `docker build -t desafio-linux .` y corrí el contenedor con `docker run -it desafio-linux`.
Tenía que entrar como usuario `estudiante`, pero entro como usuario `root` (lo comprobé con el comando `whoami`).
![cap-whoami](capturas/cap-whoami.png)
solucion: Lo puede solucionar agregando a Dockerfile  USER estudiante para que el contenedor se pueda iniciar sesion como estudiante 
![captura-estudiante.png](capturas/captura-estudiante.png)