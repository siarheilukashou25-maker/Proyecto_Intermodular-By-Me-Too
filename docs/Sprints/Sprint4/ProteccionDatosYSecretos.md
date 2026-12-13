# 6.2 · Protección de datos y gestión de secretos — By Me Too! (aplicación móvil)

> Tarea #259 · Responsables: Siarhei y Pablo
> Alcance: aplicación Flutter con Firebase (Authentication + Cloud Firestore).
> La arquitectura definitiva está pendiente de la tarea #247; este documento parte de la propuesta actual: Firebase como backend, sin servidor propio.

---

## 1. Datos personales que trata la aplicación

Inventario a partir de los modelos actuales del código (`lib/models/`) y de los sistemas externos de `ActoresHumanosYSistemasExternos.md`.

| Dato | Dónde se guarda | Finalidad | Base legal (RGPD art. 6) |
| ----- | ----- | ----- | ----- |
| `uid`, nombre, correo, foto de perfil, fecha de registro | Firebase Authentication y colección `usuarios` | Crear la cuenta e identificar a cada miembro en los grupos | Ejecución del contrato (6.1.b) |
| Contraseña | Solo en Firebase Authentication, nunca en Firestore | Iniciar sesión | Ejecución del contrato (6.1.b) |
| Grupos y lista de miembros (`uid`) | Colección `grupos` | Funcionamiento de los grupos | Ejecución del contrato (6.1.b) |
| Tickets: comprador, tienda, importe, fecha, productos | Colecciones `tickets` y `productos` | Repartir gastos y calcular saldos | Ejecución del contrato (6.1.b) |
| Estado de la suscripción Pro | Firestore (solo el estado; el pago lo gestiona la tienda) | Activar las funciones Pro | Ejecución del contrato (6.1.b) |
| Identificador publicitario del dispositivo | AdMob (SYS-05), no se guarda en nuestra base de datos | Mostrar anuncios en el plan gratuito | Consentimiento (6.1.a) |
| Token de notificaciones del dispositivo | Firestore, cuando se implementen las notificaciones (SYS-03) | Enviar avisos | Ejecución del contrato (6.1.b) |

**No se tratan** datos de tarjetas ni cuentas bancarias (los pagos entre amigos se hacen fuera de la app y la suscripción la cobra la tienda), ni categorías especiales de datos (RGPD art. 9).

**Minimización (RGPD art. 5.1.c):** solo se piden nombre y correo. La foto es opcional.

---

## 2. Cumplimiento del RGPD y la LOPDGDD

### 2.1 Roles

- **Responsable del tratamiento:** el equipo de By Me Too! (en el piloto, el centro educativo como promotor del proyecto).
- **Encargado del tratamiento:** Google (Firebase), que trata los datos por cuenta del responsable según los términos de tratamiento de datos de Firebase. Hay que aceptarlos en la consola del proyecto.
- **Transferencias internacionales:** Google LLC es una empresa estadounidense. Las transferencias se amparan en el Marco de Privacidad de Datos UE-EE. UU. y en las cláusulas contractuales tipo de sus términos. Para reducirlas, la base de datos debe estar en una **ubicación europea** (por ejemplo, la multirregión `eur3`: Bélgica y Países Bajos) [1]. *La ubicación no se puede cambiar después de crear la base de datos: hay que comprobar en la consola qué ubicación tiene el proyecto actual.*

### 2.2 Información y consentimiento

- **Política de privacidad** accesible desde el registro y desde Ajustes, en lenguaje claro: qué datos, para qué, cuánto tiempo, con quién se comparten y cómo ejercer los derechos.
- **Registro:** casilla de aceptación de la política, sin marcar por defecto.
- **Publicidad:** formulario de consentimiento antes de cargar anuncios personalizados. Si el usuario no acepta, solo se muestran anuncios no personalizados. Retirar el consentimiento debe ser tan fácil como darlo (en Ajustes).
- **Edad mínima: 14 años** (LOPDGDD art. 7). Por debajo de esa edad, el consentimiento tendría que darlo el padre, la madre o el tutor; como la app no lo gestiona, el registro pide confirmar que se tienen 14 años o más [2].

### 2.3 Derechos de los usuarios (ARSOPL)

| Derecho | Cómo se ejerce en la app |
| ----- | ----- |
| Acceso y portabilidad | Ajustes → "Exportar mis datos": descarga en JSON/CSV de su perfil, grupos y tickets (NF-14) |
| Rectificación | Edición del perfil; los tickets propios se pueden corregir |
| Supresión | Ajustes → "Eliminar cuenta": borra la cuenta de Authentication y el documento de `usuarios`. En los tickets compartidos, el `uid` se sustituye por "Usuario eliminado" para no romper los saldos del resto del grupo |
| Oposición y limitación | Retirar el consentimiento de publicidad; correo de contacto para otras solicitudes |

Plazo de respuesta a las solicitudes: **1 mes** (RGPD art. 12.3).

### 2.4 Conservación

- Cuenta activa: mientras el usuario la mantenga.
- Cuenta eliminada: se borra de inmediato de la base de datos y desaparece de las copias de seguridad cuando caducan (máximo 30 días, ver apartado 4).
- Cuentas inactivas más de 2 años: aviso por correo y eliminación si no hay respuesta. *(Propuesta; plazo a confirmar con el equipo.)*

### 2.5 Seguridad y brechas

- **Privacidad desde el diseño (RGPD art. 25):** reglas de seguridad de Firestore que solo dejan leer y escribir los datos de los grupos a los que pertenece el usuario. La matriz de permisos se define en #258 (Pablo).
- **Brechas de seguridad:** si se produce una, se notifica a la AEPD en un máximo de **72 horas** (RGPD art. 33) y, si hay riesgo alto, también a los usuarios afectados (art. 34).

---

## 3. Cifrado

| Ámbito | Medida | Quién lo aplica |
| ----- | ----- | ----- |
| **En tránsito** | Toda la comunicación entre la app y Firebase va por **HTTPS con TLS** [3] | SDK de Firebase |
| | Android bloquea por defecto el tráfico HTTP sin cifrar desde Android 9, e iOS exige HTTPS con App Transport Security. **No** se debe activar `usesCleartextTraffic` ni excepciones de ATS | Equipo (no tocar la configuración por defecto) |
| | Cualquier API externa (SYS-07) se llama solo por `https://` | Equipo |
| **En reposo** | Firestore cifra automáticamente todos los datos antes de escribirlos en disco, con claves gestionadas por Google [3] | Google |
| **Contraseñas** | La app nunca recibe ni guarda contraseñas. Firebase Authentication las guarda con un **hash scrypt modificado** con parámetros propios de cada proyecto [4] | Firebase |
| **En el dispositivo** | La sesión la guarda el SDK de Firebase Auth. Si se guarda algún dato sensible propio, se usa `flutter_secure_storage` (Keystore en Android, Keychain en iOS), nunca `SharedPreferences` | Equipo |

---

## 4. Estrategia de copias de seguridad

### 4.1 Limitación del plan gratuito

Las **copias programadas** y la **exportación gestionada** de Firestore solo están disponibles con el plan de pago **Blaze** [5]. Por eso hay dos opciones, según lo que se decida en #247:

| | Opción A · Plan gratuito (Spark) | Opción B · Plan Blaze |
| ----- | ----- | ----- |
| Firestore | Script propio con el Firebase Admin SDK que lee las colecciones y las guarda en JSON. Se ejecuta a mano **una vez por semana** y antes de cada cambio grande de la base de datos | **Copias programadas diarias** de Firestore, conservadas **7 días**, más una semanal conservada **4 semanas** |
| Usuarios | `firebase auth:export usuarios.json` con Firebase CLI [4] | Igual |
| Dónde se guardan | Unidad cifrada del equipo, **fuera del repositorio** | En el propio Google Cloud (misma ubicación europea) |
| Coste | Gratis, pero las lecturas del script cuentan para el límite diario de 50 000 | Se paga el almacenamiento de cada copia y cada restauración |

**Recomendación:** opción A durante el piloto (coste cero, NO-10) y pasar a la opción B si la app se publica.

### 4.2 Reglas comunes

- Las copias contienen datos personales: se guardan **cifradas** y solo tienen acceso los miembros del equipo.
- Las copias caducan como máximo a los **30 días**; así, un usuario eliminado desaparece también de las copias.
- **Prueba de restauración una vez al mes** en el emulador local de Firebase, nunca directamente sobre producción.
- Las **reglas de seguridad** (`firestore.rules`) y los índices (`firestore.indexes.json`) se versionan en el repositorio: así también tienen copia.

---

## 5. Gestión de secretos

### 5.1 Qué es secreto y qué no

| Elemento | ¿Secreto? | Dónde va |
| ----- | ----- | ----- |
| `firebase_options.dart`, `google-services.json`, `GoogleService-Info.plist` | **No.** Firebase indica que estas claves solo identifican el proyecto; el acceso a los datos lo controlan las reglas de seguridad y App Check [6] | Pueden estar en el repositorio (ya lo están). Hay que restringir la clave de API en Google Cloud a los servicios de Firebase y activar **App Check** |
| Clave de cuenta de servicio (Admin SDK) para el script de copias | **Sí, crítica:** da acceso total saltándose las reglas | Solo en el ordenador de quien hace las copias, fuera del repositorio. Nunca dentro de la app |
| Parámetros del hash de contraseñas (consola de Authentication) | **Sí** [4] | Solo en la consola de Firebase |
| Clave de la API de productos (SYS-07), si la tiene | **Sí** | Archivo `.env` local, nunca en el repositorio |
| Identificadores de AdMob | No son secretos, pero cambian entre desarrollo y producción | Archivo `.env` |

### 5.2 Archivo `.env.example`

Se incluye `by_me_too/.env.example` con **todos los nombres de variables y sin valores reales**. Cada desarrollador lo copia a `.env`, lo rellena y ejecuta:

```
flutter run --dart-define-from-file=.env
```

En el código se leen con `String.fromEnvironment('NOMBRE')` o `bool.fromEnvironment('NOMBRE')`.

### 5.3 Reglas para el repositorio

1. `.env` y las claves de cuentas de servicio están en `.gitignore`; `.env.example` sí se sube.
2. **Nunca** se sube una credencial, ni siquiera "un momento". Si ocurre: se **revoca y se genera una nueva** inmediatamente. Borrarla del historial de Git no basta.
3. Antes de cada Pull Request, revisar el diff buscando claves, contraseñas o archivos `.json` de cuentas de servicio.
4. Las credenciales se comparten dentro del equipo por un canal privado, nunca por el chat del grupo ni en issues de GitHub.

---

## Referencias

[1] Google, "Cloud Firestore locations". https://firebase.google.com/docs/firestore/locations
[2] AEPD, "Consentimiento de los menores" (infografía). https://www.aepd.es/infografias/infografia-consentimiento-menores.pdf · Ley Orgánica 3/2018 (LOPDGDD), art. 7.
[3] Google Cloud, "Firestore server-side encryption". https://cloud.google.com/firestore/docs/server-side-encryption
[4] Google, "auth:import and auth:export" (Firebase CLI). https://firebase.google.com/docs/cli/auth
[5] Google, "Back up and restore data" (Cloud Firestore). https://firebase.google.com/docs/firestore/backups
[6] Google, "Learn about using and managing API keys for Firebase". https://firebase.google.com/docs/projects/api-keys
[7] Reglamento (UE) 2016/679 (RGPD), arts. 5, 6, 12, 25, 33 y 34.
