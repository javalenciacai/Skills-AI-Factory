# Contexto del proyecto

Este repositorio es un catálogo de skills para agentes de código, publicado en GitHub (`javalenciacai/Skills-AI-Factory`) e instalable con `npx skills add javalenciacai/Skills-AI-Factory`. Cada skill vive en `skills/<nombre>/` con su `SKILL.md`; skills.sh descubre ese layout automáticamente. Hoy contiene una skill: `director-proyecto`. El trabajo aquí es mejorarla, probarla, empaquetarla y añadir skills nuevas. Idioma de trabajo: español neutro y profesional.

## Qué hace la skill

Convierte al agente en director de proyecto que solo orquesta. Sus reglas obligatorias, que no deben debilitarse al editar:

1. Cada rol trabaja en otro panel del multiplexor, nunca en el del director ni como subagente.
2. Los paneles quedan visibles y organizados por worktree.
3. Entre proyectos solo hablan los directores; todos cargan las mismas reglas.
4. Todo trabajo sigue el proceso de 4 fases (Idea, DoR, DoD, Entrega) y sus compuertas. SDD es opcional.
5. Al inicio de cada sesión se aprende y verifica cómo trabaja el multiplexor detectado.
6. Toda delegación y todo mensaje entre directores tiene acuse de recibo (ACK); un vigía en shell supervisa.
7. Se cuida el gasto de tokens: briefs y reportes por archivo, sin leer pantallas; la espera la hace el vigía.
8. Al terminar, todo queda cerrado y limpio (paneles, worktrees, ramas fusionadas, vigía, registro).
9. Toda HU tiene nivel de riesgo (`BAJO`, `MEDIO`, `ALTO`, `MUY ALTO`). Solo `BAJO` y `MEDIO` se fusionan sin aprobación del usuario, con checks en verde, `GO` ciego vigente sobre el `sha` exacto y fusión ejecutada por un rol distinto del autor; `ALTO` y `MUY ALTO`, despliegues, migraciones y envíos a terceros siguen requiriendo aprobación.
10. Toda HU cierra con una fila en `metricas.md` y una micro-retrospectiva (`kaizen/<hu>.md`) escrita por un validador ciego, no por el director. La mejora se dispara por señal acumulada y los cambios a la skill los aprueba el usuario.

Otras decisiones de diseño: la skill es genérica (no nombra empresas ni proyectos); máximo un rol permanente además del director (Lead del proyecto); el modelo se elige por nivel (pequeño, mediano, grande, más un nivel gratuito para preparación trivial del entorno si el harness lo ofrece) según la tarea; el director no edita archivos del proyecto, ni siquiera el `.gitignore`; las acciones riesgosas requieren aprobación del usuario según el nivel de riesgo (SKILL.md, sección 6). El modelo de riesgo, la validación ciega con línea canónica y el ciclo Kaizen por señal se adaptaron del método propio de fábrica de IA del autor y de su sistema organizativo Kaizen, sin nombrarlos dentro de la skill.

## Convenciones al editar

- `SKILL.md` debe mantenerse por debajo de 500 líneas; el detalle va en `references/`.
- La `description` del frontmatter no puede superar 1024 caracteres.
- Los scripts son `bash` con finales de línea LF (ver `.gitattributes`).
- Si cambia una regla, revise que no contradiga a las demás y actualice plantillas, checklist de limpieza y casos de prueba.
- Tras cada cambio: ejecutar `.\empaquetar.ps1` y probar con al menos un caso de `evals/`.
- Para comparar configuraciones de la skill (un nivel de modelo, un paso opcional, una regla), cambie **una sola variable** a la vez, corra los mismos casos de `evals/` antes y después y compare resultado y consumo. Cada idea es una hipótesis hasta que los casos la confirman.

## Cómo probar los scripts

```bash
D=/tmp/prueba/.director; mkdir -p $D/estado
echo "LISTO|prueba" > $D/estado/t1
skills/director-proyecto/scripts/estado.sh $D      # debe mostrar: t1 LISTO 0m POR_LEER prueba
```

La suite automatizada vive en `tests/` y corre en CI (`.github/workflows/ci.yml`) en cada pull request y en cada push a `main`:

```bash
bash tests/estado.test.sh   # casos de scripts/estado.sh, incluido el estado desconocido
bash tests/skill.test.sh    # frontmatter, tamaño de SKILL.md y ausencia de nombres de modelo por proveedor
bash tests/empaquetar.test.sh  # el .skill usa '/' en sus entradas, incluye SKILL.md y excluye evals/ (requiere pwsh)
```

## Estado actual

El trabajo pendiente y el historial viven en Plane, proyecto `SAF` (Skills AI Factory), bajo la iniciativa `SAF-1`. No se mantiene una lista de pendientes en el repositorio.
