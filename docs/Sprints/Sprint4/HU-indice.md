# Historias de Usuario — By Me Too! (aplicación móvil)

> Tarea #243 · Mismo formato que las HU de Desarrollo de Interfaces (descripción, criterios de aceptación, reglas de negocio, especificaciones técnicas y tareas).
> Perfiles: `ActoresHumanosYSistemasExternos.md`. Necesidades de origen: PD-2.2 (NF-XX).
> Las especificaciones técnicas parten de la propuesta de arquitectura de #247 (Flutter + Firebase, MVVM + Repository) y de la estructura actual del código (`controllers`, `models`, `repositories`, `screens`).

## Índice y trazabilidad

| HU | Título | Perfil principal | Necesidades (PD-2.2) | Prioridad en PD-2.2 |
| ----- | ----- | ----- | ----- | :---: |
| [HU-001](HU01.md) | Registro e inicio de sesión | USR-01 | NF-01 | Must |
| [HU-002](HU02.md) | Crear un grupo e invitar a miembros | USR-02 | NF-02 | Must |
| [HU-003](HU03.md) | Lista de la compra compartida en tiempo real | USR-03 | NF-03, NF-04, NF-05 | Must |
| [HU-004](HU04.md) | Registrar un ticket y asignar los productos | USR-03 | NF-06, NF-07 | Must |
| [HU-005](HU05.md) | Ver el reparto y el saldo de cada miembro | USR-03 | NF-08, NF-09 | Must |
| [HU-006](HU06.md) | Liquidar deudas y cerrar el periodo | USR-03, USR-04 | NF-10, NF-11, NF-12 | Should |
| [HU-007](HU07.md) | Administrar el grupo y sus miembros | USR-04 | NF-02 (ampliada) | Should |
| [HU-008](HU08.md) | Exportar mis datos y eliminar mi cuenta | USR-02 | NF-14 | Should |
| [HU-009](HU09.md) | Suscripción Pro | USR-02, USR-05 | NF-15 | Could |

La prioridad es la de las necesidades en PD-2.2; la priorización MoSCoW definitiva de las HU corresponde a la tarea #241.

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

✅ cumple · 🔸 cumple con matices (explicados en la celda)

Las dependencias entre HU (la "I" con matices) son naturales en el flujo de la app: no se puede repartir sin tickets. Para reducirlas, cada HU se prueba con repositorios *fake*, que ya existen en el código.
