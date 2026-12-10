# Plantillas

## 1. Brief de delegación

Escriba el brief en `<.director>/briefs/<id>.md` y envíe al panel (siempre distinto al del director) una sola línea: `Lee <ruta absoluta>/briefs/<id>.md y ejecútalo.` Use siempre la ruta absoluta de `.director`, porque el rol puede estar en otro worktree. Sea específico en archivos y criterios: eso es lo que permite usar modelos más pequeños.

`RECIBIDO`, `EN_CURSO`, `LISTO` y `BLOQUEADO` son palabras literales: se escriben tal cual, nunca se traducen ni se sustituyen por sinónimos. Lo único que varía en el brief es `<id>` en las rutas. Si un rol escribe un estado distinto a estos por error de tipeo, `scripts/estado.sh` lo trata igual que un `ENVIADO` sin acusar (alerta `SIN_ACK`), así que el director igual se entera.

```markdown
# Rol: <rol> — Tarea: <id-corto>

## Tu contrato
<misión, entregables y criterio de terminado del rol, en tres líneas tomadas de roles.md>
Eres un rol, no el director: no cargues la skill de director, no abras paneles, no delegues y no converses con otros roles.

## Acuse y latidos (obligatorio)
Archivo de estado: `<ruta absoluta de .director>/estado/<id>` (una sola línea, se sobrescribe).
1. Antes de cualquier otra cosa, escribe el acuse: `echo "RECIBIDO|<en una frase, qué entendiste que debes hacer>" > <archivo de estado>`
2. Al terminar cada paso de tu plan, deja un latido: `echo "EN_CURSO|paso <n> de <m>: <qué sigue>" > <archivo de estado>`. Plazo máximo sin latido: <N> minutos.
3. Al terminar o bloquearte, primero escribe el reporte y después: `echo "LISTO|<resultado en una frase>" > <archivo de estado>` (o `BLOQUEADO|<motivo>`).

## Objetivo
<una o dos frases: qué debe quedar hecho>

## Contexto mínimo
Lee primero `.director/contexto.md`.
<solo rutas: decisiones previas, archivos relevantes, reportes de otros roles; no pegues contenido>

## Alcance
- Puedes modificar: <archivos o carpetas>
- No toques: <archivos o carpetas>
- Rama / worktree: <nombre>

## Criterios de aceptación
- <criterio verificable 1>
- <criterio verificable 2>

## Restricciones
<estándares del proyecto, tecnologías obligatorias, límites de tiempo o costo>
No fusiones a la rama principal (salvo que este brief te asigne la fusión de un `sha` concreto), no despliegues, no ejecutes migraciones ni envíes nada a terceros: si la tarea lo requiere, detente y repórtalo.
No contactes a otros proyectos, sus directores ni sus roles, ni toques sus paneles, worktrees o archivos: si necesitas algo de otro proyecto, pídelo en tu reporte.

## Reporte
Cuando termines o te bloquees, escribe tu reporte en `<ruta absoluta de .director>/reportes/<id>.md` con el formato de abajo, en 20 líneas como máximo, y marca el estado `LISTO` o `BLOQUEADO`. El director recibe el aviso automáticamente; no escribas nada más y espera.
```

## 2. Reporte de rol

```markdown
# Reporte <id> — <rol> — <modelo>
**Estado**: terminado | bloqueado | parcial
**Resultado**: <qué se hizo, en 2-4 líneas>
**Evidencia**: <pruebas ejecutadas y resultado, archivos cambiados, comandos para verificar>
**Riesgos**: <lo que podría fallar o quedó frágil; si el impacto supera el nivel de riesgo de la HU, dilo aquí>
**Head**: <sha completo del último commit, si hubo cambios>
**Consumo**: <tokens o costo si el harness lo informa; si no, minutos de trabajo>
**Pendientes / preguntas**: <lo que falta o necesita decisión>
**Veredicto** (solo QA y Seguridad): GO | NO-GO sobre `<sha>` — <motivo>
```

## 3. STATUS.md

Existe siempre, en `.director/STATUS.md` (ignorado por git; si el usuario quiere versionarlo, va en la raíz). Para una tarea de un solo rol basta con "Entorno", "Objetivo actual" y "Recursos abiertos"; el resto de secciones se agrega cuando hay varios roles o más de una sesión.

```markdown
# Estado del proyecto

## Entorno
- Multiplexor: <X> — panel del director: <id>
- Comandos: crear `<...>`, enviar `<...>`, leer `<...>`, cerrar `<...>`
- Harness: <...> — niveles: gratuito=<... | no hay>, pequeño=<...>, mediano=<...>, grande=<...>
- Familias de modelo disponibles para validación ciega: <...>
- Fusión autónoma (`BAJO` y `MEDIO`): activa | desactivada por el usuario

## Objetivo actual
<frase> — Terminado cuando: <criterio>

## HUs en curso
| HU | Riesgo | Fase | Paso actual | Compuerta pendiente | Lead time desde | Cycle time desde |
|----|--------|------|-------------|---------------------|-----------------|------------------|

## Tablero
| ID | HU | Fase | Tarea | Rol | Modelo | Depende de | Estado | Panel |
|----|----|------|-------|-----|--------|------------|--------|-------|

## Coordinación con otros proyectos
| Fecha | Dirección | Proyecto | Tipo | Asunto | Estado | Bloquea a |
|-------|-----------|----------|------|--------|--------|-----------|
<!-- dirección: enviada / recibida; tipo: solicitud / respuesta / aviso; estado: enviada sin acuse / acusada / aceptada / en curso / resuelta / rechazada / llevada al usuario -->

## Recursos abiertos (se vacía al cierre)
| Tipo | Identificador | Rol / HU | Abierto | Cerrar cuando |
|------|---------------|----------|---------|---------------|
<!-- tipos: agrupación (pestaña/ventana por worktree), panel, worktree, rama, servidor local, contenedor, ambiente efímero -->

## Esperando aprobación del usuario
- <acción, riesgo, desde cuándo>

## Decisiones
- <fecha> — <decisión> — <quién la tomó>

## Fusiones
| HU | Riesgo | sha fusionado | Validadores (GO) | Quién fusionó | Aprobación del usuario |
|----|--------|---------------|------------------|---------------|------------------------|

## Mejora
- Último ciclo de mejora: <fecha o "ninguno"> — acciones abiertas: <lista o "ninguna">
<!-- las métricas viven en metricas.md y las micro-retrospectivas en kaizen/ -->
```

## 4. Mensaje entre directores

```markdown
# <solicitud | respuesta | aviso> — <asunto corto>
**De**: director de <proyecto-origen>
**Para**: director de <proyecto-destino>
**Fecha**: <AAAA-MM-DD HH:MM>
**En respuesta a**: <archivo del mensaje original, si aplica>

**Qué se necesita / qué se informa**: <2-4 líneas>
**Por qué**: <HU o compuerta afectada en el proyecto origen>
**Fecha requerida**: <cuándo bloquea, si aplica>
**Acuse esperado antes de**: <hora>
**Criterio de aceptación**: <cómo se sabrá que está resuelto>
**Requiere aprobación de usuario**: <sí/no y de cuál proyecto>
```

Solo los directores escriben y leen estos mensajes. Una respuesta indica: aceptada (con fecha estimada), rechazada (con motivo) o llevada al usuario.

Acuse de recibo: al leer un mensaje, el destinatario deja de inmediato en el buzón del remitente un archivo `<fecha-hora>-<origen>-acuse.md` con una línea: `ACUSE de <archivo original> — recibido por director de <proyecto>, respuesta estimada: <cuándo>`. El acuse no es la respuesta.

## 5. Checklist de limpieza al cierre

Lo ejecuta como verificación el panel de limpieza delegado (o el Lead del proyecto, si existe): revisa qué queda abierto y lo reporta. Cerrar paneles, eliminar worktrees y ramas, y detener el vigía lo hace siempre el director, con ese reporte en mano.

```markdown
- [ ] Todas las delegaciones en `LEIDO` (`scripts/estado.sh` no muestra tareas abiertas)
- [ ] Vigía detenido y su panel cerrado
- [ ] Mensajes de otros directores acusados y respondidos
- [ ] Ningún panel efímero queda abierto y las agrupaciones por worktree están eliminadas (comparar con "Recursos abiertos")
- [ ] Ningún proceso de rol corriendo en segundo plano
- [ ] No quedan worktrees de la sesión (`git worktree list` solo muestra el principal y los que el usuario decidió conservar); `git worktree prune` ya ejecutado
- [ ] Ramas locales ya fusionadas eliminadas; ramas sin fusionar reportadas al usuario
- [ ] Servidores locales, contenedores y ambientes efímeros detenidos
- [ ] Cada HU cerrada tiene su fila en `metricas.md` y su archivo en `kaizen/`
- [ ] Temporales y briefs eliminados; `.director/` solo con STATUS.md, contexto.md, metricas.md, kaizen/ y reportes a conservar
- [ ] Tabla "Recursos abiertos" vacía o con justificación por fila
- [ ] Solicitudes entre proyectos respondidas o canceladas; directores involucrados avisados del cierre
- [ ] Registro propio retirado de `~/.directores/registro/` (al terminar la sesión)
- [ ] Panel del Lead del proyecto, listo para que el director lo cierre en cuanto lea este reporte (último paso)
- [ ] Comando de listado del multiplexor (por ejemplo, `orca terminal list`) confirma que no queda nada de la sesión; un identificador muerto que el CLI no logre cerrar se reporta en `STATUS.md`, no se reintenta indefinidamente
```

## 6. Resumen de estado para el usuario

Úselo cuando el usuario pregunte por el avance. Breve, para leer en segundos.

```markdown
**Objetivo**: <frase> — HU <id> en Fase <n>, paso <m> — avance <x de y tareas>

| Panel | Rol | Modelo | Tarea | Estado |
|-------|-----|--------|-------|--------|

**Bloqueos**: <ninguno | lista>
**Otros proyectos**: <solicitudes pendientes enviadas/recibidas | ninguna>
**Necesito su decisión sobre**: <ninguna | lista>
**Siguiente paso**: <qué viene>
```

## 7. Veredicto de validación ciega

Lo escribe el validador ciego en `<.director>/reportes/<id>.md`. Su brief le entrega **solo** el diff del `head` exacto, los criterios de aceptación del brief original y los comandos de los checks; nunca el reporte de razonamiento del autor. La línea 1 es obligatoria y exacta:

```markdown
veredicto: GO|NO-GO · juez: <rol>/<familia> · head: <sha completo>
cierra: <reporte del NO-GO anterior>   ← solo si este veredicto levanta un NO-GO; si no, línea en blanco
**HU**: <id> · **Riesgo**: BAJO | MEDIO | ALTO | MUY ALTO · **Ronda**: <1, 2 o 3>

| # | Criterio | Estado | Evidencia (archivo:línea o comando → resultado) |
|---|----------|--------|--------------------------------------------------|

**Hallazgos bloqueantes**: <ninguno | cada uno con ubicación, impacto y condición para cerrarlo>
**Recomendaciones** (máximo 3): <...>
**Riesgo residual**: <... | sin_hallazgos>
```

Un hallazgo sin evidencia no cuenta. Este `GO` vale solo para el `head` de la línea 1: cualquier commit nuevo lo invalida.

## 8. Micro-retrospectiva (`kaizen/<hu>.md`)

La escribe un validador ciego con la lente `proceso`, nunca el director ni un autor de la HU.

```markdown
# Kaizen <hu> — <fecha>
**Resultado**: sin_hallazgos | con_hallazgos
**Rúbrica** (cumple / falla, con evidencia si falla): pruebas redundantes o tautológicas · desvío del diseño aprobado · briefs que provocaron retrabajo · nivel de modelo adecuado · uso eficiente de herramientas

## Fricción 1 (máximo 2)
- **Evidencia**: <veredicto NO-GO, comando fallido, reporte o archivo:línea>
- **Impacto**: <retrabajo, tiempo, escalación evitable, consumo>
- **Causa raíz probable**: <brief, check faltante, nivel de modelo, regla ambigua, herramienta>
- **Ajuste mínimo propuesto**: <un solo cambio>
- **Cómo medir que no se repita**: <criterio verificable en las 3 HUs siguientes>
```

Si el flujo cerró limpio, basta con `**Resultado**: sin_hallazgos` y la rúbrica: no se rellena por rellenar.

## 9. Métricas (`metricas.md`)

Una fila por HU cerrada. Se agrega, nunca se reescribe; sobrevive a la limpieza. Por eso se escribe al final, después de la micro-retrospectiva: antes de ella, las mismas columnas (salvo Fricciones) van como borrador en `reportes/<hu>-metricas.md`, que es lo que revisa el validador.

```markdown
| Fecha cierre | HU | Riesgo | Delegaciones | Rondas de validación | Roles perdidos o relevados | Escalaciones al usuario | Consumo pequeño / mediano / grande | Lead time | Cycle time | Fricciones |
|--------------|----|--------|--------------|----------------------|----------------------------|-------------------------|------------------------------------|-----------|------------|------------|
```

- **Delegaciones**: archivos en `estado/` de la HU. **Roles perdidos**: delegaciones sin ACK o cerradas y relanzadas.
- **Consumo**: suma de la línea `Consumo` de los reportes, por nivel de modelo; indique la unidad (tokens, costo o minutos).
- **Fricciones**: número de fricciones en `kaizen/<hu>.md` (0 si `sin_hallazgos`).

Con 3 HUs registradas ya hay una línea base; desde ahí, cualquier retroceso se nota en la tabla.
