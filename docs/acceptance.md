# Criterios de aceptación

| Etapa | Evidencia requerida |
|---|---|
| Entorno Linux | Kernel Linux real, Node fijado, Git y herramientas, `npm test` correcto, arranque del servicio y estado de salud |
| Trabajo coordinado | OpenCode asigna un identificador, trabajador correcto reclama, devuelve resultado y OpenCode lo verifica |
| Análisis nativo | REA abre una copia, Ghidra devuelve inventario o función y se cierra la sesión sin alterar el original |
| Backend propio en Linux | Inicio de sesión, permisos por unidad, historial, cola y pruebas con datos ficticios |
| MDVR de banco | Modelo/firmware anotados, registro, GPS, directo con audio, búsqueda/descarga SD y reconexión real |
| Sustitución completa | Todas las funciones necesarias operan con Windows apagado en el banco; piloto reversible y recuperación comprobada |

No usar una comprobación de `/health` como prueba de compatibilidad de Ceiba II o de un MDVR.
