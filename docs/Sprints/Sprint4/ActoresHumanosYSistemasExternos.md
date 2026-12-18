# Actores humanos y sistemas externos — By Me Too! (aplicación móvil, Proyecto Intermodular)

> Tarea 1.1 · Identificar usuarios y perfiles (#237)
> Propuesta inicial: Elías · Aportaciones: Siarhei · Revisión: Pablo
> Versión revisada con los cambios acordados en #237 (11/12/2026).

## Cambios respecto a la propuesta inicial

- Se elimina **Dueño de grupo**: quien crea el grupo pasa a ser **Administrador de grupo** y puede dar permisos de administración a otros miembros de confianza. Todos los administradores tienen el mismo nivel.
- Se eliminan **Administrador del sistema** y **Moderador del sistema**: estas tareas las hace el propio equipo desde el entorno de desarrollo (dev). Para probar en producción, el equipo usa una cuenta normal, y si hace falta, le activa el plan Pro a mano desde la base de datos.
- Se eliminan los sistemas externos **API de alérgenos y valores nutricionales** (Open Food Facts), **Asistentes de voz** y **Bot asistente de grupo**.
- Se unifican y se renumeran los sistemas externos restantes (correspondencia al final del documento).
- Se rehace la matriz de interacción con los perfiles que quedan.

---

## 1. Actores humanos

| ID | Perfil | Descripción y objetivos principales | Nivel de privilegios / alcance |
| ----- | ----- | ----- | ----- |
| **USR-01** | Usuario no registrado | Persona que abre la aplicación por primera vez o recibe un enlace de invitación sin tener cuenta. Su objetivo es ver la pantalla de bienvenida, registrarse (correo, Google o Apple) o iniciar sesión para unirse a un grupo. | Acceso público mínimo: solo las pantallas de bienvenida, registro, inicio de sesión y recuperación de contraseña. |
| **USR-02** | Usuario registrado | Persona con cuenta verificada que todavía no pertenece a ningún grupo o que trabaja a nivel de su perfil personal. Sus objetivos son gestionar sus datos y preferencias de notificaciones, exportar su historial, y crear grupos o unirse a ellos. | Lectura y escritura solo sobre su propio perfil y ajustes. Sin acceso a grupos de terceros. Puede crear tickets personales sin grupo. |
| **USR-03** | Miembro de grupo | Integrante normal de un grupo activo. Sus objetivos son consultar la lista compartida y añadir productos, registrar tickets de compra, revisar el historial y saldar sus deudas con los demás miembros. | Lectura de toda la información del grupo. Escritura limitada: añadir productos, crear y editar sus propios tickets y marcar sus pagos como realizados. No puede invitar ni expulsar miembros ni eliminar el grupo. |
| **USR-04** | Administrador de grupo | Quien crea el grupo, o un miembro al que un administrador le ha dado este permiso. Sus objetivos son configurar las reglas del grupo, invitar y gestionar miembros, cerrar los periodos de liquidación, aceptar, rechazar o corregir tickets y archivar o eliminar el grupo. | Todos los permisos del miembro, más la gestión del grupo: invitar, expulsar, nombrar o quitar administradores, cerrar balances, moderar tickets y archivar o eliminar el grupo. Todos los administradores tienen el mismo nivel. |
| **USR-05** | Usuario suscriptor (Pro) | Usuario registrado con la suscripción de pago activa. Su objetivo es usar las funciones Pro: sin anuncios, más grupos y estadísticas individuales. | Los mismos permisos que su rol en cada grupo (miembro o administrador) más las funciones Pro. La suscripción no da permisos extra sobre los grupos. |

---

## 2. Sistemas externos

| ID | Sistema | Descripción y objetivos principales | Nivel de privilegios / alcance |
| ----- | ----- | ----- | ----- |
| **SYS-01** | Autenticación (Firebase Authentication con Google y Apple) | Gestiona el registro, el inicio de sesión y la recuperación de credenciales. La aplicación nunca guarda contraseñas. | Autenticación delegada: solo intercambia tokens de sesión y datos básicos del perfil (nombre, correo y foto). Sin acceso a grupos, listas ni tickets. |
| **SYS-02** | Base de datos en la nube (Cloud Firestore) | Guarda y sincroniza en tiempo real usuarios, grupos, listas, tickets y actividad entre todos los dispositivos. Calcula totales (`sum()`, `count()`, `average()`) en el servidor para las estadísticas y gráficas. | Controlado por las reglas de seguridad de Firestore: solo los usuarios autenticados que pertenecen a un grupo pueden leer o escribir sus datos. Los cálculos de funciones automáticas en el servidor (Cloud Functions) quedan pendientes de la decisión de arquitectura (#247), porque necesitan el plan de pago Blaze. |
| **SYS-03** | Notificaciones push (Firebase Cloud Messaging) | Envía avisos en tiempo real a los móviles: nuevo ticket, pago marcado, periodo cerrado, recordatorios de saldo. | Solo recibe el contenido de la notificación y los tokens de los dispositivos autorizados. No puede leer ni modificar compras. |
| **SYS-04** | Pasarela de pagos de la suscripción (Google Play Billing / App Store) | Gestiona el cobro, la renovación y la cancelación de la suscripción Pro. Las tiendas obligan a usar su propio sistema para las suscripciones dentro de apps móviles. | Solo recibe el identificador del producto y de la compra. Los datos de la tarjeta nunca pasan por By Me Too!. El sistema solo lee el estado de la suscripción (activa, caducada o cancelada). |
| **SYS-05** | Red publicitaria (Google AdMob) | Muestra anuncios en el plan gratuito como fuente de ingresos. Los suscriptores Pro (USR-05) no ven anuncios. | Solo recibe el identificador publicitario y datos técnicos del dispositivo, y solo con el consentimiento del usuario (RGPD). Sin acceso a grupos, tickets, importes ni listas. |
| **SYS-06** | Compartición nativa del dispositivo (Share Sheet / WhatsApp) | Permite enviar enlaces de invitación a un grupo u otra información. | Solo recibe el texto o enlace que el usuario decide compartir. Sin acceso a la base de datos. |
| **SYS-07** | API de productos | Ayuda a crear y añadir productos a los tickets de compra mediante búsqueda en un catálogo. | Solo lectura (`GET`): recibe el texto de búsqueda y devuelve resultados del catálogo público. No recibe datos personales, grupos ni importes. |

---

## 3. Matriz de interacción: perfil × acción

✅ Permitido · 🔸 Permitido con límites (ver notas) · ❌ No permitido

| Acción | USR-01 No registrado | USR-02 Registrado | USR-03 Miembro | USR-04 Admin. grupo | USR-05 Suscriptor |
| ----- | :---: | :---: | :---: | :---: | :---: |
| Ver pantallas públicas (bienvenida, registro, login, recuperar contraseña) | ✅ | ✅ | ✅ | ✅ | ✅ |
| Registrarse o iniciar sesión (SYS-01) | ✅ | — | — | — | — |
| Editar su propio perfil y preferencias | ❌ | ✅ | ✅ | ✅ | ✅ |
| Crear un grupo (pasa a ser administrador) | ❌ | 🔸 ¹ | 🔸 ¹ | 🔸 ¹ | ✅ |
| Unirse a un grupo con invitación | 🔸 ² | ✅ | ✅ | ✅ | ✅ |
| Ver listas, tickets y balances del grupo | ❌ | ❌ | ✅ | ✅ | 🔸 ³ |
| Añadir productos a la lista compartida | ❌ | ❌ | ✅ | ✅ | 🔸 ³ |
| Crear tickets de compra | ❌ | 🔸 ⁴ | ✅ | ✅ | 🔸 ³ |
| Editar o eliminar sus propios tickets | ❌ | ✅ | ✅ | ✅ | ✅ |
| Aceptar, rechazar o corregir tickets de otros miembros | ❌ | ❌ | ❌ | ✅ | 🔸 ³ |
| Marcar su propio pago como realizado | ❌ | ❌ | ✅ | ✅ | 🔸 ³ |
| Invitar miembros (SYS-06) | ❌ | ❌ | ❌ | ✅ | 🔸 ³ |
| Expulsar miembros | ❌ | ❌ | ❌ | ✅ | 🔸 ³ |
| Nombrar o quitar administradores | ❌ | ❌ | ❌ | ✅ | 🔸 ³ |
| Cerrar periodo de liquidación | ❌ | ❌ | ❌ | ✅ | 🔸 ³ |
| Archivar o eliminar el grupo | ❌ | ❌ | ❌ | ✅ | 🔸 ³ |
| Recibir notificaciones push (SYS-03) | ❌ | ✅ | ✅ | ✅ | ✅ |
| Contratar o cancelar la suscripción Pro (SYS-04) | ❌ | ✅ | ✅ | ✅ | ✅ |
| Usar funciones Pro (sin anuncios, más grupos, estadísticas individuales) | ❌ | ❌ | ❌ | ❌ | ✅ |
| Ver anuncios (SYS-05) | ❌ | ✅ | ✅ | ✅ | ❌ |

**Notas**
1. En el plan gratuito, hasta 2 grupos activos; con la suscripción Pro, sin límite.
2. Primero tiene que registrarse; después entra al grupo como miembro (USR-03).
3. Depende de su rol en cada grupo: como miembro, igual que USR-03; como administrador, igual que USR-04. La suscripción solo añade las funciones Pro.
4. Solo tickets personales que no están asignados a ningún grupo.

---

## 4. Correspondencia con la numeración anterior

| Antes | Ahora | Cambio |
| ----- | ----- | ----- |
| USR-05 Usuario no registrado | USR-01 | Renumerado |
| USR-01 Usuario registrado | USR-02 | Renumerado |
| USR-04 Miembro de grupo | USR-03 | Renumerado |
| USR-02 Administrador de grupo | USR-04 | Absorbe los permisos de USR-03 Dueño |
| USR-03 Dueño de grupo | — | Eliminado (unificado con Administrador) |
| USR-06 Usuario suscriptor | USR-05 | Renumerado |
| USR-07 Administrador del sistema | — | Eliminado (lo hace el equipo desde dev) |
| USR-08 Moderador del sistema | — | Eliminado (lo hace el equipo desde dev) |
| SYS-01 Proveedores de identidad | SYS-01 | Sin cambios |
| SYS-02 Cloud Firestore + SYS-03 Cloud Functions | SYS-02 | Unificados; Functions pendiente de #247 |
| SYS-04 FCM | SYS-03 | Renumerado |
| SYS-08 Pasarela de pagos | SYS-04 | Renumerado |
| SYS-11 AdMob | SYS-05 | Renumerado |
| SYS-05 Compartición nativa | SYS-06 | Renumerado |
| SYS-06 API de productos | SYS-07 | Renumerado |
| SYS-07 Open Food Facts | — | Eliminado |
| SYS-09 Asistentes de voz | — | Eliminado |
| SYS-10 Bot asistente de grupo | — | Eliminado |
