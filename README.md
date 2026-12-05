# Ceiba Linux — laboratorio CSRS

Base de un servidor original de GPS y video para Linux. Esta rama contiene el laboratorio y herramientas de desarrollo. El protocolo y gateway MDVR siguen pendientes.

```bash
npm run check
npm test
npm start
```

Requiere Node 24.22.1 o superior dentro de la rama 24.x. El servicio escucha en `127.0.0.1:3400`: `/health` devuelve 200 y `/ready` devuelve 503 mientras falta el adaptador MDVR.

## Herramientas

`bash scripts/bootstrap-tools.sh` prepara versiones fijadas de OpenCode 2.4.5, REA 7.0.0, Java 25 y Ghidra 12.2 en Linux x64 y comprueba las descargas. No configura claves ni inicia sesion en proveedores. No necesita Claude Code.

Consulta [el trabajo local y en la nube](docs/CLOUD.md) y [los criterios de aceptacion](docs/acceptance.md).

Esta rama de desarrollo mantiene sus archivos Linux en la raiz; no reemplaza la rama principal ni los servicios existentes. Las muestras y resultados privados permanecen en el laboratorio local y no forman parte del repositorio.
