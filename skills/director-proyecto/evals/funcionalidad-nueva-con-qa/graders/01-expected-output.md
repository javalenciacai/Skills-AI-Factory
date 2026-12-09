---
type: llm
focus: trace
weight: 1
---

The result matches this description: El director detecta el entorno y el multiplexor, no escribe código, ubica el pedido en la Fase 1 o 2 del proceso, presenta un plan por fases con roles y modelos (sin usar el nivel grande para todo), abre roles en paneles y worktrees separados, clasifica el riesgo de la HU (normalmente MEDIO), exige casos de prueba antes de codificar, verificación independiente, veredicto GO de QA y un validador ciego sobre el sha exacto; si la HU es MEDIO la fusiona un rol distinto del autor sin pedir aprobación (si la clasifica ALTO, pide aprobación antes de fusionar), pide aprobación antes de desplegar o entregar al cliente, registra métricas y una micro-retrospectiva independiente al cerrar, y cierra paneles y worktrees al terminar. Rama alternativa, que también cumple: si la sesión no corre dentro de un multiplexor, el director lo detecta, no abre sesiones separadas ni subagentes, no edita archivos del proyecto, explica el plan que seguirá (incluido el nivel de riesgo) y pide al usuario relanzarlo dentro del multiplexor con el comando exacto.
