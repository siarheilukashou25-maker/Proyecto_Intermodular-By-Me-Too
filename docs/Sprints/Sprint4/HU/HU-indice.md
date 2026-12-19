# Historias de Usuario — By Me Too! (aplicación móvil)

> Tarea #243 · Mismo formato que las HU de Desarrollo de Interfaces (descripción, criterios de aceptación, reglas de negocio, especificaciones técnicas y tareas).
> Perfiles: `ActoresHumanosYSistemasExternos.md`. Necesidades de origen: PD-2.2 (NF-XX).
> Las especificaciones técnicas parten de la propuesta de arquitectura de #247 (Flutter + Firebase, MVVM + Repository) y de la estructura actual del código (`controllers`, `models`, `repositories`, `screens`).

## Índice y trazabilidad

| HU | Título | Perfil principal | Necesidades (PD-2.2) | Prioridad en PD-2.2 |
| ----- | ----- | ----- | ----- | :---: |
| [HU-001](HU01.md) | Registro e inicio de sesión | USR-01 | NF-01 | Must |
| [HU-002](HU02.md) | Crear un grupo e invitar a miembros | USR-02 | NF-02 | Must |
| [HU-003](HU03.md) | Listas de la compra compartidas en tiempo real | USR-03 | NF-03, NF-04, NF-05 | Must |
| [HU-004](HU04.md) | Registrar un ticket y asignar los productos | USR-03 | NF-06, NF-07 | Must |
| [HU-005](HU05.md) | Ver el reparto y el saldo de cada miembro | USR-03 | NF-08, NF-09 | Must |
| [HU-006](HU06.md) | Liquidar deudas y cerrar el periodo | USR-03, USR-04 | NF-10, NF-11, NF-12 | Should |
| [HU-007](HU07.md) | Administrar el grupo y sus miembros | USR-04 | NF-02 (ampliada) | Should |
| [HU-008](HU08.md) | Exportar mis datos y eliminar mi cuenta | USR-02 | NF-14 | Should |
| [HU-009](HU09.md) | Suscripción Pro | USR-02, USR-05 | NF-15 | Could |
| [HU-022](HU22.md) | Registrar y consultar mis compras personales | USR-02 | Ampliación del perfil USR-02 (sin NF asignada) | Should (propuesta) |

Las prioridades existentes son las de PD-2.2; la de HU-022 es una propuesta. Las ampliaciones de HU-003/004/005/006/008 se documentan en `CambiosAlcanceSprint4.md`. La priorización MoSCoW definitiva de las HU corresponde a la tarea #241.

## Filtro INVEST

| HU | Independiente | Negociable | Valiosa | Estimable | Pequeña | Testeable |
| ----- | :---: | :---: | :---: | :---: | :---: | :---: |
| HU-001 | ✅ No depende de otras HU | ✅ Métodos de acceso ampliables | ✅ Sin cuenta no hay app | ✅ | ✅ 5 tareas | ✅ RN-02, RN-03 verificables |
| HU-002 | 🔸 Necesita HU-001 para unirse por enlace | ✅ Caducidad y límites ajustables | ✅ | ✅ | ✅ | ✅ |
| HU-003 | 🔸 Necesita un grupo (HU-002) | ✅ | ✅ Resuelve olvidos y duplicados | ✅ | ✅ | ✅ ≤ 2 s medible |
| HU-004 | 🔸 Usa la lista (HU-003), pero se puede probar con productos a mano | ✅ | ✅ | ✅ | ✅ | ✅ |
| HU-005 | 🔸 Necesita tickets (HU-004) | ✅ Regla de céntimos ajustable | ✅ Núcleo del producto | ✅ | ✅ | ✅ Tests unitarios del reparto |
| HU-006 | 🔸 Necesita saldos (HU-005) | ✅ Frecuencias ampliables | ✅ | ✅ | 🔸 Se puede dividir en liquidación y cierre de periodo | ✅ |
| HU-007 | ✅ Solo necesita grupos | ✅ | ✅ | ✅ | ✅ | ✅ Reglas probadas en el emulador |
| HU-008 | ✅ | ✅ Formatos ampliables | ✅ Obligación del RGPD | ✅ | ✅ | ✅ |
| HU-009 | ✅ | ✅ Precio por decidir | ✅ Modelo de negocio | 🔸 Depende de la configuración de las tiendas | ✅ | ✅ Compras de prueba |
| HU-022 | 🔸 Necesita autenticación | ✅ | ✅ Control privado de gastos | ✅ | ✅ | ✅ Aislamiento y total verificables |

✅ cumple · 🔸 cumple con matices (explicados en la celda)

Las dependencias entre HU (la "I" con matices) son naturales en el flujo de la app: no se puede repartir sin tickets. Para reducirlas, cada HU se prueba con repositorios *fake*, que ya existen en el código.

---

## Historias de usuario técnicas — Sprint 4

Estas historias complementan las HU funcionales. Se centran en análisis, diseño, preparación técnica y control de calidad, sin exigir la implementación de toda la lógica de negocio ni cambios en producción durante el Sprint 4.

### Perfiles técnicos internos

| ID | Perfil |
| --- | --- |
| TEC-01 | Analista de software |
| TEC-02 | Arquitecto de software |
| TEC-03 | Programador |
| TEC-04 | Administrador de base de datos |
| TEC-05 | Técnico de seguridad |
| TEC-06 | Técnico de sistemas / DevOps |
| TEC-07 | Técnico de calidad (QA) |

No son roles de autenticación de la aplicación. Una persona puede asumir varios perfiles.

### Índice y trazabilidad de historias técnicas

| HU | Título | Perfil técnico | HU funcionales relacionadas | Prioridad propuesta |
| --- | --- | --- | --- | :---: |
| [HU-010](HU10.md) | Especificación técnica y trazabilidad de requisitos | Analista de software (TEC-01) | HU-001 a HU-009 y HU-022   | Must |
| [HU-011](HU11.md) | Diseño UML de casos de uso | Analista de software (TEC-01) | HU-001 a HU-009 y HU-022   | Must |
| [HU-012](HU12.md) | Diseño y revisión de componentes y arquitectura | Arquitecto de software (TEC-02) | HU-001 a HU-009 y HU-022   | Must |
| [HU-013](HU13.md) | Diseño UML de clases e interfaces | Programador (TEC-03) | HU-001 a HU-009 y HU-022   | Must |
| [HU-014](HU14.md) | Diseño UML de secuencia y comportamiento | Programador (TEC-03) | HU-001 a HU-008 y HU-022   | Must |
| [HU-015](HU15.md) | Diseño documental de Cloud Firestore | Administrador de base de datos (TEC-04) | HU-001 a HU-009 y HU-022   | Must |
| [HU-016](HU16.md) | Diseño de integridad, reparto y sincronización | Programador / administrador de base de datos (TEC-03/04) | HU-002 a HU-007 y HU-022   | Must |
| [HU-017](HU17.md) | Diseño de seguridad y control de acceso | Técnico de seguridad (TEC-05) | HU-001 a HU-009 y HU-022   | Must |
| [HU-018](HU18.md) | Revisión de privacidad, secretos y recuperación | Técnico de seguridad / sistemas (TEC-05/06) | HU-001, HU-007, HU-008, HU-009, HU-022   | Must |
| [HU-019](HU19.md) | Selección, revisión y gestión de dependencias | Programador (TEC-03) | HU-001, HU-002, HU-008, HU-009   | Must |
| [HU-020](HU20.md) | Diseño del entorno local y de pruebas | Técnico de sistemas / DevOps (TEC-06) | Transversal a HU-001 a HU-009 y HU-022   | Must |
| [HU-021](HU21.md) | Plan de calidad, pruebas y revisión de diseño | Técnico de calidad (TEC-07) | HU-001 a HU-009 y HU-022   | Must |

Las prioridades son propuestas para el diseño del Sprint 4; las prioridades funcionales de PD-2.2 permanecen sin cambios.

### Filtro INVEST de las historias técnicas

| HU | Independiente | Negociable | Valiosa | Estimable | Pequeña | Testeable |
| --- | --- | --- | --- | --- | --- | --- |
| HU-010 | Sí | Sí | Trazabilidad | Sí | Sí | Matriz revisada |
| HU-011 | Parcial: HU-010 | Sí | Alcance funcional | Sí | Sí | Diagramas y fichas |
| HU-012 | Parcial: HU-010 | Sí | Arquitectura modular | Sí | Sí | Diagrama y catálogo |
| HU-013 | Parcial: HU-010/012 | Sí | Contratos de código | Sí | Divisible por módulo | UML revisado |
| HU-014 | Parcial: HU-011/012/013 | Sí | Flujos definidos | Sí | Divisible por proceso | Secuencias y estados |
| HU-015 | Parcial: HU-010/012 | Sí | Persistencia coherente | Sí | Divisible por colección | Diccionario e índices |
| HU-016 | Parcial: HU-013/015 | Sí | Integridad | Sí | Divisible por regla | Invariantes verificables |
| HU-017 | Parcial: HU-015/016 | Sí | Seguridad | Sí | Divisible por colección | Matriz y casos de prueba |
| HU-018 | Parcial: HU-015/017 | Sí | Protección de datos | Sí | Sí | Controles y plan |
| HU-019 | Parcial: HU-012/013/017 | Sí | Compatibilidad | Sí | Sí | Inventario y validación |
| HU-020 | Parcial: HU-012/015/017/019 | Sí | Aislamiento del piloto | Sí | Sí | Guía y entorno local |
| HU-021 | Parcial: HU-010 a HU-020 | Sí | Calidad | Sí | Divisible por nivel | Casos y cobertura |

Las dependencias son de diseño; pueden trabajarse en paralelo mediante revisiones de contratos. La estimación debe acordarse con el equipo.

## Trazabilidad con el módulo 0492

| CE | Contribución y evidencias previstas |
| --- | --- |
| RA1, 1.f | HU-010, 011, 015, 017: especificaciones según requisitos y restricciones. |
| RA2, 2.a | HU-010, 012, 019: recopilación de información del proyecto y revisión técnica. |
| RA2, 2.d | HU-010, 011, 012: delimitación de objetivos, alcance y funciones del piloto. |
| RA2, 2.h | HU-011 a HU-020: diagramas, modelos documentales, contratos y documentación técnica. |
| RA2, 2.i | HU-016 a HU-021: integridad, seguridad, dependencias, entornos, plan de pruebas y control de calidad. |

Correspondencia orientativa con los criterios del [Real Decreto 405/2023 (BOE)](https://www.boe.es/eli/es/rd/2023/05/29/405); no implica que el criterio esté superado sin evidencias revisadas.

## Orden de trabajo sugerido

1. Requisitos y casos de uso (HU-010/011).
2. Revisión de arquitectura y componentes (HU-012); diseño de clases (HU-013) y base de datos (HU-015) en paralelo, con revisión conjunta.
3. Secuencias y estados (HU-014), integridad y sincronización (HU-016), seguridad (HU-017).
4. Privacidad (HU-018), dependencias (HU-019), entorno (HU-020).
5. QA participa desde el inicio y consolida la revisión final (HU-021).

## Definition of Done del Sprint

- [ ] Documentos versionados, diagramas editables y legibles, referencias a las HU funcionales.
- [ ] Revisión por otra persona del equipo y coherencia de clases, datos, permisos y contratos.
- [ ] Riesgos y límites de Spark identificados; funciones que necesitan servidor confiable se aplazan o rediseñan.
- [ ] Plan de pruebas con entradas, resultados esperados y criterios medibles; ninguna prueba se marca como ejecutada sin evidencia.
- [ ] Configuración técnica solo si se aprueba y se valida en local; sin lógica de negocio nueva ni cambios en producción.
