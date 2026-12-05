# Portatil y Codex Cloud

Repositorio: https://github.com/carlitos022/ceibaii
Rama: lab/ceiba-linux

## Portatil

La carpeta activa es `/home/ceibalab/workspace` de la distribucion WSL `CeibaLinuxLab`. Desde Windows se abre como `\\wsl.localhost\CeibaLinuxLab\home\ceibalab\workspace`.

OpenCode puede abrirse en Windows o Linux. Cada instalacion requiere su propia autenticacion. REA y Ghidra se ejecutan en Linux; el escritorio Windows puede usarlos mediante el servidor MCP registrado con WSL.

## Codex Cloud

Iniciar sesion con la misma cuenta de ChatGPT que en escritorio. En la app elegir **Work in > Cloud > Select environment > Create environment**, o **Settings > Codex Cloud > Environments**.

Crear un entorno personal llamado **Ceiba Linux**, elegir este repositorio y la rama **lab/ceiba-linux**. Si el selector solo toma la rama principal, indicar durante la preparacion que debe cambiar a esta rama. Instalar Node 24.x compatible con package.json y ejecutar:

```bash
bash scripts/bootstrap-tools.sh
bash scripts/verify-linux.sh
```

Revisar el informe y publicar el entorno. La publicacion y una tarea nueva deben comprobarse en la interfaz; este archivo no demuestra que el entorno este publicado.

En una tarea de la nube, usar **Connect via SSH** solo si la app lo ofrece para esa tarea. No asumir una direccion SSH permanente ni un VPS siempre activo.

## Sincronizacion

Antes de trabajar, comprobar `git status` y usar `git pull --ff-only origin lab/ceiba-linux` cuando no existan cambios locales. Guardar cambios en commits de esta rama y enviarlos a GitHub desde un cliente autenticado. Revisar el diff antes de compartirlo.

No editar simultaneamente los mismos archivos en dos equipos. Si hay divergencia, conservar los commits y resolverla expresamente; no usar push forzado.

Las muestras de Ceiba, evidencia privada, sesiones y claves no se copian a la nube. No dar por operativo un gateway MDVR hasta probar registro, GPS, audio/video, SD y reconexion con equipo de banco.
