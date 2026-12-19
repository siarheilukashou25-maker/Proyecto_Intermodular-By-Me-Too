# Reglas de negocio (2.1) — By Me Too! (Proyecto Intermodular)

> **Tarea:** #240 · **Autor:** Siarhei Lukashou · **Fecha:** 19/12/2026
 
## 1. Introducción
 
En este documento reunimos en un solo catálogo todas las reglas de negocio (RN) de By Me Too!. Las reglas salen de las historias de usuario HU01–HU09 de `docs/Sprints/Sprint4/`.
 
En cada HU las reglas se numeran desde RN-01, así que aquí les damos un **ID global** (RN-01 … RN-43) para poder enlazarlas sin ambigüedad desde los requisitos (RF/RNF), los criterios de aceptación en Gherkin (2.3) y la matriz de trazabilidad (3.2).
 
Columnas:
 
- **ID**: identificador global de la regla.
- **Origen**: historia y número de la regla dentro de esa historia.
- **Tipo**:
  - *Restricción*: algo que el sistema no permite.
  - *Validación*: un dato tiene que cumplir un formato o rango.
  - *Cálculo*: cómo se obtiene un valor.
  - *Acceso*: quién puede hacer qué.
  - *Política*: cómo actúa el sistema en un caso concreto.
  - *Invariante*: condición que se cumple siempre.
  - *Legal*: obligación por RGPD/LOPDGDD.
- **RF / RNF**: requisito funcional o no funcional del PI que implementa la regla, según `RF y RNF segun los HU01-09.md` (#238, #239).
 
## 2. Catálogo de reglas
 
### 2.1. Usuarios y cuenta (HU-001)
 
| ID | Nombre | Regla | Tipo | Origen | RF / RNF |
| --- | --- | --- | --- | --- | --- |
| RN-01 | Datos mínimos | Solo se piden nombre y correo; la foto es opcional (RGPD art. 5.1.c). | Legal | HU-001 RN-01 | RF-03 |
| RN-02 | Contraseña | Mínimo 8 caracteres, con al menos una letra y un número. | Validación | HU-001 RN-02 | RF-04 |
| RN-03 | Edad mínima | Solo pueden registrarse personas de 14 años o más (LOPDGDD art. 7). | Legal | HU-001 RN-03 | RF-02 |
| RN-04 | Sin contraseñas propias | La aplicación nunca guarda contraseñas; las gestiona Firebase Authentication. | Restricción | HU-001 RN-04 | RNF-03 |
| RN-05 | Correo único | No puede haber dos cuentas con el mismo correo. | Restricción | HU-001 RN-05 | RF-05 |
 
### 2.2. Grupos e invitaciones (HU-002)
 
| ID | Nombre | Regla | Tipo | Origen | RF / RNF |
| --- | --- | --- | --- | --- | --- |
| RN-06 | Límite del plan gratuito | Sin suscripción Pro, un usuario puede tener como máximo 2 grupos activos; con Pro, sin límite (ver RN-39). | Restricción | HU-002 RN-01 | RF-14 |
| RN-07 | Caducidad del enlace | El enlace de invitación caduca a los 7 días; el administrador puede generar uno nuevo. | Política | HU-002 RN-02 | RF-17 |
| RN-08 | Sin duplicados | Un usuario que ya es miembro y abre el enlace entra al grupo sin duplicarse en la lista de miembros. | Restricción | HU-002 RN-03 | RF-18 |
| RN-09 | Tamaño máximo | Un grupo puede tener como máximo 20 miembros. | Restricción | HU-002 RN-04 | RF-19 |
 
### 2.3. Lista de la compra (HU-003)
 
| ID | Nombre | Regla | Tipo | Origen | RF / RNF |
| --- | --- | --- | --- | --- | --- |
| RN-10 | Ámbito | Solo los miembros del grupo pueden ver y modificar su lista. | Acceso | HU-003 RN-01 | RF-29 |
| RN-11 | Duplicados | Si se añade un producto con el mismo nombre que otro pendiente, se avisa y se ofrece sumar la cantidad. | Política | HU-003 RN-02 | RF-30 |
| RN-12 | Conflictos | Si dos miembros cambian el mismo producto sin conexión, prevalece el último cambio que llega al servidor. | Política | HU-003 RN-03 | RF-31 |
| RN-13 | Productos ya en un ticket | Un producto que ya forma parte de un ticket registrado no se puede eliminar de la lista; solo se puede ocultar. | Restricción | HU-003 RN-04 | RF-32 |
 
### 2.4. Tickets de compra (HU-004)
 
| ID | Nombre | Regla | Tipo | Origen | RF / RNF |
| --- | --- | --- | --- | --- | --- |
| RN-14 | Ticket completo | El ticket se guarda entero o no se guarda (operación atómica): nunca puede quedar un ticket a medias. | Invariante | HU-004 RN-01 | RF-42 |
| RN-15 | Precio | Importes en euros con dos decimales, mayores que 0 y menores de 10 000 €. | Validación | HU-004 RN-02 | RF-36 |
| RN-16 | Asignación obligatoria | Todos los productos deben tener asignación (común, personal o parcial); por defecto, común. | Restricción | HU-004 RN-03 | RF-37 |
| RN-17 | Parcial válido | Un producto parcial debe tener al menos un miembro seleccionado. | Validación | HU-004 RN-04 | RF-38 |
| RN-18 | Fecha | La fecha del ticket no puede ser futura. | Validación | HU-004 RN-05 | RF-40 |
| RN-19 | Doble toque | Pulsar dos veces seguidas "+" o "Guardar" no abre dos hojas ni crea dos tickets. | Restricción | HU-004 RN-06 | RF-43 |
 
### 2.5. Reparto y saldos (HU-005)
 
| ID | Nombre | Regla | Tipo | Origen | RF / RNF |
| --- | --- | --- | --- | --- | --- |
| RN-20 | Reparto común | Un producto común se divide a partes iguales entre todos los miembros del grupo en la fecha del ticket. | Cálculo | HU-005 RN-01 | RF-49 |
| RN-21 | Reparto parcial | Un producto parcial se divide a partes iguales solo entre los miembros elegidos. | Cálculo | HU-005 RN-02 | RF-50 |
| RN-22 | Céntimos | El cálculo se hace en céntimos enteros; si la división no es exacta, los céntimos que sobran se asignan de uno en uno a los miembros por orden alfabético. La suma de las partes es siempre igual al precio. | Cálculo | HU-005 RN-03 | RF-51 |
| RN-23 | Saldo cero | La suma de los saldos de todos los miembros del grupo es siempre 0,00 €. | Invariante | HU-005 RN-04 | RF-52 |
| RN-24 | Formato | Importes en euros con formato `0,00 €`. | Validación | HU-005 RN-05 | RNF-06 |
 
### 2.6. Liquidación y periodos (HU-006)
 
| ID | Nombre | Regla | Tipo | Origen | RF / RNF |
| --- | --- | --- | --- | --- | --- |
| RN-25 | Pagos fuera de la app | By Me Too! no mueve dinero; solo registra que el pago se ha hecho fuera (Bizum, efectivo, transferencia). | Restricción | HU-006 RN-01 | RF-58 |
| RN-26 | Mínimo de pagos | La propuesta de liquidación usa como máximo n − 1 pagos para un grupo de n miembros con deudas. | Cálculo | HU-006 RN-02 | RF-54 |
| RN-27 | Confirmación | Un pago solo cuenta cuando lo confirma quien lo recibe. | Política | HU-006 RN-03 | RF-57 |
| RN-28 | Cierre | Solo un administrador puede cerrar el periodo; los tickets cerrados no se pueden modificar. | Acceso | HU-006 RN-04 | RF-60 |
| RN-29 | Arrastre | Las deudas no pagadas pasan al periodo siguiente. | Política | HU-006 RN-05 | RF-62 |
 
### 2.7. Administración del grupo (HU-007)
 
| ID | Nombre | Regla | Tipo | Origen | RF / RNF |
| --- | --- | --- | --- | --- | --- |
| RN-30 | Siempre un administrador | Un grupo siempre tiene al menos un administrador. Si el último administrador sale, el rol pasa al miembro más antiguo. | Invariante | HU-007 RN-01 | RF-67 |
| RN-31 | Mismo nivel | Todos los administradores tienen los mismos permisos; ninguno puede expulsar a otro administrador sin quitarle antes el rol. | Acceso | HU-007 RN-02 | RF-65 |
| RN-32 | Deudas pendientes | No se puede expulsar ni salir con un saldo distinto de 0,00 € sin avisar; el saldo queda reflejado en el historial. | Política | HU-007 RN-03 | RF-68 |
| RN-33 | Eliminar con deudas | Si hay saldos pendientes se recomienda archivar el grupo en lugar de eliminarlo. | Política | HU-007 RN-04 | RF-71 |
| RN-34 | Permisos en servidor | Todas estas acciones se comprueban también en las reglas de seguridad de Firestore, no solo en la interfaz (matriz de permisos de #258). | Acceso | HU-007 RN-05 | RNF-04, RNF-11 |
 
### 2.8. Datos personales (HU-008)
 
| ID | Nombre | Regla | Tipo | Origen | RF / RNF |
| --- | --- | --- | --- | --- | --- |
| RN-35 | Solo mis datos | El archivo exportado solo contiene datos del usuario y de los grupos a los que pertenece; de otros miembros, solo su nombre. | Legal | HU-008 RN-01 | RF-75 |
| RN-36 | Anonimización | Al eliminar la cuenta, el `uid` se sustituye por un identificador anónimo en los datos compartidos; el nombre y el correo desaparecen. | Legal | HU-008 RN-02 | RF-77, RF-78 |
| RN-37 | Último administrador | Si el usuario es el único administrador de un grupo, se aplica RN-30 antes de eliminar la cuenta. | Política | HU-008 RN-03 | RF-79 |
| RN-38 | Plazo | Las copias de seguridad que contengan al usuario caducan como máximo a los 30 días (ver `ProteccionDatosYSecretos.md`). | Legal | HU-008 RN-04 | RNF-05 |
 
### 2.9. Suscripción Pro y anuncios (HU-009)
 
| ID | Nombre | Regla | Tipo | Origen | RF / RNF |
| --- | --- | --- | --- | --- | --- |
| RN-39 | Ventajas Pro | Con Pro no hay anuncios y los grupos activos no tienen límite. | Política | HU-009 RN-01 | RF-84 |
| RN-40 | Fin de la suscripción | Si la suscripción caduca, los grupos que superen el límite pasan a solo lectura hasta que se archiven o se renueve; no se borra nada. | Política | HU-009 RN-02 | RF-89 |
| RN-41 | Sin datos de tarjeta | La app nunca ve ni guarda datos de pago. | Restricción | HU-009 RN-03 | RF-83 |
| RN-42 | Estado verificado | El estado de la suscripción se comprueba con la tienda, no solo en el dispositivo. | Política | HU-009 RN-04 | RNF-12 |
| RN-43 | Anuncios no intrusivos | Nunca se muestran anuncios a pantalla completa durante la compra ni en la hoja "Nuevo ticket". | Restricción | HU-009 RN-05 | RF-88 |
 
## 3. Tabla de equivalencias HU → ID global
 
| HU | RN locales | IDs globales |
| --- | --- | --- |
| HU-001 | RN-01 … RN-05 | RN-01 … RN-05 |
| HU-002 | RN-01 … RN-04 | RN-06 … RN-09 |
| HU-003 | RN-01 … RN-04 | RN-10 … RN-13 |
| HU-004 | RN-01 … RN-06 | RN-14 … RN-19 |
| HU-005 | RN-01 … RN-05 | RN-20 … RN-24 |
| HU-006 | RN-01 … RN-05 | RN-25 … RN-29 |
| HU-007 | RN-01 … RN-05 | RN-30 … RN-34 |
| HU-008 | RN-01 … RN-04 | RN-35 … RN-38 |
| HU-009 | RN-01 … RN-05 | RN-39 … RN-43 |
 
## 4. Pendiente de revisar con el equipo
 
- **Columna RF / RNF**: rellenada con `RF y RNF segun los HU01-09.md`. Las reglas que no se implementan con una funcionalidad concreta (RN-04, RN-24, RN-34, RN-38, RN-42) se enlazan con su RNF.
- **Posibles RNF**: RN-04, RN-19, RN-24, RN-34 y RN-42 son más bien requisitos técnicos o de seguridad. Decidir si se quedan como RN o pasan a RNF.
- **IDs en las HU**: cuando el equipo apruebe este catálogo, sustituir en cada HU los RN locales por los IDs globales (por ejemplo, HU-008 RN-03 hace referencia a "RN-01 de HU-007", que pasa a ser RN-30).
