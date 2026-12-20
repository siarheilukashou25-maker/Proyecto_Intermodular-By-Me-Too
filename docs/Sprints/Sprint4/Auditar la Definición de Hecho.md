# Verificación del Sprint 4

20 dic 2026 · @Roberto

En este documento recogemos las partes del Sprint 4 que hemos comprobado y que están bien. Hemos revisado la rama `main` (commit `0182173`) y el Diccionario de Datos 5.4.

## 1. Trazabilidad

La cadena HU → RN → RF/RNF está completa para las historias HU-001 a HU-009. Las 43 reglas de negocio tienen su requisito funcional o no funcional, y todas las historias funcionales tienen al menos un caso de uso.

| Relación | Qué hemos comprobado | Dónde está |
| --- | --- | --- |
| HU → RN | Cada HU-001 a HU-009 tiene sus reglas, con un ID global de RN-01 a RN-43 y una tabla de equivalencias. | `ReglasDeNegocio.md` |
| RN → RF/RNF | Las 43 reglas tienen al menos un RF o un RNF. Las que no son funcionalidades (RN-04, RN-24, RN-34, RN-38 y RN-42) van a su RNF. | `RF y RNF segun los HU01-09.md`, apartado 4 |
| HU → RF | Hay 89 RF repartidos entre las 9 historias, y cada uno dice de qué criterio de aceptación o regla sale. | `RF y RNF segun los HU01-09.md`, apartado 2 |
| HU → CU | Las 10 historias funcionales tienen caso de uso: de HU-001 (CU-01 y CU-02) a HU-022 (CU-21). | `2.5-FlujosCasosDeUso.md`, apartado 4 |
| HU → prioridad | La tabla MoSCoW prioriza las 22 HU y los 89 RF. | `3.1-TablaMoSCoW.md` |
| HU técnicas → HU funcionales | Las 12 historias técnicas (HU-010 a HU-021) tienen perfil técnico y dicen con qué historias funcionales se relacionan. | `HU/HU-indice.md` |
| HU → datos | Cada historia funcional tiene su parte en el modelo de datos. | `5.2-DisenoBaseDeDatosFirestore.md`, apartado 8 |
| RN → diccionario | Las restricciones del diccionario citan su regla de negocio (RN-05, RN-06, RN-09, RN-13, RN-14, RN-22, RN-23, RN-27, RN-28, RN-30, RN-36, etc.). | Diccionario 5.4, apartado 6 |

También coinciden los valores entre requisitos y diccionario: el importe máximo de RN-15 (menos de 10 000 €) es el 999 999 en céntimos del diccionario, y las frecuencias de cierre de RF-59 (semanal, quincenal, mensual y manual) son las mismas en los dos sitios.

## 2. Coherencia entre diagramas y documentos

El modelo de datos es coherente en los tres sitios donde aparece: el diagrama Chen, el diseño 5.2 y el diccionario. La arquitectura también se explica igual en todos los documentos.

| Qué coincide | Documentos |
| --- | --- |
| Las 12 entidades del diagrama Chen y sus cardinalidades son las mismas que en la tabla de 5.2. Por ejemplo, GRUPO 1 : 0..N LISTA\_COMPRA y TICKET 1 : 1..N LÍNEA\_TICKET. | `5.2-DiagramaChen.png` y 5.2, apartados 2.1 y 2.2 |
| El diccionario convierte esas entidades en 15 colecciones y subcolecciones, con las mismas rutas que el árbol de 5.2. | 5.2, apartado 3, y Diccionario 5.4 |
| La fórmula del saldo y el ejemplo del reparto de céntimos (1000 / 3 = 334, 333 y 333) son iguales en 5.2 y en el diccionario. | 5.2, apartados 4 y 5, y Diccionario 5.4 |
| El ejemplo del ticket de 20 € da los mismos saldos en 5.2 y en 6.1: Pablo pasa de deber 4,34 € a deber 2,34 € y Siarhei pasa de +15,67 € a +13,67 €. | 5.2, apartado 5.1, y 6.1, apartado 6 |
| Todos los documentos de arquitectura dicen lo mismo: Flutter, MVVM + Repository y Firebase en plan Spark sin Cloud Functions. | 4.1, 4.2.1, 4.2.2 y `componentes.puml` |
| Los perfiles USR-01 a USR-05 y los sistemas SYS-01 a SYS-07 se usan con el mismo significado en Actores, 2.5, 6.1 y los diagramas. | `ActoresHumanosYSistemasExternos.md`, 2.5 y 6.1 |
| El diagrama de acceso por invitación sigue el flujo de CU-05: comprueba la sesión y el enlace, y si ya eres miembro entras sin duplicarte (RN-08). | `DiagramaCriticoAccesoATravesEnlaceInvitacion.png` y 2.5 |
| Los tres tipos de reparto (común, personal y parcial) son iguales en el diagrama del ticket, en RF-37 y en el campo `asignacion` del diccionario. | `DiagramaCriticoCreacionTIcket.png`, RF-37 y Diccionario 5.4 |

## 3. Diccionario de datos y Firebase

El diccionario sigue las convenciones de 5.2, y la configuración de Firebase del repositorio apunta siempre al mismo proyecto.

- **Convenciones:** los nombres en español y camelCase, los importes en céntimos enteros, las fechas como timestamp y el `uid` de Authentication como ID del usuario coinciden con el apartado 3.2 de 5.2.
- **Reglas de negocio en los campos:** el producto que ya está en un ticket se oculta y no se borra (RN-13), el ticket se guarda entero (RN-14), la cuota usa el `integranteId` como ID para que nadie tenga dos cuotas en la misma línea, y un pago solo cuenta cuando está `confirmado` (RN-27).
- **Mismo proyecto:** `firebase.json` y `firebase_options.dart` usan el proyecto `bymetoo-1fb60` en Android, iOS, macOS, web y Windows.
- **Nombres que ya coinciden con el código:** las colecciones `usuarios` y `grupos`, y los campos `nombre`, `email`, `fotoUrl`, `fechaRegistro`, `miembros` y `fechaCreacion`.
- **Acceso a Firestore solo desde los repositorios:** en el código, `collection()` solo se llama dentro de `lib/repositories/firebase/`, como pide el contrato de comunicación 4.2.3.
- **Plan para las reglas y los índices:** 4.1 y 4.2.2 dicen dónde van los archivos (`by_me_too/firestore.rules` y `by_me_too/firestore.indexes.json`) y cómo se despliegan.

## 4. Seguridad

El diseño de seguridad cubre todos los perfiles y recursos de la app, y la gestión de secretos del repositorio está bien hecha.

| Control | Qué hemos comprobado | Dónde está |
| --- | --- | --- |
| Sin contraseñas propias | Ninguna colección del diccionario guarda contraseñas ni datos de tarjetas. De eso se encarga Firebase Authentication (RN-04 y RNF-03). | Diccionario 5.4 y 6.1, apartado 2.3 |
| Matriz de permisos | Hay una matriz CRUD para cada recurso y cada perfil (externo, miembro y administrador), con sus condiciones. | 6.1, apartado 4 |
| Reglas por niveles | Las reglas parten de denegar todo y comprueban 5 cosas en orden: identidad, ámbito, recurso, cambios y coherencia. También excluyen las sesiones anónimas. | 6.1, apartado 5.1, y 6.3, apartado 1.3 |
| Pagos | Solo quien paga crea el pago y solo quien lo recibe lo confirma. El administrador no puede confirmarlo por él. Esto coincide en RN-27, en 6.1 y en el diccionario. | `ReglasDeNegocio.md`, 6.1 y Diccionario 5.4 |
| Compras personales | Van en una ruta aparte (`usuarios/{uid}/ticketsPersonales`) que ni un administrador puede leer. | 5.2, apartado 6, y 6.1, SEG-09 |
| Pruebas de seguridad | Hay 18 casos de prueba (SEG-01 a SEG-18) para el emulador, desde la sesión anónima hasta el borrado de la cuenta. | 6.1, apartado 7 |
| Secretos | `.gitignore` excluye `.env` y las claves de cuentas de servicio. `.env.example` solo tiene los nombres de las variables. `google-services.json` no es secreto según Firebase. | `by_me_too/.gitignore`, `.env.example` y `ProteccionDatosYSecretos.md` |
| Protección de datos | Se piden los datos mínimos y la edad mínima de 14 años, se exige una ubicación europea para la base de datos, Google cifra los datos en reposo y las copias caducan como máximo a los 30 días. | `ProteccionDatosYSecretos.md` y RNF-05 |
