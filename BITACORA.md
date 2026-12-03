## Etapa 1 — Primeros pasos con Docker y contenedores efímeros


### Prueba realizada

Primer contenedor:


![Primer contenedor](capturas/etapa1-contenedor1.png)

Segundo contenedor, lanzado con el mismo comando:


![Segundo contenedor](capturas/etapa1-contenedor2.png)

En el segundo contenedor, `/home` solo contiene `ubuntu`: la carpeta `prueba`
no está. También cambió el identificador del prompt (`1a78254b4643` →
`a4a259d53606`), lo que confirma que se trata de un contenedor distinto y no
del mismo reiniciado.

### Aislamiento

Lo primero que me llamó la atención fue que al ejecutar `whoami` dentro del
contenedor la respuesta fuera `root`, siendo que en mi terminal de WSL trabajo
como `adan` (se ve en el prompt `adan@DESKTOP-VUC9N7G`). Esto me hizo entender
que no estaba dentro de mi propio sistema, sino en un entorno separado que
tiene sus propios usuarios.

Lo mismo quedó en evidencia con la carpeta `prueba`: la creé con `mkdir`
dentro del contenedor y nunca apareció en mi Ubuntu de WSL ni en Windows. Se
creó en el sistema de archivos del contenedor, que es independiente del de la
máquina anfitriona (*host*).

A esto es a lo que entiendo que se refiere el aislamiento. El contenedor
funciona como un entorno cerrado, con su propio sistema de archivos, sus
propios procesos y sus propios usuarios. Lo que hago adentro queda adentro y
no modifica el sistema sobre el que estoy trabajando.

### Efimeridad

La segunda parte de la prueba fue la que más me costó interpretar al
principio. Esperaba que al volver a ejecutar `docker run -it ubuntu bash`
estuviera entrando otra vez al mismo contenedor, pero la carpeta `prueba` no
estaba. Al mirar el prompt entendí por qué: el identificador había cambiado de
`1a78254b4643` a `a4a259d53606`. No era el mismo contenedor reiniciado, era
uno nuevo.

De ahí deduzco que `docker run` no reinicia un contenedor existente, sino que
crea uno nuevo a partir de la imagen. Los cambios que hice quedaron guardados
en una capa propia de aquel primer contenedor y no se incorporaron a la imagen
`ubuntu`, que permaneció igual. Por eso el segundo contenedor arrancó en el
mismo estado inicial que el primero.

Otra cosa que entendí es que el contenedor anterior no desaparece al hacer
`exit`, sino que queda detenido. Esto puede verificarse con `docker ps -a`,
que lista todos los contenedores creados, incluso los que ya no están en
ejecución, cada uno con su identificador propio aunque provengan de la misma
imagen.



### Etapa 2 - creación de Dockerfile

La primera vez que quise correr el contenedor con el comando `docker run -t desafio-linux . ` sin `-i` entro pero no me andaba, cuando escribia los comandos `whoami`, `ls`, `pwd`no respondia nada ni tampoco `ctrl + C`
![docsini](capturas/docsini.png)
**solucion :** me faltaba `-i` a lado de la ` t` y se tiene que usar las dos juntas :
`docker run -it desafio-linux .` 

Construí la imagen con `docker build -t desafio-linux .` y corrí el contenedor con `docker run -it desafio-linux .`.
Tenía que entrar como usuario `estudiante`, pero entro como usuario `root` (lo comprobé con el comando `whoami`).
![cap-whoami](capturas/cap-whoami.png)
**solucion:**  Agregue a Dockerfile  `USER estudiante` para que el contenedor se pueda iniciar sesion como `estudiante` y no como `root`.
![captura-estudiante.png](capturas/captura-estudiante.png) 


### Etapa 3 - diseño de desafíos progresivos 
 
Entré al contenedor, fui a `~/secreto` y listé el contenido,tuve un error pequeño puse `ls la`sin el guión.
Lo solucione poniendo el guión `ls -la` y me mostro el archivo oculto `.bandera.txt`.
![capturapantalla](capturas/capantalla2025.png)

Al querer ver la informacion del archivo con el comando `cat`falla porque el archivo tiene `chmod 000`,Lo que no esperaba era que el `chmod` también fallara con `Operation not permitted`.
![capturapantalla](capturas/capturapantalla.png)

**solucion :** Investigué y con la ayuda de una IA para solucionar ese problema al final lo solucione agregando `chown` en el dockerfile para que este como estudiante y me permite cambiar los permisos.

```dockerfile
RUN chown estudiante:estudiante /home/estudiante/secreto
RUN chown estudiante:estudiante /home/estudiante/secreto/.bandera.txt
```
Después de volvi a contruir la imagen, `chmod u+r .bandera.txt` funcionó y `cat` mostró la bandera `BANDERA{Has_superado_nivel1}`.
![CapturaFinal1](capturas/CapturaFinal1.png)

Al ejecutar `docker build -t desafio-linux .` en la terminal apareció un error:
el archivo `logs/sistema.log` no estaba, porque me había olvidado de crearlo.
**solucion :**Lo solucione creando el archivo en la carpeta `logs`.
![captura-log](capturas/Captura-log.png)

