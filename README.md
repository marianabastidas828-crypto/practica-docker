# practica-docker

Vamos a empezar con el comando docker pull nginx
Que nos muestra lo siguiente
Using default tag: latest
latest: Pulling from library/nginx
ec781dee3f47: Pull complete 
980067d12da2: Pull complete 
4174e33a2c9e: Pull complete 
6b40784e4837: Pull complete 
f0b77348d9b0: Pull complete 
0289d65812c3: Pull complete 
9baba07a35b6: Pull complete 
Digest: sha256:dec7a90bd0973b076832dc56933fe876bc014929e14b4ec49923951405370112
Status: Downloaded newer image for nginx:latest
docker.io/library/nginx:latest

Seguimos con el comando docker images
Nos da como resultado 
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
nginx        latest    1a1e63136420   26 hours ago   161MB

Seguimos con el comando docker pull python esto es pra que extraiga exactamente esa version

Ahora vamos con docker pull pyton:3.7
Nos da como resultado
3.7: Pulling from library/python
167b8a53ca45: Pull complete 
b47a222d28fa: Pull complete 
debce5f9f3a9: Pull complete 
1d7ca7cd2e06: Pull complete 
ff3119008f58: Pull complete 
c2423a76a32b: Pull complete 
e1c98ca4926a: Pull complete 
3b62c8e1d79b: Pull complete 
Digest: sha256:eedf63967cdb57d8214db38ce21f105003ed4e4d0358f02bedc057341bcf92a0
Status: Downloaded newer image for python:3.7
docker.io/library/python:3.7

Ahora docker images python. Las enumeramos
Y nos da como resultado
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
python       latest    57f7b4da2098   24 hours ago   1.12GB
python       3.7       16d93ae3411b   2 years ago    994MB

Con docker run --rm python:latest python --version este comando realiza varias cosas 
1. `docker run`Crea e inicia un nuevo contenedor.
2. `-rm`Le dice a Docker que elimine el contenedor después de que salga
3. `python:latest`especifica qué imagen utilizar
4. `python --version`es el comando a ejecutar dentro del contenedor
Y nos da como resultado
Python 3.14.3

Seguimos con docker run python:3.7 python --version
Nos da como resultado Python 3.7.17

Con docker images vamos a enumerar todas las imagenes del sistema
Nos da como resultado
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
python       latest    57f7b4da2098   24 hours ago   1.12GB
nginx        latest    1a1e63136420   28 hours ago   161MB
python       3.7       16d93ae3411b   2 years ago    994MB

Puse el comando docker rmi python:3.7 pero me salio error entonces voy a repararlo

Comando docker ps -a
Nos da como resultado
CONTAINER ID   IMAGE        COMMAND              CREATED          STATUS                      PORTS     NAMES
648dd636a3ae   python:3.7   "python --version"   21 minutes ago   Exited (0) 21 minutes ago             gallant_moore

Seguimos con docker rm <container_id> pero ponemos nuestro ID real del contenedor

Ahora intentamos eliminar de nuevo con docker rmi python:3.7
Nos da como resultado
Untagged: python:3.7
Untagged: python@sha256:eedf63967cdb57d8214db38ce21f105003ed4e4d0358f02bedc057341bcf92a0
Deleted: sha256:16d93ae3411be3db255b6b52fdfc155a0dff0f697c2e4e3d862caf8d978830b2
Deleted: sha256:30aa40cfcfad4b965cbc5919d97c12ebc649ae816ff99b0b8b38d5d061d8ed14
Deleted: sha256:1911921e665745d0eea01bc79b3226c4b0c5e571922cb09c63e38f63b95ba643
Deleted: sha256:696550003a9ab38411ac5a86e4c3d75070b1b50ef9b0fe517c883c37dc50783a
Deleted: sha256:9329601d29d4d6b2db0ed302d6cd6b3d40515900f1612701564ef7ca04a51d60
Deleted: sha256:3382bea0617cd484ec676f6942b0ba2a89aba3f780f664d45b1703d80e0f92a5
Deleted: sha256:cb1fa8b4f1a65c7e07ad0609926c331536d4cc9572d62ac801f9dd5a38140bc4
Deleted: sha256:ccbecb7ab1ffe3c79a42e78eeb9a211e449a900e76c0991d32be592f5a4b1853
Deleted: sha256:7c85cfa30cb11b7606c0ee84c713a8f6c9faad7cb7ba92f1f33ba36d4731cc82
Obtuvimos exito

Vamos a enumerar nuevamente con docker images python
Nos da como resultado
EPOSITORY   TAG       IMAGE ID       CREATED        SIZE
python       latest    57f7b4da2098   24 hours ago   1.12GB

Inspeccionamos con docker inspect --format='{{.RootFS.Layers}}' nginx
Nos da como resultado
[sha256:188c9b34dfbe022075d01fc4f5a305412909ef97de440783c15043e68e1b1913 sha256:3de6db9e4b16d5c48583774cf4d60f7a731bb40200f97ebd3dd8d154137021b9 sha256:de70228576e2a367d1434f53f9db759ae4b25612f802b4003e450269406fa74a sha256:8a8acef9ebbbba3214c686e8edce244accd1fa4e8aab8e5d0ddf7a70a7f6fc6b sha256:1d28fb5994365f3962032b40a597ec589a79a7239f90279dd500cadd7d378eb8 sha256:e858199e645cbda171031f0c91cf5ef6c8b810de669795779784f6162cc85853 sha256:f60f9b3b726fc353882d9364b6167e19051918c068debe0e943c4179ec026bd5]

Vamos a crear un archivo con nano Dockerfile
Creamos todo y nos salimos, queda todo creado

Ahora vamos a contruir la imagen con docker build -t custom-nginx .
Nos da como resultado [+] Building 1.4s (6/6) FINISHED                                                                           docker:default
 => [internal] load build definition from Dockerfile                                                                 0.0s
 => => transferring dockerfile: 119B                                                                                 0.0s
 => [internal] load metadata for docker.io/library/nginx:latest                                                      0.0s
 => [internal] load .dockerignore                                                                                    0.0s
 => => transferring context: 2B                                                                                      0.0s
 => [1/2] FROM docker.io/library/nginx:latest                                                                        0.0s
 => [2/2] RUN echo "Hello from custom layer" > /usr/share/nginx/html/hello.html                                      0.6s
 => exporting to image                                                                                               0.6s
 => => exporting layers                                                                                              0.6s
 => => writing image sha256:2c9c00e7456f535571e93e440e43db2d461e456f27c0c7b170cf4908f556b267                         0.0s
 => => naming to docker.io/library/custom-nginx                  

 Vamos a inspeccionar las capas xon docker inspect --format='{{.RootFS.Layers}}' custom-nginx
 Nos da como resultado
 [sha256:188c9b34dfbe022075d01fc4f5a305412909ef97de440783c15043e68e1b1913 sha256:3de6db9e4b16d5c48583774cf4d60f7a731bb40200f97ebd3dd8d154137021b9 sha256:de70228576e2a367d1434f53f9db759ae4b25612f802b4003e450269406fa74a sha256:8a8acef9ebbbba3214c686e8edce244accd1fa4e8aab8e5d0ddf7a70a7f6fc6b sha256:1d28fb5994365f3962032b40a597ec589a79a7239f90279dd500cadd7d378eb8 sha256:e858199e645cbda171031f0c91cf5ef6c8b810de669795779784f6162cc85853 sha256:f60f9b3b726fc353882d9364b6167e19051918c068debe0e943c4179ec026bd5 sha256:3a28f823ef2aee9f28d5ca047605e973a23384c62ba99fdfaa60c59885ee538b]

 Vamos a comenzar con docker search nginx para buscar imagenes
Nos da como resultado
NAME                                     DESCRIPTION                                     STARS     OFFICIAL
nginx                                    Official build of Nginx.                        21217     [OK]
nginx/nginx-ingress                      NGINX and  NGINX Plus Ingress Controllers fo…   115       
nginx/nginx-prometheus-exporter          NGINX Prometheus Exporter for NGINX and NGIN…   50        
nginx/unit                               This repository is retired, use the Docker o…   66        
nginx/nginx-ingress-operator             NGINX Ingress Operator for NGINX and NGINX P…   3         
nginx/nginx-quic-qns                     NGINX QUIC interop                              1         
nginx/nginxaas-loadbalancer-kubernetes                                                   1         
nginx/unit-preview                       Unit preview features                           0         
bitnami/nginx                            Bitnami Secure Image for nginx                  203       
bitnamicharts/nginx                      Bitnami Helm chart for NGINX Open Source        3         
ubuntu/nginx                             Nginx, a high-performance reverse proxy & we…   140       
kasmweb/nginx                            An Nginx image based off nginx:alpine and in…   8         
rancher/nginx                                                                            3         
linuxserver/nginx                        An Nginx container, brought to you by LinuxS…   236       
dtagdevsec/nginx                         T-Pot Nginx                                     0         
paketobuildpacks/nginx                                                                   0         
vmware/nginx                                                                             3         
chainguard/nginx                         Build, ship and run secure software with Cha…   5         
gluufederation/nginx                      A customized NGINX image containing a consu…   1         
cleanstart/nginx                         Secure by Design, Built for Speed, Hardened …   0         
antrea/nginx                             Nginx server used for Antrea e2e testing        0         
intel/nginx                                                                              0         
circleci/nginx                           This image is for internal use                  2         
activestate/nginx                        ActiveState's customizable, low-to-no vulner…   0         
docksal/nginx                            Nginx service image for Docksal                 1       

Con docker search python:3.8 vamos a buscar una version especifica de pyton
Nos da como resultado
NAME                      DESCRIPTION                                     STARS     OFFICIAL
python                    Python is an interpreted, interactive, objec…   10395     [OK]
circleci/python           Python is an interpreted, interactive, objec…   116       
cimg/python                                                               25        
bitnami/python            Bitnami Secure Image for python                 31        
demisto/python            The Demisto base python image                   5         
ubuntu/python             A chiselled Ubuntu rock with the Python runt…   31        
okteto/python                                                             0         
chainguard/python         Build, ship and run secure software with Cha…   6         
paketobuildpacks/python                                                   0         
intel/python                                                              4         
cleanstart/python         Deploy, scale, and secure critical infrastru…   1         
activestate/python        ActiveState's customizable, low-to-no vulner…   11        
corpusops/python          https://github.com/corpusops/docker-images/     1         
rootpublic/python                                                         0         
stagex/python             High-level scripting language                   0         
linuxserver/python                                                        0         
vulhub/python                                                             1         
koxudaxi/python           Dockerfiles for CPython of lysnikolaou's tag…   0         
clarinpl/python                                                           0         
openeuler/python                                                          1         
dtcenter/python           Necessary Python3 packages for plotting GRIB…   1         
unidata/python            Container with Unidata's python packages as …   3         
dragonflyoss/python                                                       0         
nanozoo/python                                                            0         
hkube/python                                                              0   

Con docker save nginx > nginx.tar vamos a guardar la imagen

Para verificar vamos a usar ls -lh nginx.tar

Ahora vamos a eliminar con docker rmi nginx
Nos da como resultado
Untagged: nginx:latest
Untagged: nginx@sha256:dec7a90bd0973b076832dc56933fe876bc014929e14b4ec49923951405370112
Deleted: sha256:1a1e6313642049664ed59099f3ca37a672486049af68395c62dd885a9bf4de35

Verificamos que si haya desaparecido con docker images nginx
Nos da como resultado 
REPOSITORY   TAG       IMAGE ID   CREATED   SIZE

Lo vamos a cargar nuevamente con docker load < nginx.tar}
Nos da como resultadado
Loaded image: nginx:latest

Verifiquemos que esta disponible con docker images nginx
Nos da comonresultado
REPOSITORY   TAG       IMAGE ID       CREATED        SIZE
nginx        latest    1a1e63136420   29 hours ago   161MB

Vamos a crear una etiqueta para nuestra imagen docker tag nginx:latest my-nginx:v1Explicar el código
Nos da como resultado
REPOSITORY     TAG       IMAGE ID       CREATED          SIZE
custom-nginx   latest    2c9c00e7456f   13 minutes ago   161MB
python         latest    57f7b4da2098   25 hours ago     1.12GB
my-nginx       v1        1a1e63136420   29 hours ago     161MB
nginx          latest    1a1e63136420   29 hours ago     161MB

Ahora enumeramos para ver la nueva etiqueta con docker image
Nos da como resultado
Usage:  docker image COMMAND

Manage images

Commands:
  build       Build an image from a Dockerfile
  history     Show the history of an image
  import      Import the contents from a tarball to create a filesystem image
  inspect     Display detailed information on one or more images
  load        Load an image from a tar archive or STDIN
  ls          List images
  prune       Remove unused images
  pull        Download an image from a registry
  push        Upload an image to a registry
  rm          Remove one or more images
  save        Save one or more images to a tar archive (streamed to STDOUT by default)
  tag         Create a tag TARGET_IMAGE that refers to SOURCE_IMAGE

Run 'docker image COMMAND --help' for more information on a command.

Vamos a usar docker run -d --name my-nginx-container my-nginx:v1 para ejecutar el contenedor
Nos da como resultado
541b6c0194b3823bc2516145ad539e892c3361d217c515ee9859b5117b09b480

Verificamos que si se este ejecutando con docker ps
Nos da como resultado
CONTAINER ID   IMAGE         COMMAND                  CREATED          STATUS          PORTS     NAMES
541b6c0194b3   my-nginx:v1   "/docker-entrypoint.…"   43 seconds ago   Up 43 seconds   80/tcp    my-nginx-container

Ejecución de contenedores en diferentes modos

Vamos a empezar con el comando docker run -d --name nginx-detached nginx para ejecutar un contenedor
Nos da como resultado
26a45c84df317d880896ffa99d246311f614af06b442c2ee5fb857bef241d08d

Seguimos con el comando docker ps, para ver el estado del contenedor
Nos da como resultado
CONTAINER ID   IMAGE     COMMAND                  CREATED              STATUS              PORTS     NAMES
26a45c84df31   nginx     "/docker-entrypoint.…"   About a minute ago   Up About a minute   80/tcp    nginx-detached

Ejecutamos el contenedor con docker run -it --name ubuntu-interactive ubuntu /bin/bash
Nos da como resultado
Unable to find image 'ubuntu:latest' locally
latest: Pulling from library/ubuntu
817807f3c64e: Pull complete 
Digest: sha256:186072bba1b2f436cbb91ef2567abca677337cfc786c86e107d25b7072feef0c
Status: Downloaded newer image for ubuntu:latest
root@a73ab5dd6a4d:/# (Aqui copiamos la palara exit para salir del contenedor)exit
exit

Enumeramos los contenedores con docker ps
Nos da como resultado
CONTAINER ID   IMAGE     COMMAND                  CREATED         STATUS         PORTS     NAMES
26a45c84df31   nginx     "/docker-entrypoint.…"   7 minutes ago   Up 7 minutes   80/tcp    nginx-detached

Seguimos a detener el contenedor con docker stop nginx-detached
Nos da como resultado 
nginx-detached

Ahora con docker ps -a verificamos el estado de cada contenedor
Nos da como salida
CONTAINER ID   IMAGE         COMMAND                  CREATED         STATUS                        PORTS     NAMES
a73ab5dd6a4d   ubuntu        "/bin/bash"              3 minutes ago   Exited (0) 3 minutes ago                ubuntu-interactive
26a45c84df31   nginx         "/docker-entrypoint.…"   9 minutes ago   Exited (0) 59 seconds ago               nginx-detached
541b6c0194b3   my-nginx:v1   "/docker-entrypoint.…"   27 hours ago    Exited (255) 10 minutes ago   80/tcp    my-nginx-container

Empezamos otra vez con docker start nginx-detached
Nos da como resultado
nginx-detached

Verificamos el estado una vez mas con docker ps
Nos da como salida 
CONTAINER ID   IMAGE     COMMAND                  CREATED          STATUS          PORTS     NAMES
26a45c84df31   nginx     "/docker-entrypoint.…"   10 minutes ago   Up 34 seconds   80/tcp    nginx-detached

Con docker restart nginx-detached reiniciamos un contenedor

Con docker ps -a vemos el estado actual
Nos da como resultado
CONTAINER ID   IMAGE         COMMAND                  CREATED          STATUS                        PORTS     NAMES
a73ab5dd6a4d   ubuntu        "/bin/bash"              6 minutes ago    Exited (0) 6 minutes ago                ubuntu-interactive
26a45c84df31   nginx         "/docker-entrypoint.…"   12 minutes ago   Up 53 seconds                 80/tcp    nginx-detached
541b6c0194b3   my-nginx:v1   "/docker-entrypoint.…"   27 hours ago     Exited (255) 13 minutes ago   80/tcp    my-nginx-container

Con docker rm ubuntu-interactive eliminamos un contenedor que esta inactivo
Nos da como salida
ubuntu-interactive

Y verificamos que haya eliinado con docker ps -a
Nos da como respuesta
CONTAINER ID   IMAGE         COMMAND                  CREATED          STATUS                        PORTS     NAMES
26a45c84df31   nginx         "/docker-entrypoint.…"   14 minutes ago   Up 2 minutes                  80/tcp    nginx-detached
541b6c0194b3   my-nginx:v1   "/docker-entrypoint.…"   27 hours ago     Exited (255) 14 minutes ago   80/tcp    my-nginx-container

Usamos docker inspect nginx-detached para informacion detallada
Nos da como resultado
[
    {
        "Id": "26a45c84df317d880896ffa99d246311f614af06b442c2ee5fb857bef241d08d",
        "Created": "2026-03-19T06:05:25.074564216Z",
        "Path": "/docker-entrypoint.sh",
        "Args": [
            "nginx",
            "-g",
            "daemon off;"
        ],
        "State": {
            "Status": "running",
            "Running": true,
            "Paused": false,
            "Restarting": false,
            "OOMKilled": false,
            "Dead": false,
            "Pid": 8337,
            "ExitCode": 0,
            "Error": "",
            "StartedAt": "2026-03-19T06:16:54.714479032Z",
            "FinishedAt": "2026-03-19T06:16:54.590399891Z"
        },
        "Image": "sha256:1a1e6313642049664ed59099f3ca37a672486049af68395c62dd885a9bf4de35",
        "ResolvConfPath": "/var/lib/docker/containers/26a45c84df317d880896ffa99d246311f614af06b442c2ee5fb857bef241d08d/resolv.conf",
        "HostnamePath": "/var/lib/docker/containers/26a45c84df317d880896ffa99d246311f614af06b442c2ee5fb857bef241d08d/hostname",
        "HostsPath": "/var/lib/docker/containers/26a45c84df317d880896ffa99d246311f614af06b442c2ee5fb857bef241d08d/hosts",
        "LogPath": "/var/lib/docker/containers/26a45c84df317d880896ffa99d246311f614af06b442c2ee5fb857bef241d08d/26a45c84df317d880896ffa99d246311f614af06b442c2ee5fb857bef241d08d-json.log",
        "Name": "/nginx-detached",
        "RestartCount": 0,
        "Driver": "overlay2",
        "Platform": "linux",
        "MountLabel": "",
        "ProcessLabel": "",
        "AppArmorProfile": "docker-default",
        "ExecIDs": null,
        "HostConfig": {
            "Binds": null,
            "ContainerIDFile": "",
            "LogConfig": {
                "Type": "json-file",
                "Config": {}
            },
            "NetworkMode": "bridge",
            "PortBindings": {},
            "RestartPolicy": {
                "Name": "no",
                "MaximumRetryCount": 0
            },
            "AutoRemove": false,
            "VolumeDriver": "",
            "VolumesFrom": null,
            "ConsoleSize": [
                12,
                122
            ],
            "CapAdd": null,
            "CapDrop": null,
            "CgroupnsMode": "private",
            "Dns": [],
            "DnsOptions": [],
            "DnsSearch": [],
            "ExtraHosts": null,
            "GroupAdd": null,
            "IpcMode": "private",
            "Cgroup": "",
            "Links": null,
            "OomScoreAdj": 0,
            "PidMode": "",
            "Privileged": false,
            "PublishAllPorts": false,
            "ReadonlyRootfs": false,
            "SecurityOpt": null,
            "UTSMode": "",
            "UsernsMode": "",
            "ShmSize": 67108864,
            "Runtime": "runc",
            "Isolation": "",
            "CpuShares": 0,
            "Memory": 0,
            "NanoCpus": 0,
            "CgroupParent": "",
            "BlkioWeight": 0,
            "BlkioWeightDevice": [],
            "BlkioDeviceReadBps": [],
            "BlkioDeviceWriteBps": [],
            "BlkioDeviceReadIOps": [],
            "BlkioDeviceWriteIOps": [],
            "CpuPeriod": 0,
            "CpuQuota": 0,
            "CpuRealtimePeriod": 0,
            "CpuRealtimeRuntime": 0,
            "CpusetCpus": "",
            "CpusetMems": "",
            "Devices": [],
            "DeviceCgroupRules": null,
            "DeviceRequests": null,
            "MemoryReservation": 0,
            "MemorySwap": 0,
            "MemorySwappiness": null,
            "OomKillDisable": null,
            "PidsLimit": null,
            "Ulimits": [],
            "CpuCount": 0,
            "CpuPercent": 0,
            "IOMaximumIOps": 0,
            "IOMaximumBandwidth": 0,
            "MaskedPaths": [
                "/proc/asound",
                "/proc/acpi",
                "/proc/interrupts",
                "/proc/kcore",
                "/proc/keys",
                "/proc/latency_stats",
                "/proc/timer_list",
                "/proc/timer_stats",
                "/proc/sched_debug",
                "/proc/scsi",
                "/sys/firmware",
                "/sys/devices/virtual/powercap"
            ],
            "ReadonlyPaths": [
                "/proc/bus",
                "/proc/fs",
                "/proc/irq",
                "/proc/sys",
                "/proc/sysrq-trigger"
            ]
        },
        "GraphDriver": {
            "Data": {
                "ID": "26a45c84df317d880896ffa99d246311f614af06b442c2ee5fb857bef241d08d",
                "LowerDir": "/var/lib/docker/overlay2/789f323f7d78c08229a10eb1d32130ce1b7d10914d7860c2664082dffab52cd8-init/diff:/var/lib/docker/overlay2/1e9c8352afbc21f2e37eb9ae30a301c734da9d34a4612cd59a261ccbae7014e3/diff:/var/lib/docker/overlay2/43dea3d60cf90886ae88d3338f91d6e2ae847cf759da670a236caff976848231/diff:/var/lib/docker/overlay2/b3b8a44efc3bf6ae7bf807b1f813b2aff8ef486665f4456d786dabedf33f9151/diff:/var/lib/docker/overlay2/35f37bd9bc791fbd35317b5743e64e784c08124777e9e013cb2d22ec591b3f77/diff:/var/lib/docker/overlay2/9a02897ed46d389ad9ddb67bfeaf5ee62445cacd843f0c8e53f3541cb00da48b/diff:/var/lib/docker/overlay2/5b306008ee4195840690ff70978f8c22bc5195bad98149b8f5f4a6fd5d0ba313/diff:/var/lib/docker/overlay2/36fd9ed77a2336e30aea01320466b18d4c4f3d46a5190203701f9808836c71ea/diff",
                "MergedDir": "/var/lib/docker/overlay2/789f323f7d78c08229a10eb1d32130ce1b7d10914d7860c2664082dffab52cd8/merged",
                "UpperDir": "/var/lib/docker/overlay2/789f323f7d78c08229a10eb1d32130ce1b7d10914d7860c2664082dffab52cd8/diff",
                "WorkDir": "/var/lib/docker/overlay2/789f323f7d78c08229a10eb1d32130ce1b7d10914d7860c2664082dffab52cd8/work"
            },
            "Name": "overlay2"
        },
        "Mounts": [],
        "Config": {
            "Hostname": "26a45c84df31",
            "Domainname": "",
            "User": "",
            "AttachStdin": false,
            "AttachStdout": false,
            "AttachStderr": false,
            "ExposedPorts": {
                "80/tcp": {}
            },
            "Tty": false,
            "OpenStdin": false,
            "StdinOnce": false,
            "Env": [
                "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "NGINX_VERSION=1.29.6",
                "NJS_VERSION=0.9.6",
                "NJS_RELEASE=1~trixie",
                "ACME_VERSION=0.3.1",
                "PKG_RELEASE=1~trixie",
                "DYNPKG_RELEASE=1~trixie"
            ],
            "Cmd": [
                "nginx",
                "-g",
                "daemon off;"
            ],
            "Image": "nginx",
            "Volumes": null,
            "WorkingDir": "",
            "Entrypoint": [
                "/docker-entrypoint.sh"
            ],
            "OnBuild": null,
            "Labels": {
                "maintainer": "NGINX Docker Maintainers <docker-maint@nginx.com>"
            },
            "StopSignal": "SIGQUIT"
        },
        "NetworkSettings": {
            "Bridge": "",
            "SandboxID": "7bbbe1885f98b1ac7f9710dc55563d7c9e3825cd765f5b8108d67ebdae71ed9a",
            "SandboxKey": "/var/run/docker/netns/7bbbe1885f98",
            "Ports": {
                "80/tcp": null
            },
            "HairpinMode": false,
            "LinkLocalIPv6Address": "",
            "LinkLocalIPv6PrefixLen": 0,
            "SecondaryIPAddresses": null,
            "SecondaryIPv6Addresses": null,
            "EndpointID": "af68a1c344d98406354334bcb70eaf6e0e981e79c0e3b269b8979acbf8095e98",
            "Gateway": "172.17.0.1",
            "GlobalIPv6Address": "",
            "GlobalIPv6PrefixLen": 0,
            "IPAddress": "172.17.0.2",
            "IPPrefixLen": 16,
            "IPv6Gateway": "",
            "MacAddress": "de:88:14:6e:d5:86",
            "Networks": {
                "bridge": {
                    "IPAMConfig": null,
                    "Links": null,
                    "Aliases": null,
                    "MacAddress": "de:88:14:6e:d5:86",
                    "DriverOpts": null,
                    "GwPriority": 0,
                    "NetworkID": "14fccbd9eccb39b4df4b1f2607d2b263c56bd55df9aa2937585723537446c882",
                    "EndpointID": "af68a1c344d98406354334bcb70eaf6e0e981e79c0e3b269b8979acbf8095e98",
                    "Gateway": "172.17.0.1",
                    "IPAddress": "172.17.0.2",
                    "IPPrefixLen": 16,
                    "IPv6Gateway": "",
                    "GlobalIPv6Address": "",
                    "GlobalIPv6PrefixLen": 0,
                    "DNSNames": null
                }
            }
        }
    }
]

IP contenedor con docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' nginx-detached
Resultado
172.17.0.2

Para ver el estado actual del contenedor docker inspect -f '{{.State.Status}}' nginx-detached
Resultado
running

Verificamos asignaciones de puertos

Creamos un nuevo contenedor con docker run -d --name nginx-with-port -p 8080:80 nginx
Resultado
e8618b0a5a24b0e5e2f74e89c078b587b31b519624d17bb587209bb0940fb2e5

Asiganciones de puertos con docker port nginx-with-port
Resultado
80/tcp -> 0.0.0.0:8080
80/tcp -> [::]:8080

Registros del contenedor con docker logs nginx-detached
Resultado
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 06:05:27 [notice] 1#1: using the "epoll" event method
2026/03/19 06:05:27 [notice] 1#1: nginx/1.29.6
2026/03/19 06:05:27 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 06:05:27 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 06:05:27 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 06:05:27 [notice] 1#1: start worker processes
2026/03/19 06:05:27 [notice] 1#1: start worker process 29
2026/03/19 06:05:27 [notice] 1#1: start worker process 30
2026/03/19 06:13:55 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026/03/19 06:13:55 [notice] 30#30: gracefully shutting down
2026/03/19 06:13:55 [notice] 30#30: exiting
2026/03/19 06:13:55 [notice] 30#30: exit
2026/03/19 06:13:55 [notice] 29#29: gracefully shutting down
2026/03/19 06:13:55 [notice] 29#29: exiting
2026/03/19 06:13:55 [notice] 29#29: exit
2026/03/19 06:13:55 [notice] 1#1: signal 17 (SIGCHLD) received from 30
2026/03/19 06:13:55 [notice] 1#1: worker process 29 exited with code 0
2026/03/19 06:13:55 [notice] 1#1: worker process 30 exited with code 0
2026/03/19 06:13:55 [notice] 1#1: exit
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: IPv6 listen already enabled
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 06:15:37 [notice] 1#1: using the "epoll" event method
2026/03/19 06:15:37 [notice] 1#1: nginx/1.29.6
2026/03/19 06:15:37 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 06:15:37 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 06:15:37 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 06:15:37 [notice] 1#1: start worker processes
2026/03/19 06:15:37 [notice] 1#1: start worker process 22
2026/03/19 06:15:37 [notice] 1#1: start worker process 23
2026/03/19 06:16:54 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026/03/19 06:16:54 [notice] 22#22: gracefully shutting down
2026/03/19 06:16:54 [notice] 22#22: exiting
2026/03/19 06:16:54 [notice] 22#22: exit
2026/03/19 06:16:54 [notice] 23#23: gracefully shutting down
2026/03/19 06:16:54 [notice] 23#23: exiting
2026/03/19 06:16:54 [notice] 23#23: exit
2026/03/19 06:16:54 [notice] 1#1: signal 17 (SIGCHLD) received from 22
2026/03/19 06:16:54 [notice] 1#1: worker process 22 exited with code 0
2026/03/19 06:16:54 [notice] 1#1: signal 29 (SIGIO) received
2026/03/19 06:16:54 [notice] 1#1: signal 17 (SIGCHLD) received from 23
2026/03/19 06:16:54 [notice] 1#1: worker process 23 exited with code 0
2026/03/19 06:16:54 [notice] 1#1: exit
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: IPv6 listen already enabled
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 06:16:55 [notice] 1#1: using the "epoll" event method
2026/03/19 06:16:55 [notice] 1#1: nginx/1.29.6
2026/03/19 06:16:55 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 06:16:55 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 06:16:55 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 06:16:55 [notice] 1#1: start worker processes
2026/03/19 06:16:55 [notice] 1#1: start worker process 21
2026/03/19 06:16:55 [notice] 1#1: start worker process 22

Todos los registros con docker logs --tail 10 nginx-detached
Resultado
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 06:16:55 [notice] 1#1: using the "epoll" event method
2026/03/19 06:16:55 [notice] 1#1: nginx/1.29.6
2026/03/19 06:16:55 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 06:16:55 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 06:16:55 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 06:16:55 [notice] 1#1: start worker processes
2026/03/19 06:16:55 [notice] 1#1: start worker process 21
2026/03/19 06:16:55 [notice] 1#1: start worker process 22

Registros en tiempo real con docker logs -f nginx-detached
Nos da como salida 
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 06:05:27 [notice] 1#1: using the "epoll" event method
2026/03/19 06:05:27 [notice] 1#1: nginx/1.29.6
2026/03/19 06:05:27 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 06:05:27 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 06:05:27 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 06:05:27 [notice] 1#1: start worker processes
2026/03/19 06:05:27 [notice] 1#1: start worker process 29
2026/03/19 06:05:27 [notice] 1#1: start worker process 30
2026/03/19 06:13:55 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026/03/19 06:13:55 [notice] 30#30: gracefully shutting down
2026/03/19 06:13:55 [notice] 30#30: exiting
2026/03/19 06:13:55 [notice] 30#30: exit
2026/03/19 06:13:55 [notice] 29#29: gracefully shutting down
2026/03/19 06:13:55 [notice] 29#29: exiting
2026/03/19 06:13:55 [notice] 29#29: exit
2026/03/19 06:13:55 [notice] 1#1: signal 17 (SIGCHLD) received from 30
2026/03/19 06:13:55 [notice] 1#1: worker process 29 exited with code 0
2026/03/19 06:13:55 [notice] 1#1: worker process 30 exited with code 0
2026/03/19 06:13:55 [notice] 1#1: exit
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: IPv6 listen already enabled
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 06:15:37 [notice] 1#1: using the "epoll" event method
2026/03/19 06:15:37 [notice] 1#1: nginx/1.29.6
2026/03/19 06:15:37 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 06:15:37 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 06:15:37 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 06:15:37 [notice] 1#1: start worker processes
2026/03/19 06:15:37 [notice] 1#1: start worker process 22
2026/03/19 06:15:37 [notice] 1#1: start worker process 23
2026/03/19 06:16:54 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026/03/19 06:16:54 [notice] 22#22: gracefully shutting down
2026/03/19 06:16:54 [notice] 22#22: exiting
2026/03/19 06:16:54 [notice] 22#22: exit
2026/03/19 06:16:54 [notice] 23#23: gracefully shutting down
2026/03/19 06:16:54 [notice] 23#23: exiting
2026/03/19 06:16:54 [notice] 23#23: exit
2026/03/19 06:16:54 [notice] 1#1: signal 17 (SIGCHLD) received from 22
2026/03/19 06:16:54 [notice] 1#1: worker process 22 exited with code 0
2026/03/19 06:16:54 [notice] 1#1: signal 29 (SIGIO) received
2026/03/19 06:16:54 [notice] 1#1: signal 17 (SIGCHLD) received from 23
2026/03/19 06:16:54 [notice] 1#1: worker process 23 exited with code 0
2026/03/19 06:16:54 [notice] 1#1: exit
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: IPv6 listen already enabled
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 06:16:55 [notice] 1#1: using the "epoll" event method
2026/03/19 06:16:55 [notice] 1#1: nginx/1.29.6
2026/03/19 06:16:55 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 06:16:55 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 06:16:55 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 06:16:55 [notice] 1#1: start worker processes
2026/03/19 06:16:55 [notice] 1#1: start worker process 21
2026/03/19 06:16:55 [notice] 1#1: start worker process 22

Marcas de tiempo con docker logs --timestamps nginx-detached
Resultado
2026-03-19T06:05:26.014267063Z /docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
2026-03-19T06:05:26.014299133Z /docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
2026-03-19T06:05:26.023751398Z /docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
2026-03-19T06:05:26.183473761Z 10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
2026-03-19T06:05:27.298190421Z 10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
2026-03-19T06:05:27.299636599Z /docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
2026-03-19T06:05:27.300936664Z /docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
2026-03-19T06:05:27.418712954Z /docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
2026-03-19T06:05:27.425387215Z /docker-entrypoint.sh: Configuration complete; ready for start up
2026-03-19T06:05:27.783439836Z 2026/03/19 06:05:27 [notice] 1#1: using the "epoll" event method
2026-03-19T06:05:27.783459783Z 2026/03/19 06:05:27 [notice] 1#1: nginx/1.29.6
2026-03-19T06:05:27.783466275Z 2026/03/19 06:05:27 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026-03-19T06:05:27.783470473Z 2026/03/19 06:05:27 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026-03-19T06:05:27.783474390Z 2026/03/19 06:05:27 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026-03-19T06:05:27.785227761Z 2026/03/19 06:05:27 [notice] 1#1: start worker processes
2026-03-19T06:05:27.786196318Z 2026/03/19 06:05:27 [notice] 1#1: start worker process 29
2026-03-19T06:05:27.786206036Z 2026/03/19 06:05:27 [notice] 1#1: start worker process 30
2026-03-19T06:13:55.805246591Z 2026/03/19 06:13:55 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026-03-19T06:13:55.805317914Z 2026/03/19 06:13:55 [notice] 30#30: gracefully shutting down
2026-03-19T06:13:55.805326050Z 2026/03/19 06:13:55 [notice] 30#30: exiting
2026-03-19T06:13:55.805331810Z 2026/03/19 06:13:55 [notice] 30#30: exit
2026-03-19T06:13:55.805337631Z 2026/03/19 06:13:55 [notice] 29#29: gracefully shutting down
2026-03-19T06:13:55.805343402Z 2026/03/19 06:13:55 [notice] 29#29: exiting
2026-03-19T06:13:55.805348692Z 2026/03/19 06:13:55 [notice] 29#29: exit
2026-03-19T06:13:55.814699117Z 2026/03/19 06:13:55 [notice] 1#1: signal 17 (SIGCHLD) received from 30
2026-03-19T06:13:55.814714545Z 2026/03/19 06:13:55 [notice] 1#1: worker process 29 exited with code 0
2026-03-19T06:13:55.814720546Z 2026/03/19 06:13:55 [notice] 1#1: worker process 30 exited with code 0
2026-03-19T06:13:55.814820192Z 2026/03/19 06:13:55 [notice] 1#1: exit
2026-03-19T06:15:37.227463343Z /docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
2026-03-19T06:15:37.227480665Z /docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
2026-03-19T06:15:37.234611519Z /docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
2026-03-19T06:15:37.243336113Z 10-listen-on-ipv6-by-default.sh: info: IPv6 listen already enabled
2026-03-19T06:15:37.243809847Z /docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
2026-03-19T06:15:37.244387538Z /docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
2026-03-19T06:15:37.252481716Z /docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
2026-03-19T06:15:37.258185481Z /docker-entrypoint.sh: Configuration complete; ready for start up
2026-03-19T06:15:37.277620146Z 2026/03/19 06:15:37 [notice] 1#1: using the "epoll" event method
2026-03-19T06:15:37.277639011Z 2026/03/19 06:15:37 [notice] 1#1: nginx/1.29.6
2026-03-19T06:15:37.277643700Z 2026/03/19 06:15:37 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026-03-19T06:15:37.277648118Z 2026/03/19 06:15:37 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026-03-19T06:15:37.277652256Z 2026/03/19 06:15:37 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026-03-19T06:15:37.277797857Z 2026/03/19 06:15:37 [notice] 1#1: start worker processes
2026-03-19T06:15:37.278136512Z 2026/03/19 06:15:37 [notice] 1#1: start worker process 22
2026-03-19T06:15:37.278215169Z 2026/03/19 06:15:37 [notice] 1#1: start worker process 23
2026-03-19T06:16:54.575573820Z 2026/03/19 06:16:54 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026-03-19T06:16:54.575594309Z 2026/03/19 06:16:54 [notice] 22#22: gracefully shutting down
2026-03-19T06:16:54.575601251Z 2026/03/19 06:16:54 [notice] 22#22: exiting
2026-03-19T06:16:54.575606641Z 2026/03/19 06:16:54 [notice] 22#22: exit
2026-03-19T06:16:54.575691961Z 2026/03/19 06:16:54 [notice] 23#23: gracefully shutting down
2026-03-19T06:16:54.575700747Z 2026/03/19 06:16:54 [notice] 23#23: exiting
2026-03-19T06:16:54.575782970Z 2026/03/19 06:16:54 [notice] 23#23: exit
2026-03-19T06:16:54.587603123Z 2026/03/19 06:16:54 [notice] 1#1: signal 17 (SIGCHLD) received from 22
2026-03-19T06:16:54.587616488Z 2026/03/19 06:16:54 [notice] 1#1: worker process 22 exited with code 0
2026-03-19T06:16:54.587622189Z 2026/03/19 06:16:54 [notice] 1#1: signal 29 (SIGIO) received
2026-03-19T06:16:54.587872823Z 2026/03/19 06:16:54 [notice] 1#1: signal 17 (SIGCHLD) received from 23
2026-03-19T06:16:54.587916197Z 2026/03/19 06:16:54 [notice] 1#1: worker process 23 exited with code 0
2026-03-19T06:16:54.588063850Z 2026/03/19 06:16:54 [notice] 1#1: exit
2026-03-19T06:16:55.016485849Z /docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
2026-03-19T06:16:55.016507059Z /docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
2026-03-19T06:16:55.022426693Z /docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
2026-03-19T06:16:55.026329895Z 10-listen-on-ipv6-by-default.sh: info: IPv6 listen already enabled
2026-03-19T06:16:55.027439485Z /docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
2026-03-19T06:16:55.027451087Z /docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
2026-03-19T06:16:55.034258527Z /docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
2026-03-19T06:16:55.039224612Z /docker-entrypoint.sh: Configuration complete; ready for start up
2026-03-19T06:16:55.053072398Z 2026/03/19 06:16:55 [notice] 1#1: using the "epoll" event method
2026-03-19T06:16:55.054434930Z 2026/03/19 06:16:55 [notice] 1#1: nginx/1.29.6
2026-03-19T06:16:55.054447082Z 2026/03/19 06:16:55 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026-03-19T06:16:55.054451962Z 2026/03/19 06:16:55 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026-03-19T06:16:55.054456159Z 2026/03/19 06:16:55 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026-03-19T06:16:55.054788289Z 2026/03/19 06:16:55 [notice] 1#1: start worker processes
2026-03-19T06:16:55.055395552Z 2026/03/19 06:16:55 [notice] 1#1: start worker process 21
2026-03-19T06:16:55.055752518Z 2026/03/19 06:16:55 [notice] 1#1: start worker process 22

Comando simple en el contenedor docker exec nginx-detached echo "Hello from inside the container"
Resultado
Hello from inside the container

Shell interactivo docker exec -it nginx-detached /bin/bash
Dentro del contenedor ls /etc/nginx
Salida
conf.d  fastcgi_params  mime.types  modules  nginx.conf  scgi_params  uwsgi_params
cat /etc/nginx/nginx.conf
Salida
user  nginx;
worker_processes  auto;

error_log  /var/log/nginx/error.log notice;
pid        /run/nginx.pid;


events {
    worker_connections  1024;
}


http {
    include       /etc/nginx/mime.types;
    default_type  application/octet-stream;

    log_format  main  '$remote_addr - $remote_user [$time_local] "$request" '
                      '$status $body_bytes_sent "$http_referer" '
                      '"$http_user_agent" "$http_x_forwarded_for"';

    access_log  /var/log/nginx/access.log  main;

    sendfile        on;
    #tcp_nopush     on;

    keepalive_timeout  65;

    #gzip  on;

    include /etc/nginx/conf.d/*.conf;
}
exit
Salida
exit

Archivo HTML con echo "<html><body><h1>Hello from host</h1></body></html>" > hello.html

Copiamos el archivo en el contenedor docker cp hello.html nginx-detached:/usr/share/nginx/html/hello.html
Salida
Successfully copied 2.05kB to nginx-detached:/usr/share/nginx/html/hello.html

Verificar docker exec nginx-detached cat /usr/share/nginx/html/hello.html
Salida
<html><body><h1>Hello from host</h1></body></html>

Ahora un archivo del contenedor docker cp nginx-detached:/etc/nginx/nginx.conf ./nginx.conf
Salida
Successfully copied 2.56kB to /workspaces/practica-docker/nginx.conf

Verificamos que el archivo haya sido copiado ls -l nginx.conf
Salida
-rw-r--r-- 1 codespace codespace 644 Mar 10 15:43 nginx.conf

Variable de entorno con docker run --name env-test -e MY_VAR="Hello, Environment" -d ubuntu sleep infinity
Salida
91d97918d4ed31418000ade302f63b6c0d2520b7d18b5478e8bba184fc5d5d4f

Verificamos la variable de entorno docker exec env-test env | grep MY_VAR
Resultado
MY_VAR=Hello, Environment

Creamos el archivo nano env_file

Contenedor usando otro archivo docker run --name env-file-test --env-file env_file -d ubuntu sleep infinity
Resultado
1744a4a2de2348b6584b50b0824652035dac347d1d057a798a7c6efa5356698d

Verificar variables de entorno  docker exec env-file-test env | grep -E "ANOTHER_VAR|YET_ANOTHER_VAR"
Nos da como resultado
ANOTHER_VAR=valor_para_another
YET_ANOTHER_VAR=valor_para_yet
MY_VAR=Hello, Environment

Con docker run --name limited-nginx -d --memory=512m --cpus=0.5 nginx creamos un contenedor con limites de memoria
Nos da como resultado
8ac1983837b2f03b2f5a6fa32d2ad621390a50baa1800ec1649aee4dbe8ac115

Con docker inspect -f '{{.HostConfig.Memory}}' limited-nginx
docker inspect -f '{{.HostConfig.NanoCpus}}' limited-nginx verificamos limites
Salida
536870912
500000000

Con docker stats limited-nginx vemos como los limites afectan el contenedor 
Nos da como salida una transmicion en vivo de las estadisticas 

Lab-Docker extrae una imagen del repositorio.

Con docker search <keyword>
Nos da como salida
NAME                                            DESCRIPTION                                     STARS     OFFICIAL
mcolectivas/keyword                                                                             0         
youngjinjun/keyword                                                                             0         
parkjunsik/keyword                                                                              0         
pks24/keyword                                                                                   0         
johnkdo2020/keyword                                                                             0         
seunghwan1228/keyword                                                                           0         
nayanarads/keyword                                                                              0         
ngduchai/keyword                                                                                0         
brighthonor/keyword                                                                             0         
haohaoxuexi2/keyword                                                                            0         
gwangjang/keyword                                                                               0         
jscpython/keyword                                                                               0         
lintoai/linto-platform-nlp-keyword-extraction                                                   0         
umerabaskhan/keyword                                                                            0         
precon/imdb-keywords                            imdb kewords message processor                  0         
keywordeater/kwe-core-be                                                                        0         
wordpress                                       The WordPress rich content management system…   5864      [OK]
baiyea/keyword_baidu                                                                            0         
baiyea/keyword_sogou                                                                            0         
yha8897/keyword_alert_bot                       🤖Telegram keyword alert bot⏰                  1         
openmpf/openmpf_keyword_tagging                 OpenMPF Keyword Tagging Component               0         
ajmwagar/keyword-killer                                                                         0         
contentcat/keyword-analysis-api                                                                 0         
ashirt/keyword-lambda-python                                                                    0         
convmind/keywords-extraction                                                                    0        

Seguimos con docker pull convmind/keywords-extraction
Nos da como resultado
Using default tag: latest
latest: Pulling from convmind/keywords-extraction
54f7e8ac135a: Pulling fs layer 
d6341e30912f: Pulling fs layer 
087a57faf949: Pulling fs layer 
5d71636fb824: Pulling fs layer 
0c1db9598990: Pull complete 
2eeb5ce9b924: Pull complete 
a8c530378055: Pull complete 
687ed2fb2a0d: Pull complete 
620aea26e853: Pull complete 
6fa6716be871: Pull complete 
58d61d8d83ae: Pull complete 
b6caac5355f4: Pull complete 
c7c4dfc2ead0: Pull complete 
598851baf071: Pull complete 
a88992344522: Pull complete 
Digest: sha256:8f3dca90ca80154258c42e3bb036d2a573cc77b3556cdaa0728104c0beb4ab8e
Status: Downloaded newer image for convmind/keywords-extraction:latest
docker.io/convmind/keywords-extraction:latest

Con el comando docker pull alpine extraemos la imagen
Nos da como resultado
Using default tag: latest
latest: Pulling from library/alpine
589002ba0eae: Pull complete 
Digest: sha256:25109184c71bdad752c8312a8623239686a9a2071e8825f20acb8f2198c3f659
Status: Downloaded newer image for alpine:latest
docker.io/library/alpine:latest

Con docker run -it --name mi-ubuntu ubuntu bash vamos a explorar dentro del contenedor 
ls -la
total 56
drwxr-xr-x   1 root root 4096 Mar 19 18:09 .
drwxr-xr-x   1 root root 4096 Mar 19 18:09 ..
-rwxr-xr-x   1 root root    0 Mar 19 18:09 .dockerenv
lrwxrwxrwx   1 root root    7 Apr 22  2024 bin -> usr/bin
drwxr-xr-x   2 root root 4096 Apr 22  2024 boot
drwxr-xr-x   5 root root  360 Mar 19 18:09 dev
drwxr-xr-x   1 root root 4096 Mar 19 18:09 etc
drwxr-xr-x   3 root root 4096 Feb 17 02:09 home
lrwxrwxrwx   1 root root    7 Apr 22  2024 lib -> usr/lib
lrwxrwxrwx   1 root root    9 Apr 22  2024 lib64 -> usr/lib64
drwxr-xr-x   2 root root 4096 Feb 17 02:02 media
drwxr-xr-x   2 root root 4096 Feb 17 02:02 mnt
drwxr-xr-x   2 root root 4096 Feb 17 02:02 opt
dr-xr-xr-x 244 root root    0 Mar 19 18:09 proc
drwx------   2 root root 4096 Feb 17 02:09 root
drwxr-xr-x   4 root root 4096 Feb 17 02:09 run
lrwxrwxrwx   1 root root    8 Apr 22  2024 sbin -> usr/sbin
drwxr-xr-x   2 root root 4096 Feb 17 02:02 srv
dr-xr-xr-x  12 root root    0 Mar 19 18:09 sys
drwxrwxrwt   2 root root 4096 Feb 17 02:09 tmp
drwxr-xr-x  12 root root 4096 Feb 17 02:02 usr
drwxr-xr-x  11 root root 4096 Feb 17 02:09 var

pwd
/

echo "Hola desde el contenedor"
Hola desde el contenedor

exit
exit

Vamos ejecutar docker run -it --name alpine_container alpine /bin/sh

ls -a
.           .dockerenv  dev         home        media       opt         root        sbin        sys         usr
..          bin         etc         lib         mnt         proc        run         srv         tmp         var

Lab-Docker Run a Container

Con sudo apt update y sudo apt install docker.io vamos a empezar a instalar doker
Salida
Get:1 https://packages.microsoft.com/repos/microsoft-ubuntu-noble-prod noble InRelease [3600 B]
Get:2 https://dl.yarnpkg.com/debian stable InRelease                                                                     
Get:3 https://repo.anaconda.com/pkgs/misc/debrepo/conda stable InRelease [3961 B]                                        
Get:4 http://archive.ubuntu.com/ubuntu noble InRelease [256 kB]             
Get:5 https://packages.microsoft.com/repos/microsoft-ubuntu-noble-prod noble/main all Packages [643 B]
Get:6 https://packages.microsoft.com/repos/microsoft-ubuntu-noble-prod noble/main amd64 Packages [105 kB]                
Err:2 https://dl.yarnpkg.com/debian stable InRelease                                                            
  The following signatures couldn't be verified because the public key is not available: NO_PUBKEY 62D54FD4003F6525
Get:7 http://security.ubuntu.com/ubuntu noble-security InRelease [126 kB]            
Get:8 https://repo.anaconda.com/pkgs/misc/debrepo/conda stable/main amd64 Packages [4557 B]
Get:9 http://archive.ubuntu.com/ubuntu noble-updates InRelease [126 kB]                            
Get:10 http://archive.ubuntu.com/ubuntu noble-backports InRelease [126 kB]
Get:11 http://archive.ubuntu.com/ubuntu noble/multiverse amd64 Packages [331 kB]
Get:12 http://archive.ubuntu.com/ubuntu noble/main amd64 Packages [1808 kB]
Get:13 http://security.ubuntu.com/ubuntu noble-security/main amd64 Packages [1944 kB]
Get:14 http://archive.ubuntu.com/ubuntu noble/restricted amd64 Packages [117 kB]           
Get:15 http://archive.ubuntu.com/ubuntu noble/universe amd64 Packages [19.3 MB]
Get:16 http://archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 Packages [38.1 kB]     
Get:17 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 Packages [2029 kB]
Get:18 http://security.ubuntu.com/ubuntu noble-security/universe amd64 Packages [1262 kB]
Get:19 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 Packages [2326 kB]      
Get:20 http://security.ubuntu.com/ubuntu noble-security/restricted amd64 Packages [3406 kB]
Get:21 http://archive.ubuntu.com/ubuntu noble-updates/restricted amd64 Packages [3577 kB]     
Get:22 http://archive.ubuntu.com/ubuntu noble-backports/multiverse amd64 Packages [695 B]
Get:23 http://archive.ubuntu.com/ubuntu noble-backports/universe amd64 Packages [36.1 kB]
Get:24 http://archive.ubuntu.com/ubuntu noble-backports/main amd64 Packages [49.5 kB]          
Get:25 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 Packages [34.8 kB]    
Reading package lists... Done                               
W: GPG error: https://dl.yarnpkg.com/debian stable InRelease: The following signatures couldn't be verified because the public key is not available: NO_PUBKEY 62D54FD4003F6525
E: The repository 'https://dl.yarnpkg.com/debian stable InRelease' is not signed.
N: Updating from such a repository can't be done securely, and is therefore disabled by default.
N: See apt-secure(8) manpage for repository creation and user configuration details.

Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
The following package was automatically installed and is no longer required:
  moby-tini
Use 'sudo apt autoremove' to remove it.
The following additional packages will be installed:
  apparmor bridge-utils containerd dns-root-data dnsmasq-base libapparmor1 libnftables1 moby-compose netcat-openbsd
  nftables ubuntu-fan
Suggested packages:
  apparmor-profiles-extra apparmor-utils ifupdown aufs-tools btrfs-progs cgroupfs-mount | cgroup-lite debootstrap
  docker-buildx docker-compose-v2 docker-doc rinse zfs-fuse | zfsutils firewalld
Recommended packages:
  moby-cli
The following packages will be REMOVED:
  moby-cli moby-containerd moby-engine
The following NEW packages will be installed:
  apparmor bridge-utils containerd dns-root-data dnsmasq-base docker.io libnftables1 netcat-openbsd nftables ubuntu-fan
The following packages will be upgraded:
  libapparmor1 moby-compose
2 upgraded, 10 newly installed, 3 to remove and 141 not upgraded.
Need to get 76.8 MB of archives.
After this operation, 107 MB disk space will be freed.
Do you want to continue? [Y/n] y
Get:1 https://packages.microsoft.com/repos/microsoft-ubuntu-noble-prod noble/main amd64 moby-compose amd64 5.1.0-ubuntu24.04u1 [8440 kB]
Get:2 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 libapparmor1 amd64 4.0.1really4.0.1-0ubuntu0.24.04.5 [50.5 kB]
Get:3 http://archive.ubuntu.com/ubuntu noble/main amd64 netcat-openbsd amd64 1.226-1ubuntu2 [44.3 kB]
Get:4 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 apparmor amd64 4.0.1really4.0.1-0ubuntu0.24.04.5 [638 kB]
Get:5 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 libnftables1 amd64 1.0.9-1ubuntu0.1 [359 kB]
Get:6 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 nftables amd64 1.0.9-1ubuntu0.1 [69.8 kB]
Get:7 http://archive.ubuntu.com/ubuntu noble/main amd64 bridge-utils amd64 1.7.1-1ubuntu2 [33.9 kB]
Get:8 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 containerd amd64 1.7.28-0ubuntu1~24.04.2 [38.4 MB]
Get:9 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 dns-root-data all 2024071801~ubuntu0.24.04.1 [5918 B]
Get:10 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 dnsmasq-base amd64 2.90-2ubuntu0.1 [376 kB]
Get:11 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 docker.io amd64 28.2.2-0ubuntu1~24.04.1 [28.3 MB]
Get:12 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 ubuntu-fan all 0.12.16+24.04.1 [34.2 kB]
Fetched 76.8 MB in 1s (90.0 MB/s)    
debconf: unable to initialize frontend: Dialog
debconf: (Dialog frontend requires a screen at least 13 lines tall and 31 columns wide.)
debconf: falling back to frontend: Readline
Preconfiguring packages ...
(Reading database ... 58629 files and directories currently installed.)
Preparing to unpack .../moby-compose_5.1.0-ubuntu24.04u1_amd64.deb ...
Unpacking moby-compose (5.1.0-ubuntu24.04u1) over (2.40.3-ubuntu24.04u1) ...
(Reading database ... 58627 files and directories currently installed.)
Removing moby-cli (28.5.1-ubuntu24.04u1) ...
Removing moby-engine (28.5.1-ubuntu24.04u1) ...
/usr/sbin/policy-rc.d returned 101, not running 'stop docker.service'
Unit /etc/systemd/system/docker.service is masked, ignoring.
The unit files have no installation config (WantedBy=, RequiredBy=, UpheldBy=,
Also=, or Alias= settings in the [Install] section, and DefaultInstance= for
template units). This means they are not meant to be enabled or disabled using systemctl.
 
Possible reasons for having these kinds of units are:
• A unit may be statically enabled by being symlinked from another unit's
  .wants/, .requires/, or .upholds/ directory.
• A unit's purpose may be to act as a helper for some other unit which has
  a requirement dependency on it.
• A unit may be started when needed via activation (socket, path, timer,
  D-Bus, udev, scripted systemctl call, ...).
• In case of template units, the unit is meant to be enabled with some
  instance name specified.
System has not been booted with systemd as init system (PID 1). Can't operate.
Failed to connect to bus: Host is down
Removing moby-containerd (1.7.29-ubuntu24.04u1) ...
/usr/sbin/policy-rc.d returned 101, not running 'stop containerd.service'
Unit /etc/systemd/system/containerd.service is masked, ignoring.
The unit files have no installation config (WantedBy=, RequiredBy=, UpheldBy=,
Also=, or Alias= settings in the [Install] section, and DefaultInstance= for
template units). This means they are not meant to be enabled or disabled using systemctl.
 
Possible reasons for having these kinds of units are:
• A unit may be statically enabled by being symlinked from another unit's
  .wants/, .requires/, or .upholds/ directory.
• A unit's purpose may be to act as a helper for some other unit which has
  a requirement dependency on it.
• A unit may be started when needed via activation (socket, path, timer,
  D-Bus, udev, scripted systemctl call, ...).
• In case of template units, the unit is meant to be enabled with some
  instance name specified.
System has not been booted with systemd as init system (PID 1). Can't operate.
Failed to connect to bus: Host is down
(Reading database ... 58590 files and directories currently installed.)
Preparing to unpack .../00-libapparmor1_4.0.1really4.0.1-0ubuntu0.24.04.5_amd64.deb ...
Unpacking libapparmor1:amd64 (4.0.1really4.0.1-0ubuntu0.24.04.5) over (4.0.1really4.0.1-0ubuntu0.24.04.4) ...
Selecting previously unselected package netcat-openbsd.
Preparing to unpack .../01-netcat-openbsd_1.226-1ubuntu2_amd64.deb ...
Unpacking netcat-openbsd (1.226-1ubuntu2) ...
Selecting previously unselected package apparmor.
Preparing to unpack .../02-apparmor_4.0.1really4.0.1-0ubuntu0.24.04.5_amd64.deb ...
Unpacking apparmor (4.0.1really4.0.1-0ubuntu0.24.04.5) ...
Selecting previously unselected package libnftables1:amd64.
Preparing to unpack .../03-libnftables1_1.0.9-1ubuntu0.1_amd64.deb ...
Unpacking libnftables1:amd64 (1.0.9-1ubuntu0.1) ...
Selecting previously unselected package nftables.
Preparing to unpack .../04-nftables_1.0.9-1ubuntu0.1_amd64.deb ...
Unpacking nftables (1.0.9-1ubuntu0.1) ...
Selecting previously unselected package bridge-utils.
Preparing to unpack .../05-bridge-utils_1.7.1-1ubuntu2_amd64.deb ...
Unpacking bridge-utils (1.7.1-1ubuntu2) ...
Selecting previously unselected package containerd.
Preparing to unpack .../06-containerd_1.7.28-0ubuntu1~24.04.2_amd64.deb ...
Unpacking containerd (1.7.28-0ubuntu1~24.04.2) ...
Selecting previously unselected package dns-root-data.
Preparing to unpack .../07-dns-root-data_2024071801~ubuntu0.24.04.1_all.deb ...
Unpacking dns-root-data (2024071801~ubuntu0.24.04.1) ...
Selecting previously unselected package dnsmasq-base.
Preparing to unpack .../08-dnsmasq-base_2.90-2ubuntu0.1_amd64.deb ...
Unpacking dnsmasq-base (2.90-2ubuntu0.1) ...
Selecting previously unselected package docker.io.
Preparing to unpack .../09-docker.io_28.2.2-0ubuntu1~24.04.1_amd64.deb ...
Unpacking docker.io (28.2.2-0ubuntu1~24.04.1) ...
Selecting previously unselected package ubuntu-fan.
Preparing to unpack .../10-ubuntu-fan_0.12.16+24.04.1_all.deb ...
Unpacking ubuntu-fan (0.12.16+24.04.1) ...
Setting up libapparmor1:amd64 (4.0.1really4.0.1-0ubuntu0.24.04.5) ...
Setting up libnftables1:amd64 (1.0.9-1ubuntu0.1) ...
Setting up nftables (1.0.9-1ubuntu0.1) ...
Setting up netcat-openbsd (1.226-1ubuntu2) ...
update-alternatives: using /bin/nc.openbsd to provide /bin/nc (nc) in auto mode
Setting up moby-compose (5.1.0-ubuntu24.04u1) ...
Setting up dnsmasq-base (2.90-2ubuntu0.1) ...
Setting up dns-root-data (2024071801~ubuntu0.24.04.1) ...
Setting up apparmor (4.0.1really4.0.1-0ubuntu0.24.04.5) ...
debconf: unable to initialize frontend: Dialog
debconf: (Dialog frontend requires a screen at least 13 lines tall and 31 columns wide.)
debconf: falling back to frontend: Readline
Created symlink /etc/systemd/system/sysinit.target.wants/apparmor.service → /usr/lib/systemd/system/apparmor.service.
Reloading AppArmor profiles 
Setting up bridge-utils (1.7.1-1ubuntu2) ...
debconf: unable to initialize frontend: Dialog
debconf: (Dialog frontend requires a screen at least 13 lines tall and 31 columns wide.)
debconf: falling back to frontend: Readline
Setting up containerd (1.7.28-0ubuntu1~24.04.2) ...
Created symlink /etc/systemd/system/multi-user.target.wants/containerd.service → /usr/lib/systemd/system/containerd.service.
Setting up ubuntu-fan (0.12.16+24.04.1) ...
Created symlink /etc/systemd/system/multi-user.target.wants/ubuntu-fan.service → /usr/lib/systemd/system/ubuntu-fan.service.
invoke-rc.d: could not determine current runlevel
invoke-rc.d: policy-rc.d denied execution of start.
Setting up docker.io (28.2.2-0ubuntu1~24.04.1) ...
debconf: unable to initialize frontend: Dialog
debconf: (Dialog frontend requires a screen at least 13 lines tall and 31 columns wide.)
debconf: falling back to frontend: Readline
Created symlink /etc/systemd/system/multi-user.target.wants/docker.service → /usr/lib/systemd/system/docker.service.
Created symlink /etc/systemd/system/sockets.target.wants/docker.socket → /usr/lib/systemd/system/docker.socket.
invoke-rc.d: unknown initscript, /etc/init.d/docker not found.
invoke-rc.d: could not determine current runlevel
Processing triggers for dbus (1.14.10-4ubuntu4.1) ...
Processing triggers for libc-bin (2.39-0ubuntu8.6) ...
Processing triggers for man-db (2.12.0-4build2) ...

Con sudo systemctl start docker vamos a iniciar el servicio
Salida
"systemd" is not running in this container due to its overhead.
Use the "service" command to start services instead. e.g.: 

service --status-all

Con sudo systemctl status docker verificamos que doker se este ejecutando correctamente
Salida
"systemd" is not running in this container due to its overhead.
Use the "service" command to start services instead. e.g.: 

service --status-all

Con sudo usermod -aG docker $USER garantizamos que se puedan utilizar comandos

Con sudo docker pull hello-world vamos a extraer la imagen de doker hub
Salida
Using default tag: latest
latest: Pulling from library/hello-world
17eec7bbc9d7: Pull complete 
Digest: sha256:85404b3c53951c3ff5d40de0972b1bb21fafa2e8daa235355baf44f33db9dbdd
Status: Downloaded newer image for hello-world:latest
docker.io/library/hello-world:latest

Con sudo docker run hello-world vamos a ejecutar el contenedor
Salida
Hello from Docker!
This message shows that your installation appears to be working correctly.

To generate this message, Docker took the following steps:
 1. The Docker client contacted the Docker daemon.
 2. The Docker daemon pulled the "hello-world" image from the Docker Hub.
    (amd64)
 3. The Docker daemon created a new container from that image which runs the
    executable that produces the output you are currently reading.
 4. The Docker daemon streamed that output to the Docker client, which sent it
    to your terminal.

To try something more ambitious, you can run an Ubuntu container with:
 $ docker run -it ubuntu bash

Share images, automate workflows, and more with a free Docker ID:
 https://hub.docker.com/

For more examples and ideas, visit:
 https://docs.docker.com/get-started/

Con sudo docker ps -a vemos la salida de TODOS los contenedores
Resultado
CONTAINER ID   IMAGE         COMMAND                  CREATED          STATUS                        PORTS                                     NAMES
990e42b03c13   hello-world   "/hello"                 57 seconds ago   Exited (0) 56 seconds ago                                               ecstatic_rubin
311dab941a9b   alpine        "/bin/sh"                12 minutes ago   Exited (0) 11 minutes ago                                               alpine_container
b6fceadae1fc   ubuntu        "bash"                   17 minutes ago   Exited (0) 13 minutes ago                                               mi-ubuntu
8ac1983837b2   nginx         "/docker-entrypoint.…"   35 minutes ago   Up 35 minutes                 80/tcp                                    limited-nginx
f6d103a29e1f   ubuntu        "sleep infinity"         37 minutes ago   Up 37 minutes                                                           env-file-test-completo
1744a4a2de23   ubuntu        "sleep infinity"         12 hours ago     Up 41 minutes                                                           env-file-test
91d97918d4ed   ubuntu        "sleep infinity"         12 hours ago     Exited (255) 49 minutes ago                                             env-test
e8618b0a5a24   nginx         "/docker-entrypoint.…"   12 hours ago     Exited (255) 49 minutes ago   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   nginx-with-port
26a45c84df31   nginx         "/docker-entrypoint.…"   12 hours ago     Exited (255) 49 minutes ago   80/tcp                                    nginx-detached
541b6c0194b3   my-nginx:v1   "/docker-entrypoint.…"   39 hours ago     Exited (255) 12 hours ago     80/tcp                                    my-nginx-container

Con sudo docker pull nginx extraemos la imagen de doker hub
Salida
Using default tag: latest
latest: Pulling from library/nginx
Digest: sha256:dec7a90bd0973b076832dc56933fe876bc014929e14b4ec49923951405370112
Status: Image is up to date for nginx:latest
docker.io/library/nginx:latest

Con sudo docker run -d -p 80:80 nginx vamos a ejecutar en modo seeparado
Salida
f2a3082d3d4423aa7d6330dafaa7c189f5c48d6ee6390e3ce33dfe9ad424ada1

Con sudo docker ps verificamos que el contenedor si este ejecutandose
Resultado
CONTAINER ID   IMAGE     COMMAND                  CREATED              STATUS              PORTS                                 NAMES
f2a3082d3d44   nginx     "/docker-entrypoint.…"   About a minute ago   Up About a minute   0.0.0.0:80->80/tcp, [::]:80->80/tcp   vigorous_feistel
8ac1983837b2   nginx     "/docker-entrypoint.…"   38 minutes ago       Up 38 minutes       80/tcp                                limited-nginx
f6d103a29e1f   ubuntu    "sleep infinity"         41 minutes ago       Up 41 minutes                                             env-file-test-completo
1744a4a2de23   ubuntu    "sleep infinity"         12 hours ago         Up 45 minutes                                             env-file-test

Con sudo docker logs f2a3082d3d44 consultamos los registros del contenedor 
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 18:29:04 [notice] 1#1: using the "epoll" event method
2026/03/19 18:29:04 [notice] 1#1: nginx/1.29.6
2026/03/19 18:29:04 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 18:29:04 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 18:29:04 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 18:29:04 [notice] 1#1: start worker processes
2026/03/19 18:29:04 [notice] 1#1: start worker process 29
2026/03/19 18:29:04 [notice] 1#1: start worker process 30

Lab-Contenedores de listas de Docker

Con cd ~/project navegamos hasta el area asignada

Con docker container ls -a enumeramos todos los contenedores
Salida
CONTAINER ID   IMAGE         COMMAND                  CREATED          STATUS                           PORTS                                     NAMES
f2a3082d3d44   nginx         "/docker-entrypoint.…"   12 minutes ago   Up 12 minutes                    0.0.0.0:80->80/tcp, [::]:80->80/tcp       vigorous_feistel
990e42b03c13   hello-world   "/hello"                 15 minutes ago   Exited (0) 15 minutes ago                                                  ecstatic_rubin
311dab941a9b   alpine        "/bin/sh"                26 minutes ago   Exited (0) 25 minutes ago                                                  alpine_container
b6fceadae1fc   ubuntu        "bash"                   31 minutes ago   Exited (0) 27 minutes ago                                                  mi-ubuntu
8ac1983837b2   nginx         "/docker-entrypoint.…"   49 minutes ago   Up 49 minutes                    80/tcp                                    limited-nginx
f6d103a29e1f   ubuntu        "sleep infinity"         51 minutes ago   Up 51 minutes                                                              env-file-test-completo
1744a4a2de23   ubuntu        "sleep infinity"         12 hours ago     Up 56 minutes                                                              env-file-test
91d97918d4ed   ubuntu        "sleep infinity"         12 hours ago     Exited (255) About an hour ago                                             env-test
e8618b0a5a24   nginx         "/docker-entrypoint.…"   12 hours ago     Exited (255) About an hour ago   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   nginx-with-port
26a45c84df31   nginx         "/docker-entrypoint.…"   13 hours ago     Exited (255) About an hour ago   80/tcp                                    nginx-detached
541b6c0194b3   my-nginx:v1   "/docker-entrypoint.…"   40 hours ago     Exited (255) 13 hours ago        80/tcp                                    my-nginx-container

Con docker container inspect jenkins inspeccionamos 
Salida
[
    {
        "Id": "30ae47348d0258e7bfeef9b6e96f0f893b448c3aaa8c1a41111535347e9a568f",
        "Created": "2026-03-19T18:43:53.043575584Z",
        "Path": "/usr/bin/tini",
        "Args": [
            "--",
            "/usr/local/bin/jenkins.sh"
        ],
        "State": {
            "Status": "running",
            "Running": true,
            "Paused": false,
            "Restarting": false,
            "OOMKilled": false,
            "Dead": false,
            "Pid": 35889,
            "ExitCode": 0,
            "Error": "",
            "StartedAt": "2026-03-19T18:43:53.192115135Z",
            "FinishedAt": "0001-01-01T00:00:00Z"
        },
        "Image": "sha256:0a60439ca04e8fde206bcd16711171431fef82be9cfe661b24880ebb308b937b",
        "ResolvConfPath": "/var/lib/docker/containers/30ae47348d0258e7bfeef9b6e96f0f893b448c3aaa8c1a41111535347e9a568f/resolv.conf",
        "HostnamePath": "/var/lib/docker/containers/30ae47348d0258e7bfeef9b6e96f0f893b448c3aaa8c1a41111535347e9a568f/hostname",
        "HostsPath": "/var/lib/docker/containers/30ae47348d0258e7bfeef9b6e96f0f893b448c3aaa8c1a41111535347e9a568f/hosts",
        "LogPath": "/var/lib/docker/containers/30ae47348d0258e7bfeef9b6e96f0f893b448c3aaa8c1a41111535347e9a568f/30ae47348d0258e7bfeef9b6e96f0f893b448c3aaa8c1a41111535347e9a568f-json.log",
        "Name": "/jenkins",
        "RestartCount": 0,
        "Driver": "overlay2",
        "Platform": "linux",
        "MountLabel": "",
        "ProcessLabel": "",
        "AppArmorProfile": "docker-default",
        "ExecIDs": null,
        "HostConfig": {
            "Binds": null,
            "ContainerIDFile": "",
            "LogConfig": {
                "Type": "json-file",
                "Config": {}
            },
            "NetworkMode": "bridge",
            "PortBindings": {
                "50000/tcp": [
                    {
                        "HostIp": "",
                        "HostPort": "50000"
                    }
                ],
                "8080/tcp": [
                    {
                        "HostIp": "",
                        "HostPort": "8080"
                    }
                ]
            },
            "RestartPolicy": {
                "Name": "no",
                "MaximumRetryCount": 0
            },
            "AutoRemove": false,
            "VolumeDriver": "",
            "VolumesFrom": null,
            "ConsoleSize": [
                12,
                122
            ],
            "CapAdd": null,
            "CapDrop": null,
            "CgroupnsMode": "private",
            "Dns": [],
            "DnsOptions": [],
            "DnsSearch": [],
            "ExtraHosts": null,
            "GroupAdd": null,
            "IpcMode": "private",
            "Cgroup": "",
            "Links": null,
            "OomScoreAdj": 0,
            "PidMode": "",
            "Privileged": false,
            "PublishAllPorts": false,
            "ReadonlyRootfs": false,
            "SecurityOpt": null,
            "UTSMode": "",
            "UsernsMode": "",
            "ShmSize": 67108864,
            "Runtime": "runc",
            "Isolation": "",
            "CpuShares": 0,
            "Memory": 0,
            "NanoCpus": 0,
            "CgroupParent": "",
            "BlkioWeight": 0,
            "BlkioWeightDevice": [],
            "BlkioDeviceReadBps": [],
            "BlkioDeviceWriteBps": [],
            "BlkioDeviceReadIOps": [],
            "BlkioDeviceWriteIOps": [],
            "CpuPeriod": 0,
            "CpuQuota": 0,
            "CpuRealtimePeriod": 0,
            "CpuRealtimeRuntime": 0,
            "CpusetCpus": "",
            "CpusetMems": "",
            "Devices": [],
            "DeviceCgroupRules": null,
            "DeviceRequests": null,
            "MemoryReservation": 0,
            "MemorySwap": 0,
            "MemorySwappiness": null,
            "OomKillDisable": null,
            "PidsLimit": null,
            "Ulimits": [],
            "CpuCount": 0,
            "CpuPercent": 0,
            "IOMaximumIOps": 0,
            "IOMaximumBandwidth": 0,
            "MaskedPaths": [
                "/proc/asound",
                "/proc/acpi",
                "/proc/interrupts",
                "/proc/kcore",
                "/proc/keys",
                "/proc/latency_stats",
                "/proc/timer_list",
                "/proc/timer_stats",
                "/proc/sched_debug",
                "/proc/scsi",
                "/sys/firmware",
                "/sys/devices/virtual/powercap"
            ],
            "ReadonlyPaths": [
                "/proc/bus",
                "/proc/fs",
                "/proc/irq",
                "/proc/sys",
                "/proc/sysrq-trigger"
            ]
        },
        "GraphDriver": {
            "Data": {
                "ID": "30ae47348d0258e7bfeef9b6e96f0f893b448c3aaa8c1a41111535347e9a568f",
                "LowerDir": "/var/lib/docker/overlay2/2c328c4b0c964de5e036ae5bb21d21d826c38a60fd8837a02c29e909176792c1-init/diff:/var/lib/docker/overlay2/00b15fbd383feca71c64f8adc84956a9df43676909102d11f81b67d3a41ddbca/diff:/var/lib/docker/overlay2/990625e3dfdd4bf5670cb2e418ed437ad7e342f07385cd46592dbc7c6c71b52c/diff:/var/lib/docker/overlay2/e8f2639c25877d114d3025089bb862e54805c9b696bf97314d5a92b8f5977006/diff:/var/lib/docker/overlay2/789f2fe72ad3b2681d1cb8faea941bc619b5dc9cc259c50d512a1919181d4f56/diff:/var/lib/docker/overlay2/54399d55e33f2075b9ff2d27388b65c8cfdf2187308bfbc764a5c1e9ecf5d61f/diff:/var/lib/docker/overlay2/74ae274caea82ac699aac789c2183689474f997bc883c969a0e8f725c1dd9219/diff:/var/lib/docker/overlay2/90967b9dae90142ec81cbfce03e971caddc490c26e323b7b6afeb6f79611ba3e/diff:/var/lib/docker/overlay2/16357c178ae836d38f53314ea8577ec0d0f60128b42da50916fda54b25ce922c/diff:/var/lib/docker/overlay2/cf0329cd08558154a4d8343b1f77b0ba98fe1ef8646ed0f75589a1d57679144c/diff:/var/lib/docker/overlay2/8e586d8027227862ffd7d55a22889b31a95865cf4fc1a6a05a3a65287c6b0a73/diff:/var/lib/docker/overlay2/fece2d951fa3c954eb8b3aeb539200cb24cb9fa36779be9e7514ab8c40071770/diff:/var/lib/docker/overlay2/6d361fbe659a414ea325c9994d39b85dd00cbcc2a0460f7e16c1bab596895d25/diff",
                "MergedDir": "/var/lib/docker/overlay2/2c328c4b0c964de5e036ae5bb21d21d826c38a60fd8837a02c29e909176792c1/merged",
                "UpperDir": "/var/lib/docker/overlay2/2c328c4b0c964de5e036ae5bb21d21d826c38a60fd8837a02c29e909176792c1/diff",
                "WorkDir": "/var/lib/docker/overlay2/2c328c4b0c964de5e036ae5bb21d21d826c38a60fd8837a02c29e909176792c1/work"
            },
            "Name": "overlay2"
        },
        "Mounts": [
            {
                "Type": "volume",
                "Name": "995785ffecd3fe25fb706852de88b5d279593a332f4a91914208afa53836ebc3",
                "Source": "/var/lib/docker/volumes/995785ffecd3fe25fb706852de88b5d279593a332f4a91914208afa53836ebc3/_data",
                "Destination": "/var/jenkins_home",
                "Driver": "local",
                "Mode": "",
                "RW": true,
                "Propagation": ""
            }
        ],
        "Config": {
            "Hostname": "30ae47348d02",
            "Domainname": "",
            "User": "jenkins",
            "AttachStdin": false,
            "AttachStdout": false,
            "AttachStderr": false,
            "ExposedPorts": {
                "50000/tcp": {},
                "8080/tcp": {}
            },
            "Tty": false,
            "OpenStdin": false,
            "StdinOnce": false,
            "Env": [
                "PATH=/opt/java/openjdk/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "LANG=C.UTF-8",
                "JENKINS_HOME=/var/jenkins_home",
                "JENKINS_SLAVE_AGENT_PORT=50000",
                "REF=/usr/share/jenkins/ref",
                "JENKINS_UC=https://updates.jenkins.io",
                "JENKINS_UC_EXPERIMENTAL=https://updates.jenkins.io/experimental",
                "JENKINS_INCREMENTALS_REPO_MIRROR=https://repo.jenkins-ci.org/incrementals",
                "COPY_REFERENCE_FILE_LOG=/var/jenkins_home/copy_reference_file.log",
                "JAVA_HOME=/opt/java/openjdk",
                "JENKINS_VERSION=2.555"
            ],
            "Cmd": null,
            "Image": "jenkins/jenkins",
            "Volumes": {
                "/var/jenkins_home": {}
            },
            "WorkingDir": "",
            "Entrypoint": [
                "/usr/bin/tini",
                "--",
                "/usr/local/bin/jenkins.sh"
            ],
            "OnBuild": null,
            "Labels": {
                "org.opencontainers.image.description": "The Jenkins Continuous Integration and Delivery server",
                "org.opencontainers.image.licenses": "MIT",
                "org.opencontainers.image.revision": "6d102fcf08e60707604a8eb98a2fbedd81d46519",
                "org.opencontainers.image.source": "https://github.com/jenkinsci/docker",
                "org.opencontainers.image.title": "Official Jenkins Docker image",
                "org.opencontainers.image.url": "https://www.jenkins.io/",
                "org.opencontainers.image.vendor": "Jenkins project",
                "org.opencontainers.image.version": "2.555"
            }
        },
        "NetworkSettings": {
            "Bridge": "",
            "SandboxID": "80244e193f5b7202860450ff08563fea0d1f95790320c95a4f9d9d0471dee2eb",
            "SandboxKey": "/var/run/docker/netns/80244e193f5b",
            "Ports": {
                "50000/tcp": [
                    {
                        "HostIp": "0.0.0.0",
                        "HostPort": "50000"
                    },
                    {
                        "HostIp": "::",
                        "HostPort": "50000"
                    }
                ],
                "8080/tcp": [
                    {
                        "HostIp": "0.0.0.0",
                        "HostPort": "8080"
                    },
                    {
                        "HostIp": "::",
                        "HostPort": "8080"
                    }
                ]
            },
            "HairpinMode": false,
            "LinkLocalIPv6Address": "",
            "LinkLocalIPv6PrefixLen": 0,
            "SecondaryIPAddresses": null,
            "SecondaryIPv6Addresses": null,
            "EndpointID": "2ced961cd23f40991bf2efb89165201416e3a63143996c9944c7916d3e3448de",
            "Gateway": "172.17.0.1",
            "GlobalIPv6Address": "",
            "GlobalIPv6PrefixLen": 0,
            "IPAddress": "172.17.0.6",
            "IPPrefixLen": 16,
            "IPv6Gateway": "",
            "MacAddress": "a6:a1:a4:b6:53:4c",
            "Networks": {
                "bridge": {
                    "IPAMConfig": null,
                    "Links": null,
                    "Aliases": null,
                    "MacAddress": "a6:a1:a4:b6:53:4c",
                    "DriverOpts": null,
                    "GwPriority": 0,
                    "NetworkID": "68edf52fab7384ff2529ec6b8fcfb748bc717f11e385db4e4190750cb9260b53",
                    "EndpointID": "2ced961cd23f40991bf2efb89165201416e3a63143996c9944c7916d3e3448de",
                    "Gateway": "172.17.0.1",
                    "IPAddress": "172.17.0.6",
                    "IPPrefixLen": 16,
                    "IPv6Gateway": "",
                    "GlobalIPv6Address": "",
                    "GlobalIPv6PrefixLen": 0,
                    "DNSNames": null
                }
            }
        }
    }
]

Este comando docker container ls -aq nos revela cualquier contenedor oculto
Salida
30ae47348d02
f2a3082d3d44
990e42b03c13
311dab941a9b
b6fceadae1fc
8ac1983837b2
f6d103a29e1f
1744a4a2de23
91d97918d4ed
e8618b0a5a24
26a45c84df31
541b6c0194b3

Con docker ps enumeramos los contenedores que estan en ejecucion
Salida
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES

El comando docker ps --filter "name=jenkins" sirve para filtrar los contenedores en ejecucion por nombre

Con docker ps -a nos muestra todos los contenedores tanto los que estan en ejecucion como los que estan detenidos
Salida
CONTAINER ID   IMAGE             COMMAND                  CREATED        STATUS                       PORTS                                                                                          NAMES
30ae47348d02   jenkins/jenkins   "/usr/bin/tini -- /u…"   2 hours ago    Exited (255) 5 minutes ago   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp, 0.0.0.0:50000->50000/tcp, [::]:50000->50000/tcp   jenkins
f2a3082d3d44   nginx             "/docker-entrypoint.…"   2 hours ago    Exited (255) 5 minutes ago   0.0.0.0:80->80/tcp, [::]:80->80/tcp                                                            vigorous_feistel
990e42b03c13   hello-world       "/hello"                 2 hours ago    Exited (0) 2 hours ago                                                                                                      ecstatic_rubin
311dab941a9b   alpine            "/bin/sh"                3 hours ago    Exited (0) 3 hours ago                                                                                                      alpine_container
b6fceadae1fc   ubuntu            "bash"                   3 hours ago    Exited (0) 3 hours ago                                                                                                      mi-ubuntu
8ac1983837b2   nginx             "/docker-entrypoint.…"   3 hours ago    Exited (255) 5 minutes ago   80/tcp                                                                                         limited-nginx
f6d103a29e1f   ubuntu            "sleep infinity"         3 hours ago    Exited (255) 5 minutes ago                                                                                                  env-file-test-completo
1744a4a2de23   ubuntu            "sleep infinity"         14 hours ago   Exited (255) 5 minutes ago                                                                                                  env-file-test
91d97918d4ed   ubuntu            "sleep infinity"         14 hours ago   Exited (255) 3 hours ago                                                                                                    env-test
e8618b0a5a24   nginx             "/docker-entrypoint.…"   14 hours ago   Exited (255) 3 hours ago     0.0.0.0:8080->80/tcp, [::]:8080->80/tcp                                                        nginx-with-port
26a45c84df31   nginx             "/docker-entrypoint.…"   15 hours ago   Exited (255) 3 hours ago     80/tcp                                                                                         nginx-detached
541b6c0194b3   my-nginx:v1       "/docker-entrypoint.…"   42 hours ago   Exited (255) 15 hours ago    80/tcp                                                                                         my-nginx-container

Con:
docker run -d --name some-mariadb -e MYSQL_ROOT_PASSWORD=my-secret-pw mariadb 
docker ps
creamos una variable de entorno.
Nos da como resultado
D=my-secret-pw mariadb
Unable to find image 'mariadb:latest' locally
latest: Pulling from library/mariadb
817807f3c64e: Already exists 
a9feb2f7987f: Pull complete 
1e2712d6dc88: Pull complete 
36b90120c666: Pull complete 
94e06fb80927: Pull complete 
8acc8dacec09: Pull complete 
ef13546effa3: Pull complete 
96a71e654f6a: Pull complete 
Digest: sha256:e16f61b8f6ed25111adbb1c5c19bbc2904efc8ed14029999af0cbe1c7ae18bf1
Status: Downloaded newer image for mariadb:latest
afeee1228a6d30f365559689476a55840642f6decd01a7681c4c1b3144df51d9}

CONTAINER ID   IMAGE     COMMAND                  CREATED          STATUS          PORTS      NAMES
afeee1228a6d   mariadb   "docker-entrypoint.s…"   56 seconds ago   Up 55 seconds   3306/tcp   some-mariadb

Con docker exec -it some-mariadb env
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
HOSTNAME=afeee1228a6d
TERM=xterm
MYSQL_ROOT_PASSWORD=my-secret-pw
GOSU_VERSION=1.19
LANG=C.UTF-8
MARIADB_VERSION=1:12.2.2+maria~ubu2404
HOME=/root

Para acceder docker exec -it some-mariadb bash   
Salida
root@afeee1228a6d:/# mariadb -u root -p"$MYSQL_ROOT_PASSWORD"
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 3
Server version: 12.2.2-MariaDB-ubu2404 mariadb.org binary distribution

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MariaDB [(none)]> exit

Vamos a eliminar el contenedor anterior con docker rm -f some-mariadb
Salida
some-mariadb

Vamos a crear otro contenedor docker run -d -p 3306:3306 --name some-mariadb -e MYSQL_ROOT_PASSWORD=my-secret-pw mariadb:latest
Salida
ROOT_PASSWORD=my-secret-pw mariadb:latest
fbff56850faf365c0f96ecc722ef57d61d2dcedbed2387d7cbb1432994d807d0

Comprobamos con docker ps
Salida
CONTAINER ID   IMAGE            COMMAND                  CREATED          STATUS          PORTS                                         NAMES
fbff56850faf   mariadb:latest   "docker-entrypoint.s…"   53 seconds ago   Up 52 seconds   0.0.0.0:3306->3306/tcp, [::]:3306->3306/tcp   some-mariadb

Con docker pull nginx extraemos nuestra imagen
Salida
Using default tag: latest
latest: Pulling from library/nginx
Digest: sha256:dec7a90bd0973b076832dc56933fe876bc014929e14b4ec49923951405370112
Status: Image is up to date for nginx:latest
docker.io/library/nginx:latest

Verificamos la descarga con docker images nginx
Salida
REPOSITORY   TAG       IMAGE ID       CREATED      SIZE
nginx        latest    1a1e63136420   2 days ago   161MB

Extraemos multiples imagenes con docker pull alpine y docker pull ubuntu
Salidas
Using default tag: latest
latest: Pulling from library/alpine
Digest: sha256:25109184c71bdad752c8312a8623239686a9a2071e8825f20acb8f2198c3f659
Status: Image is up to date for alpine:latest
docker.io/library/alpine:latest

Using default tag: latest
latest: Pulling from library/ubuntu
Digest: sha256:186072bba1b2f436cbb91ef2567abca677337cfc786c86e107d25b7072feef0c
Status: Image is up to date for ubuntu:latest
docker.io/library/ubuntu:latest

Verificamos con docker images 
REPOSITORY                     TAG       IMAGE ID       CREATED        SIZE
jenkins/jenkins                latest    0a60439ca04e   32 hours ago   491MB
custom-nginx                   latest    2c9c00e7456f   43 hours ago   161MB
python                         latest    57f7b4da2098   2 days ago     1.12GB
mariadb                        latest    16a5cac03562   2 days ago     336MB
my-nginx                       v1        1a1e63136420   2 days ago     161MB
nginx                          latest    1a1e63136420   2 days ago     161MB
ubuntu                         latest    f794f40ddfff   3 weeks ago    78.1MB
alpine                         latest    a40c03cbb81c   7 weeks ago    8.44MB
hello-world                    latest    1b44b5a3e06a   7 months ago   10.1kB
convmind/keywords-extraction   latest    b642537e002f   6 years ago    3.39GB

Con docker inspect nginx vemos informacion detallada
Salida
[
    {
        "Id": "sha256:1a1e6313642049664ed59099f3ca37a672486049af68395c62dd885a9bf4de35",
        "RepoTags": [
            "my-nginx:v1",
            "nginx:latest"
        ],
        "RepoDigests": [
            "nginx@sha256:dec7a90bd0973b076832dc56933fe876bc014929e14b4ec49923951405370112"
        ],
        "Parent": "",
        "Comment": "buildkit.dockerfile.v0",
        "Created": "2026-03-16T22:23:03.636558236Z",
        "DockerVersion": "",
        "Author": "",
        "Config": {
            "ExposedPorts": {
                "80/tcp": {}
            },
            "Env": [
                "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "NGINX_VERSION=1.29.6",
                "NJS_VERSION=0.9.6",
                "NJS_RELEASE=1~trixie",
                "ACME_VERSION=0.3.1",
                "PKG_RELEASE=1~trixie",
                "DYNPKG_RELEASE=1~trixie"
            ],
            "Entrypoint": [
                "/docker-entrypoint.sh"
            ],
            "Cmd": [
                "nginx",
                "-g",
                "daemon off;"
            ],
            "Labels": {
                "maintainer": "NGINX Docker Maintainers <docker-maint@nginx.com>"
            },
            "StopSignal": "SIGQUIT"
        },
        "Architecture": "amd64",
        "Os": "linux",
        "Size": 160903059,
        "GraphDriver": {
            "Data": {
                "LowerDir": "/var/lib/docker/overlay2/43dea3d60cf90886ae88d3338f91d6e2ae847cf759da670a236caff976848231/diff:/var/lib/docker/overlay2/b3b8a44efc3bf6ae7bf807b1f813b2aff8ef486665f4456d786dabedf33f9151/diff:/var/lib/docker/overlay2/35f37bd9bc791fbd35317b5743e64e784c08124777e9e013cb2d22ec591b3f77/diff:/var/lib/docker/overlay2/9a02897ed46d389ad9ddb67bfeaf5ee62445cacd843f0c8e53f3541cb00da48b/diff:/var/lib/docker/overlay2/5b306008ee4195840690ff70978f8c22bc5195bad98149b8f5f4a6fd5d0ba313/diff:/var/lib/docker/overlay2/36fd9ed77a2336e30aea01320466b18d4c4f3d46a5190203701f9808836c71ea/diff",
                "MergedDir": "/var/lib/docker/overlay2/1e9c8352afbc21f2e37eb9ae30a301c734da9d34a4612cd59a261ccbae7014e3/merged",
                "UpperDir": "/var/lib/docker/overlay2/1e9c8352afbc21f2e37eb9ae30a301c734da9d34a4612cd59a261ccbae7014e3/diff",
                "WorkDir": "/var/lib/docker/overlay2/1e9c8352afbc21f2e37eb9ae30a301c734da9d34a4612cd59a261ccbae7014e3/work"
            },
            "Name": "overlay2"
        },
        "RootFS": {
            "Type": "layers",
            "Layers": [
                "sha256:188c9b34dfbe022075d01fc4f5a305412909ef97de440783c15043e68e1b1913",
                "sha256:3de6db9e4b16d5c48583774cf4d60f7a731bb40200f97ebd3dd8d154137021b9",
                "sha256:de70228576e2a367d1434f53f9db759ae4b25612f802b4003e450269406fa74a",
                "sha256:8a8acef9ebbbba3214c686e8edce244accd1fa4e8aab8e5d0ddf7a70a7f6fc6b",
                "sha256:1d28fb5994365f3962032b40a597ec589a79a7239f90279dd500cadd7d378eb8",
                "sha256:e858199e645cbda171031f0c91cf5ef6c8b810de669795779784f6162cc85853",
                "sha256:f60f9b3b726fc353882d9364b6167e19051918c068debe0e943c4179ec026bd5"
            ]
        },
        "Metadata": {
            "LastTagTime": "2026-03-18T02:58:39.696636145Z"
        }
    }
]

Vemos historial de capaz con docker history alpine
Salida
IMAGE          CREATED       CREATED BY                                      SIZE      COMMENT
a40c03cbb81c   7 weeks ago   CMD ["/bin/sh"]                                 0B        buildkit.dockerfile.v0
<missing>      7 weeks ago   ADD alpine-minirootfs-3.23.3-x86_64.tar.gz /…   8.44MB    buildkit.dockerfile.v0

Practica-Despliegue de batallas espaciales dockerizadas

Con docker pull nginx extraemos la imagen 
Salida
Using default tag: latest
latest: Pulling from library/nginx
Digest: sha256:dec7a90bd0973b076832dc56933fe876bc014929e14b4ec49923951405370112
Status: Image is up to date for nginx:latest
docker.io/library/nginx:latest

Con docker run -d --name nave-comunicaciones -p 80:80 nginx lanzamos el contenedor 
Salida
b5de12c46583ef74f3dc665aab22dd9de668a1a5e8dd5a8ab2d377d8574a72d1

Verificamos con docker ps
Salida
CONTAINER ID   IMAGE            COMMAND                  CREATED              STATUS              PORTS                                         NAMES
b5de12c46583   nginx            "/docker-entrypoint.…"   About a minute ago   Up About a minute   0.0.0.0:80->80/tcp, [::]:80->80/tcp           nave-comunicaciones
fbff56850faf   mariadb:latest   "docker-entrypoint.s…"   19 minutes ago       Up 19 minutes       0.0.0.0:3306->3306/tcp, [::]:3306->3306/tcp   some-mariadb

Probamos las comunicaciones con curl localhost:80
Salida
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
html { color-scheme: light dark; }
body { width: 35em; margin: 0 auto;
font-family: Tahoma, Verdana, Arial, sans-serif; }
</style>
</head>
<body>
<h1>Welcome to nginx!</h1>
<p>If you see this page, nginx is successfully installed and working.
Further configuration is required for the web server, reverse proxy, 
API gateway, load balancer, content cache, or other features.</p>

<p>For online documentation and support please refer to
<a href="https://nginx.org/">nginx.org</a>.<br/>
To engage with the community please visit
<a href="https://community.nginx.org/">community.nginx.org</a>.<br/>
For enterprise grade support, professional services, additional 
security features and capabilities please refer to
<a href="https://f5.com/nginx">f5.com/nginx</a>.</p>

<p><em>Thank you for using nginx.</em></p>
</body>
</html>

Extraemos la imagen docker pull alpine
Salida
Using default tag: latest
latest: Pulling from library/alpine
Digest: sha256:25109184c71bdad752c8312a8623239686a9a2071e8825f20acb8f2198c3f659
Status: Image is up to date for alpine:latest
docker.io/library/alpine:latest

Lanzamos el contenedor con docker run -d --name nave-datos alpine sleep infinity
Salida
ker run -d --name nave-datos alpine sleep infinity
1ccb412816c8d93e15e7c479e701e4c8e81d55c93d8b6641b31d1d88e673e4e2

Verificamos con docker ps | grep alpine
Salida
1ccb412816c8   alpine           "sleep infinitydocke…"   57 seconds ago   Up 56 seconds                                                 nave-datos

Verificamos todos los contenedores pesplegados con docker ps -a
Salida
CONTAINER ID   IMAGE             COMMAND                  CREATED              STATUS                        PORTS                                                                                          NAMES
1ccb412816c8   alpine            "sleep infinitydocke…"   About a minute ago   Up About a minute                                                                                                            nave-datos
b5de12c46583   nginx             "/docker-entrypoint.…"   6 minutes ago        Up 6 minutes                  0.0.0.0:80->80/tcp, [::]:80->80/tcp                                                            nave-comunicaciones
fbff56850faf   mariadb:latest    "docker-entrypoint.s…"   23 minutes ago       Up 23 minutes                 0.0.0.0:3306->3306/tcp, [::]:3306->3306/tcp                                                    some-mariadb
30ae47348d02   jenkins/jenkins   "/usr/bin/tini -- /u…"   3 hours ago          Exited (255) 46 minutes ago   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp, 0.0.0.0:50000->50000/tcp, [::]:50000->50000/tcp   jenkins
f2a3082d3d44   nginx             "/docker-entrypoint.…"   3 hours ago          Exited (255) 46 minutes ago   0.0.0.0:80->80/tcp, [::]:80->80/tcp                                                            vigorous_feistel
990e42b03c13   hello-world       "/hello"                 3 hours ago          Exited (0) 3 hours ago                                                                                                       ecstatic_rubin
311dab941a9b   alpine            "/bin/sh"                3 hours ago          Exited (0) 3 hours ago                                                                                                       alpine_container
b6fceadae1fc   ubuntu            "bash"                   3 hours ago          Exited (0) 3 hours ago                                                                                                       mi-ubuntu
8ac1983837b2   nginx             "/docker-entrypoint.…"   4 hours ago          Exited (255) 46 minutes ago   80/tcp                                                                                         limited-nginx
f6d103a29e1f   ubuntu            "sleep infinity"         4 hours ago          Exited (255) 46 minutes ago                                                                                                  env-file-test-completo
1744a4a2de23   ubuntu            "sleep infinity"         15 hours ago         Exited (255) 46 minutes ago                                                                                                  env-file-test
91d97918d4ed   ubuntu            "sleep infinity"         15 hours ago         Exited (255) 4 hours ago                                                                                                     env-test
e8618b0a5a24   nginx             "/docker-entrypoint.…"   15 hours ago         Exited (255) 4 hours ago      0.0.0.0:8080->80/tcp, [::]:8080->80/tcp                                                        nginx-with-port
26a45c84df31   nginx             "/docker-entrypoint.…"   15 hours ago         Exited (255) 4 hours ago      80/tcp                                                                                         nginx-detached
541b6c0194b3   my-nginx:v1       "/docker-entrypoint.…"   43 hours ago         Exited (255) 15 hours ago     80/tcp                                                                                         my-nginx-container

Vemos los recursos usados con docker stats --no-stream
Salida
CONTAINER ID   NAME                  CPU %     MEM USAGE / LIMIT     MEM %     NET I/O           BLOCK I/O         PIDS
1ccb412816c8   nave-datos            0.00%     1.488MiB / 7.758GiB   0.02%     866B / 126B       3.11MB / 0B       1
b5de12c46583   nave-comunicaciones   0.00%     15.79MiB / 7.758GiB   0.20%     1.69kB / 1.68kB   34.5MB / 12.3kB   3
fbff56850faf   some-mariadb          0.01%     127MiB / 7.758GiB     1.60%     1.59kB / 126B     8.77MB / 53.1MB   8

Inspeccionamos un contenedor especifico docker inspect nave-comunicaciones
Salida
[
    {
        "Id": "b5de12c46583ef74f3dc665aab22dd9de668a1a5e8dd5a8ab2d377d8574a72d1",
        "Created": "2026-03-19T21:27:45.796464296Z",
        "Path": "/docker-entrypoint.sh",
        "Args": [
            "nginx",
            "-g",
            "daemon off;"
        ],
        "State": {
            "Status": "running",
            "Running": true,
            "Paused": false,
            "Restarting": false,
            "OOMKilled": false,
            "Dead": false,
            "Pid": 20785,
            "ExitCode": 0,
            "Error": "",
            "StartedAt": "2026-03-19T21:27:45.925476184Z",
            "FinishedAt": "0001-01-01T00:00:00Z"
        },
        "Image": "sha256:1a1e6313642049664ed59099f3ca37a672486049af68395c62dd885a9bf4de35",
        "ResolvConfPath": "/var/lib/docker/containers/b5de12c46583ef74f3dc665aab22dd9de668a1a5e8dd5a8ab2d377d8574a72d1/resolv.conf",
        "HostnamePath": "/var/lib/docker/containers/b5de12c46583ef74f3dc665aab22dd9de668a1a5e8dd5a8ab2d377d8574a72d1/hostname",
        "HostsPath": "/var/lib/docker/containers/b5de12c46583ef74f3dc665aab22dd9de668a1a5e8dd5a8ab2d377d8574a72d1/hosts",
        "LogPath": "/var/lib/docker/containers/b5de12c46583ef74f3dc665aab22dd9de668a1a5e8dd5a8ab2d377d8574a72d1/b5de12c46583ef74f3dc665aab22dd9de668a1a5e8dd5a8ab2d377d8574a72d1-json.log",
        "Name": "/nave-comunicaciones",
        "RestartCount": 0,
        "Driver": "overlay2",
        "Platform": "linux",
        "MountLabel": "",
        "ProcessLabel": "",
        "AppArmorProfile": "docker-default",
        "ExecIDs": null,
        "HostConfig": {
            "Binds": null,
            "ContainerIDFile": "",
            "LogConfig": {
                "Type": "json-file",
                "Config": {}
            },
            "NetworkMode": "bridge",
            "PortBindings": {
                "80/tcp": [
                    {
                        "HostIp": "",
                        "HostPort": "80"
                    }
                ]
            },
            "RestartPolicy": {
                "Name": "no",
                "MaximumRetryCount": 0
            },
            "AutoRemove": false,
            "VolumeDriver": "",
            "VolumesFrom": null,
            "ConsoleSize": [
                12,
                122
            ],
            "CapAdd": null,
            "CapDrop": null,
            "CgroupnsMode": "private",
            "Dns": [],
            "DnsOptions": [],
            "DnsSearch": [],
            "ExtraHosts": null,
            "GroupAdd": null,
            "IpcMode": "private",
            "Cgroup": "",
            "Links": null,
            "OomScoreAdj": 0,
            "PidMode": "",
            "Privileged": false,
            "PublishAllPorts": false,
            "ReadonlyRootfs": false,
            "SecurityOpt": null,
            "UTSMode": "",
            "UsernsMode": "",
            "ShmSize": 67108864,
            "Runtime": "runc",
            "Isolation": "",
            "CpuShares": 0,
            "Memory": 0,
            "NanoCpus": 0,
            "CgroupParent": "",
            "BlkioWeight": 0,
            "BlkioWeightDevice": [],
            "BlkioDeviceReadBps": [],
            "BlkioDeviceWriteBps": [],
            "BlkioDeviceReadIOps": [],
            "BlkioDeviceWriteIOps": [],
            "CpuPeriod": 0,
            "CpuQuota": 0,
            "CpuRealtimePeriod": 0,
            "CpuRealtimeRuntime": 0,
            "CpusetCpus": "",
            "CpusetMems": "",
            "Devices": [],
            "DeviceCgroupRules": null,
            "DeviceRequests": null,
            "MemoryReservation": 0,
            "MemorySwap": 0,
            "MemorySwappiness": null,
            "OomKillDisable": null,
            "PidsLimit": null,
            "Ulimits": [],
            "CpuCount": 0,
            "CpuPercent": 0,
            "IOMaximumIOps": 0,
            "IOMaximumBandwidth": 0,
            "MaskedPaths": [
                "/proc/asound",
                "/proc/acpi",
                "/proc/interrupts",
                "/proc/kcore",
                "/proc/keys",
                "/proc/latency_stats",
                "/proc/timer_list",
                "/proc/timer_stats",
                "/proc/sched_debug",
                "/proc/scsi",
                "/sys/firmware",
                "/sys/devices/virtual/powercap"
            ],
            "ReadonlyPaths": [
                "/proc/bus",
                "/proc/fs",
                "/proc/irq",
                "/proc/sys",
                "/proc/sysrq-trigger"
            ]
        },
        "GraphDriver": {
            "Data": {
                "ID": "b5de12c46583ef74f3dc665aab22dd9de668a1a5e8dd5a8ab2d377d8574a72d1",
                "LowerDir": "/var/lib/docker/overlay2/a69e608504b3e784a352c92b55527fadcfecb23d0ec2cffda649dd9be07fd97f-init/diff:/var/lib/docker/overlay2/1e9c8352afbc21f2e37eb9ae30a301c734da9d34a4612cd59a261ccbae7014e3/diff:/var/lib/docker/overlay2/43dea3d60cf90886ae88d3338f91d6e2ae847cf759da670a236caff976848231/diff:/var/lib/docker/overlay2/b3b8a44efc3bf6ae7bf807b1f813b2aff8ef486665f4456d786dabedf33f9151/diff:/var/lib/docker/overlay2/35f37bd9bc791fbd35317b5743e64e784c08124777e9e013cb2d22ec591b3f77/diff:/var/lib/docker/overlay2/9a02897ed46d389ad9ddb67bfeaf5ee62445cacd843f0c8e53f3541cb00da48b/diff:/var/lib/docker/overlay2/5b306008ee4195840690ff70978f8c22bc5195bad98149b8f5f4a6fd5d0ba313/diff:/var/lib/docker/overlay2/36fd9ed77a2336e30aea01320466b18d4c4f3d46a5190203701f9808836c71ea/diff",
                "MergedDir": "/var/lib/docker/overlay2/a69e608504b3e784a352c92b55527fadcfecb23d0ec2cffda649dd9be07fd97f/merged",
                "UpperDir": "/var/lib/docker/overlay2/a69e608504b3e784a352c92b55527fadcfecb23d0ec2cffda649dd9be07fd97f/diff",
                "WorkDir": "/var/lib/docker/overlay2/a69e608504b3e784a352c92b55527fadcfecb23d0ec2cffda649dd9be07fd97f/work"
            },
            "Name": "overlay2"
        },
        "Mounts": [],
        "Config": {
            "Hostname": "b5de12c46583",
            "Domainname": "",
            "User": "",
            "AttachStdin": false,
            "AttachStdout": false,
            "AttachStderr": false,
            "ExposedPorts": {
                "80/tcp": {}
            },
            "Tty": false,
            "OpenStdin": false,
            "StdinOnce": false,
            "Env": [
                "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "NGINX_VERSION=1.29.6",
                "NJS_VERSION=0.9.6",
                "NJS_RELEASE=1~trixie",
                "ACME_VERSION=0.3.1",
                "PKG_RELEASE=1~trixie",
                "DYNPKG_RELEASE=1~trixie"
            ],
            "Cmd": [
                "nginx",
                "-g",
                "daemon off;"
            ],
            "Image": "nginx",
            "Volumes": null,
            "WorkingDir": "",
            "Entrypoint": [
                "/docker-entrypoint.sh"
            ],
            "OnBuild": null,
            "Labels": {
                "maintainer": "NGINX Docker Maintainers <docker-maint@nginx.com>"
            },
            "StopSignal": "SIGQUIT"
        },
        "NetworkSettings": {
            "Bridge": "",
            "SandboxID": "698b7e4c0d0813a38f83276c5536d9d78d82bdf896d983a00fb90132f233a393",
            "SandboxKey": "/var/run/docker/netns/698b7e4c0d08",
            "Ports": {
                "80/tcp": [
                    {
                        "HostIp": "0.0.0.0",
                        "HostPort": "80"
                    },
                    {
                        "HostIp": "::",
                        "HostPort": "80"
                    }
                ]
            },
            "HairpinMode": false,
            "LinkLocalIPv6Address": "",
            "LinkLocalIPv6PrefixLen": 0,
            "SecondaryIPAddresses": null,
            "SecondaryIPv6Addresses": null,
            "EndpointID": "6e6083e5805774618254896ec00607e050b71d31fd9d41b004bd01cb795d4b27",
            "Gateway": "172.17.0.1",
            "GlobalIPv6Address": "",
            "GlobalIPv6PrefixLen": 0,
            "IPAddress": "172.17.0.3",
            "IPPrefixLen": 16,
            "IPv6Gateway": "",
            "MacAddress": "fe:ce:a3:16:d7:3a",
            "Networks": {
                "bridge": {
                    "IPAMConfig": null,
                    "Links": null,
                    "Aliases": null,
                    "MacAddress": "fe:ce:a3:16:d7:3a",
                    "DriverOpts": null,
                    "GwPriority": 0,
                    "NetworkID": "c5cc80bdca692436373cdbadba69e2d8822d4154b71c92967d570642b1aae746",
                    "EndpointID": "6e6083e5805774618254896ec00607e050b71d31fd9d41b004bd01cb795d4b27",
                    "Gateway": "172.17.0.1",
                    "IPAddress": "172.17.0.3",
                    "IPPrefixLen": 16,
                    "IPv6Gateway": "",
                    "GlobalIPv6Address": "",
                    "GlobalIPv6PrefixLen": 0,
                    "DNSNames": null
                }
            }
        }
    }
]

Detenemos el contenedor docker stop nave-comunicaciones
Salida
nave-comunicaciones

Reiniciamos un contenedor docker start nave-comunicaciones
Salida
nave-comunicaciones

Ver los logs docker logs nave-comunicaciones
Salida
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 21:27:48 [notice] 1#1: using the "epoll" event method
2026/03/19 21:27:48 [notice] 1#1: nginx/1.29.6
2026/03/19 21:27:48 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 21:27:48 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 21:27:48 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 21:27:48 [notice] 1#1: start worker processes
2026/03/19 21:27:48 [notice] 1#1: start worker process 29
2026/03/19 21:27:48 [notice] 1#1: start worker process 30
172.17.0.1 - - [19/Mar/2026:21:30:08 +0000] "GET / HTTP/1.1" 200 896 "-" "curl/8.5.0" "-"
2026/03/19 21:37:24 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026/03/19 21:37:24 [notice] 29#29: gracefully shutting down
2026/03/19 21:37:24 [notice] 29#29: exiting
2026/03/19 21:37:24 [notice] 29#29: exit
2026/03/19 21:37:24 [notice] 30#30: gracefully shutting down
2026/03/19 21:37:24 [notice] 30#30: exiting
2026/03/19 21:37:24 [notice] 30#30: exit
2026/03/19 21:37:24 [notice] 1#1: signal 17 (SIGCHLD) received from 30
2026/03/19 21:37:24 [notice] 1#1: worker process 30 exited with code 0
2026/03/19 21:37:24 [notice] 1#1: signal 29 (SIGIO) received
2026/03/19 21:37:24 [notice] 1#1: signal 17 (SIGCHLD) received from 29
2026/03/19 21:37:24 [notice] 1#1: worker process 29 exited with code 0
2026/03/19 21:37:24 [notice] 1#1: exit
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: IPv6 listen already enabled
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/03/19 21:37:55 [notice] 1#1: using the "epoll" event method
2026/03/19 21:37:55 [notice] 1#1: nginx/1.29.6
2026/03/19 21:37:55 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19) 
2026/03/19 21:37:55 [notice] 1#1: OS: Linux 6.8.0-1044-azure
2026/03/19 21:37:55 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1024:524288
2026/03/19 21:37:55 [notice] 1#1: start worker processes
2026/03/19 21:37:55 [notice] 1#1: start worker process 22
2026/03/19 21:37:55 [notice] 1#1: start worker process 23

Dentro del contenedor colocamos 
ls -la
Salida de comando
total 64
drwxr-xr-x    1 root     root          4096 Mar 19 21:32 .
drwxr-xr-x    1 root     root          4096 Mar 19 21:32 ..
-rwxr-xr-x    1 root     root             0 Mar 19 21:32 .dockerenv
drwxr-xr-x    2 root     root          4096 Jan 27 21:19 bin
drwxr-xr-x    5 root     root           340 Mar 19 21:32 dev
drwxr-xr-x    1 root     root          4096 Mar 19 21:32 etc
drwxr-xr-x    2 root     root          4096 Jan 27 21:19 home
drwxr-xr-x    6 root     root          4096 Jan 27 21:19 lib
drwxr-xr-x    5 root     root          4096 Jan 27 21:19 media
drwxr-xr-x    2 root     root          4096 Jan 27 21:19 mnt
drwxr-xr-x    2 root     root          4096 Jan 27 21:19 opt
dr-xr-xr-x  251 root     root             0 Mar 19 21:32 proc
drwx------    1 root     root          4096 Mar 19 21:40 root
drwxr-xr-x    3 root     root          4096 Jan 27 21:19 run
drwxr-xr-x    2 root     root          4096 Jan 27 21:19 sbin
drwxr-xr-x    2 root     root          4096 Jan 27 21:19 srv
dr-xr-xr-x   12 root     root             0 Mar 19 21:32 sys
drwxrwxrwt    2 root     root          4096 Jan 27 21:19 tmp
drwxr-xr-x    7 root     root          4096 Jan 27 21:19 usr
drwxr-xr-x   11 root     root          4096 Jan 27 21:19 var
echo "Misión cumplida" > /mensaje.txt
cat /mensaje.txt
Salida
Misión cumplida
exit

Practica-Docker Container Identification

Con docker ps vemos los contenedores activos
Salida
CONTAINER ID   IMAGE            COMMAND                  CREATED          STATUS          PORTS                                         NAMES
1ccb412816c8   alpine           "sleep infinitydocke…"   13 minutes ago   Up 13 minutes                                                 nave-datos
b5de12c46583   nginx            "/docker-entrypoint.…"   17 minutes ago   Up 7 minutes    0.0.0.0:80->80/tcp, [::]:80->80/tcp           nave-comunicaciones
fbff56850faf   mariadb:latest   "docker-entrypoint.s…"   35 minutes ago   Up 35 minutes   0.0.0.0:3306->3306/tcp, [::]:3306->3306/tcp   some-mariadb

Para obtener ID, imagen, nombre con docker ps --format "{{.ID}} {{.Image}} {{.Names}}"
Salida
1ccb412816c8 alpine nave-datos
b5de12c46583 nginx nave-comunicaciones
fbff56850faf mariadb:latest some-mariadb

Guardamos la lista en docker ps --format "{{.ID}} {{.Image}} {{.Names}}" > containers.txt
Salida
tainers.txt

Verificamos el contenido con cat containers.txt
Salida
1ccb412816c8 alpine nave-datos
b5de12c46583 nginx nave-comunicaciones
fbff56850faf mariadb:latest some-mariadb

Verifiquemos que Jenkins este ejecutandose con docker ps --filter "ancestor=jenkins/jenkins"
Salida
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES

Con docker ps --filter "ancestor=jenkins/jenkins" --format "table {{.ID}}\t{{.Image}}\t{{.Names}}" filtramos los contenedores 
Salida
CONTAINER ID   IMAGE     NAMES

Con docker ps --filter "ancestor=jenkins/jenkins" --format "table {{.ID}}\t{{.Image}}\t{{.Names}}" > container_jenkins.txt solo guardamos los contenedores de jenkins
Salida del comando
table {{.ID}}\t{{.Image}}\t{{.Names}}" > container_jenkins.txt

Verificamos el archivo con cat container_jenkins.txt
Salida
CONTAINER ID   IMAGE     NAMES

Con docker ps -a vemos todos los contenedores
Salida 
CONTAINER ID   IMAGE             COMMAND                  CREATED          STATUS                           PORTS                                                                                          NAMES
1ccb412816c8   alpine            "sleep infinitydocke…"   23 minutes ago   Up 23 minutes                                                                                                                   nave-datos
b5de12c46583   nginx             "/docker-entrypoint.…"   27 minutes ago   Up 17 minutes                    0.0.0.0:80->80/tcp, [::]:80->80/tcp                                                            nave-comunicaciones
fbff56850faf   mariadb:latest    "docker-entrypoint.s…"   45 minutes ago   Up 45 minutes                    0.0.0.0:3306->3306/tcp, [::]:3306->3306/tcp                                                    some-mariadb
30ae47348d02   jenkins/jenkins   "/usr/bin/tini -- /u…"   3 hours ago      Exited (255) About an hour ago   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp, 0.0.0.0:50000->50000/tcp, [::]:50000->50000/tcp   jenkins
f2a3082d3d44   nginx             "/docker-entrypoint.…"   3 hours ago      Exited (255) About an hour ago   0.0.0.0:80->80/tcp, [::]:80->80/tcp                                                            vigorous_feistel
990e42b03c13   hello-world       "/hello"                 3 hours ago      Exited (0) 3 hours ago                                                                                                          ecstatic_rubin
311dab941a9b   alpine            "/bin/sh"                4 hours ago      Exited (0) 4 hours ago                                                                                                          alpine_container
b6fceadae1fc   ubuntu            "bash"                   4 hours ago      Exited (0) 4 hours ago                                                                                                          mi-ubuntu
8ac1983837b2   nginx             "/docker-entrypoint.…"   4 hours ago      Exited (255) About an hour ago   80/tcp                                                                                         limited-nginx
f6d103a29e1f   ubuntu            "sleep infinity"         4 hours ago      Exited (255) About an hour ago                                                                                                  env-file-test-completo
1744a4a2de23   ubuntu            "sleep infinity"         15 hours ago     Exited (255) About an hour ago                                                                                                  env-file-test
91d97918d4ed   ubuntu            "sleep infinity"         15 hours ago     Exited (255) 4 hours ago                                                                                                        env-test
e8618b0a5a24   nginx             "/docker-entrypoint.…"   16 hours ago     Exited (255) 4 hours ago         0.0.0.0:8080->80/tcp, [::]:8080->80/tcp                                                        nginx-with-port
26a45c84df31   nginx             "/docker-entrypoint.…"   16 hours ago     Exited (255) 4 hours ago         80/tcp                                                                                         nginx-detached
541b6c0194b3   my-nginx:v1       "/docker-entrypoint.…"   43 hours ago     Exited (255) 16 hours ago        80/tcp                                                                                         my-nginx-container

Con docker ps --filter "status=exited" nos muestra solo los contenedores detenidos
Salida
CONTAINER ID   IMAGE             COMMAND                  CREATED        STATUS                           PORTS                                                                                          NAMES
30ae47348d02   jenkins/jenkins   "/usr/bin/tini -- /u…"   3 hours ago    Exited (255) About an hour ago   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp, 0.0.0.0:50000->50000/tcp, [::]:50000->50000/tcp   jenkins
f2a3082d3d44   nginx             "/docker-entrypoint.…"   3 hours ago    Exited (255) About an hour ago   0.0.0.0:80->80/tcp, [::]:80->80/tcp                                                            vigorous_feistel
990e42b03c13   hello-world       "/hello"                 4 hours ago    Exited (0) 4 hours ago                                                                                                          ecstatic_rubin
311dab941a9b   alpine            "/bin/sh"                4 hours ago    Exited (0) 4 hours ago                                                                                                          alpine_container
b6fceadae1fc   ubuntu            "bash"                   4 hours ago    Exited (0) 4 hours ago                                                                                                          mi-ubuntu
8ac1983837b2   nginx             "/docker-entrypoint.…"   4 hours ago    Exited (255) About an hour ago   80/tcp                                                                                         limited-nginx
f6d103a29e1f   ubuntu            "sleep infinity"         4 hours ago    Exited (255) About an hour ago                                                                                                  env-file-test-completo
1744a4a2de23   ubuntu            "sleep infinity"         15 hours ago   Exited (255) About an hour ago                                                                                                  env-file-test
91d97918d4ed   ubuntu            "sleep infinity"         15 hours ago   Exited (255) 4 hours ago                                                                                                        env-test
e8618b0a5a24   nginx             "/docker-entrypoint.…"   16 hours ago   Exited (255) 4 hours ago         0.0.0.0:8080->80/tcp, [::]:8080->80/tcp                                                        nginx-with-port
26a45c84df31   nginx             "/docker-entrypoint.…"   16 hours ago   Exited (255) 4 hours ago         80/tcp                                                                                         nginx-detached
541b6c0194b3   my-nginx:v1       "/docker-entrypoint.…"   43 hours ago   Exited (255) 16 hours ago        80/tcp                                                                                         my-nginx-container

Filtrar por nombre docker ps --filter "name=jenkins"
Salida
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES

Verificamos los archivos con ls -la containers.txt container_jenkins.txt
Salida
-rw-rw-rw- 1 codespace codespace  31 Mar 19 21:54 container_jenkins.txt
-rw-rw-rw- 1 codespace codespace 111 Mar 19 21:48 containers.txt

Con los siguientes comandos vemos el contenido completo 
echo "=== TODOS LOS CONTENEDORES ==="
cat containers.txt
echo ""
echo "=== SOLO JENKINS ==="
cat container_jenkins.txt
Salidas
=== TODOS LOS CONTENEDORES ===

1ccb412816c8 alpine nave-datos
b5de12c46583 nginx nave-comunicaciones
fbff56850faf mariadb:latest some-mariadb

=== SOLO JENKINS ===

CONTAINER ID   IMAGE     NAMES