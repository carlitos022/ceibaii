# Arquitectura de trabajo

```mermaid
flowchart TD
  K["Kirito"] --> O["OpenCode: coordinar y verificar"]
  O --> C["Codex: implementación"]
  O --> M1["Muse uno: evidencia y especificaciones"]
  O --> M2["Muse dos: revisión y pruebas"]
  C --> L["Ubuntu: compilar y probar"]
  M1 --> E["Evidencia de copias Windows"]
  M2 --> L
```

El motor final deberá funcionar sin servicios Windows. Durante la investigación, Ceiba II en Cariamanga es la referencia operativa. Una interfaz HTTP a ese servidor puede ayudar a separar componentes, pero no demuestra que el reemplazo MDVR sea nativo ni completo.

El primer servicio de esta carpeta solo verifica el entorno. Las capas previstas son API y permisos, telemetría, gateway por modelo, vídeo, cola de descargas y almacenamiento. Su diseño definitivo depende de la evidencia.
