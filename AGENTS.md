# Ceiba Linux: laboratorio de Kirito

Desarrollar un sistema original de GPS y video que funcione en Linux. El gateway MDVR esta pendiente.

- Ejecutar `npm run check` y `npm test` antes de entregar cambios.
- El codigo se comparte en la rama `lab/ceiba-linux` de `carlitos022/ceibaii`. No modificar otras ramas sin una tarea expresa.
- Registrar hechos, hipotesis, evidencia y limitaciones por separado.
- Analizar unicamente copias autorizadas. No ejecutar muestras ni cambiar servidores o unidades operativas.
- Mantener muestras, resultados privados, credenciales, licencias, grabaciones e historicos GPS fuera de Git.
- La carpeta local `evidence/` y los resultados no se sincronizan automaticamente con la nube.
- La prueba de salud valida el arranque; la compatibilidad MDVR requiere pruebas con un equipo de banco.
- No trasladar tokens de ChatGPT, Codex, OpenCode o Muse entre maquinas. Usar el inicio de sesion propio de cada cliente.
- Conservar evidencia antes de cerrar o reiniciar una investigacion REA.

## Ejecucion desde ChatGPT de escritorio o OpenCode en Windows

El codigo activo reside en Linux. Para ejecutar verificaciones desde una shell Windows usar:
`wsl.exe -d CeibaLinuxLab -u ceibalab -- bash -lc 'cd /home/ceibalab/workspace && npm run check && npm test'`.
No interpretar una prueba ejecutada por Node de Windows como validacion de Linux.
En Codex Cloud, ejecutar los comandos directamente en la shell Linux del entorno.
