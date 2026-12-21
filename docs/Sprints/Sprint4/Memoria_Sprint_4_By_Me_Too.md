# Memoria del Sprint 4 · By Me Too!

**Proyecto Intermodular · 2.º DAM · Campus Cámara de Comercio de Sevilla**  
**Equipo** · Pablo Azogue, Siarhei Lukashou, Elías Pérez y Roberto Heredia

## Objetivo del sprint

En el Sprint 4 pasamos de planificar el proyecto a definir cómo debe funcionar By Me Too! antes de desarrollar la lógica de negocio. Nuestro objetivo fue concretar las necesidades de los usuarios, las reglas de reparto y las condiciones de seguridad, y traducirlas en un diseño que el equipo pueda implementar y comprobar.

La pregunta que guio el trabajo fue **cómo repartir una compra cuando quien la registra, quien la paga y quienes consumen los productos pueden ser personas distintas**. Para responderla organizamos el trabajo en seis bloques.

## 1. Perfiles y requisitos

Identificamos qué puede hacer cada persona según su relación con la aplicación y con el grupo. Por ejemplo, quien crea un grupo obtiene permisos de administración y puede compartirlos con otros miembros. Administrar un grupo tampoco da acceso a las compras privadas de sus integrantes.

El catálogo inicial recoge **89 requisitos funcionales y 12 no funcionales**. Los primeros describen acciones, como añadir un producto a una lista compartida. Los segundos fijan condiciones que podremos medir. Por ejemplo, establecimos como objetivo que los cambios en listas y saldos lleguen a los demás móviles en un máximo de dos segundos. Para comprobarlo, planteamos medir la sincronización entre dos clientes.

[Perfiles y sistemas externos](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/ActoresHumanosYSistemasExternos.md) · [Requisitos y matriz de trazabilidad](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/RF%20y%20RNF%20segun%20los%20HU01-09.md)

## 2. Historias de usuario, reglas y casos de uso

Organizamos **22 historias de usuario**. Las 10 funcionales describen lo que necesita hacer una persona y las 12 técnicas recogen el trabajo de diseño y verificación que necesita el equipo. También reunimos 43 reglas de negocio en un catálogo común y documentamos los recorridos principales, las alternativas y las excepciones de 21 casos de uso.

La historia **HU-004**, sobre el registro de un ticket, muestra cómo convertimos una necesidad en tareas concretas.

| Tarea | Resultado aplicado al ticket |
| --- | --- |
| Definir la regla de negocio | Cada producto se divide a partes iguales entre las personas seleccionadas. |
| Redactar un criterio de aceptación en Gherkin | Dado un producto de 6 €, cuando se eligen dos participantes, entonces se asignan 3 € a cada uno. |
| Describir el caso de uso CU-08 | El miembro registra los productos, identifica a quien pagó y revisa el reparto. |
| Documentar una alternativa | Otra persona del grupo puede haber adelantado el dinero. |
| Documentar una excepción | Si se elige un reparto parcial sin participantes, se bloquea el guardado hasta corregirlo. |

El resultado de HU-004 alimenta la consulta de saldos de **HU-005** y la liquidación de deudas de **HU-006**. Esta relación nos permitió revisar el recorrido completo de una compra.

[Índice de historias](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/HU/HU-indice.md) · [Reglas de negocio](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/ReglasDeNegocio.md) · [Flujos y excepciones](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/2.5-FlujosCasosDeUso.md)

## 3. Priorización y trazabilidad

Aplicamos el método **MoSCoW** para distinguir lo imprescindible para el piloto de las funciones que pueden esperar. La tabla de trabajo distribuye las diez historias funcionales en siete imprescindibles, dos recomendables y una fuera del alcance inicial.

Dimos prioridad al acceso, los grupos, las listas compartidas, el registro de tickets, los saldos, la liquidación de deudas y la protección de los datos personales. Dejamos la administración avanzada y las compras personales en un segundo nivel. La suscripción Pro quedó fuera del piloto, de modo que crear y utilizar un grupo sigue siendo gratuito.

La matriz de trazabilidad relaciona las historias con sus requisitos. Al revisarla identificamos una diferencia de alcance que debemos tener en cuenta antes del desarrollo. El catálogo inicial cubre las historias HU-001 a HU-009, mientras que el índice actualizado incorpora también **HU-022**, dedicada a las compras personales. Su incorporación exige revisar los requisitos de privacidad y los casos de prueba asociados.

[Tabla MoSCoW y alcance del piloto](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/3.1-TablaMoSCoW.md) · [Matriz de requisitos](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/RF%20y%20RNF%20segun%20los%20HU01-09.md)

## 4. Arquitectura y diseño UML

Elegimos **Flutter y Firebase** para la aplicación móvil, con el patrón **MVVM y repositorios**. Documentamos la responsabilidad de cada capa y cómo se comunican entre sí. Al registrar una compra, la pantalla recoge los datos, el controlador coordina la operación, el dominio calcula las cuotas y el repositorio gestiona la lectura y escritura en Firestore.

Esta separación permite comprobar los cálculos de reparto sin depender de una pantalla ni de una conexión a Firebase. También definimos cómo representar los datos, organizar las rutas y comunicar errores mediante los servicios de Firebase, sin mantener una API propia para el piloto.

En el diseño UML trabajamos distintas vistas de la misma operación. Los **casos de uso** muestran qué solicita el miembro del grupo. El **diagrama de clases e interfaces** recoge atributos, métodos y relaciones. Los **diagramas de secuencia y estados** permiten describir el orden de las operaciones y los cambios de estado de un pago. Por ejemplo, declarar una devolución y confirmar que se ha recibido son acciones diferentes.

[Visión general](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/arquitectura/4.1-vision-general.md) · [Patrón arquitectónico](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/arquitectura/4.2.1%20Patro%CC%81n%20arquitecto%CC%81nico.md) · [Componentes y módulos](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/arquitectura/4.2.2-componentes-y-modulos.md) · [Contrato de comunicación](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/arquitectura/4.2.3-contrato-de-comunicacion.md)

## 5. Diseño de la base de datos

Estudiamos cómo trasladar el modelo conceptual a **Cloud Firestore**. Diseñamos la organización de los datos en colecciones, documentos y subcolecciones. Un grupo puede tener varias listas y periodos. Cada ticket grupal conserva el autor, el comprador, sus líneas y las cuotas asignadas a cada integrante.

Decidimos guardar los importes en céntimos enteros y conservar el detalle de cada compra aunque la lista original cambie. El saldo se calcula a partir de los movimientos del periodo y los pagos confirmados. Así evitamos mantener una deuda independiente por cada pareja de usuarios.

Documentamos **22 consultas y 6 índices compuestos** para estudiar cómo recuperar los datos de grupos, listas, compras y pagos. También analizamos cómo adaptar la estructura existente y qué decisiones deben revisarse antes de migrar datos.

[Investigación de Firestore](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/5.1-InvestigacionFirebaseFirestore.md) · [Modelo de datos](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/5.2-DisenoBaseDeDatosFirestore.md) · [Consultas, índices y adaptación](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/5.3-ConsultasIndicesYAdaptacionFirestore.md)

## 6. Seguridad, privacidad y validaciones

Definimos cómo identificar al usuario mediante Firebase Authentication y cómo comprobar sus permisos para cada recurso mediante una matriz de acceso por roles. Distinguimos entre pertenecer a un grupo, administrarlo, registrar una compra y recibir un pago.

Por ejemplo, **solo el receptor puede confirmar que ha recibido una devolución**. El emisor puede declararla y el administrador puede gestionar el grupo, pero ninguno puede confirmar el cobro en nombre del receptor.

También documentamos la protección de los datos personales, las copias de seguridad y la gestión de secretos. Para las operaciones sensibles planteamos dos controles. La aplicación avisa de los errores antes de enviar los datos y las reglas de seguridad comprueban los permisos al intentar guardarlos.

[Autenticación y matriz de permisos](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/6.1-AutenticacionYMatrizRBAC.md) · [Protección de datos y secretos](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/ProteccionDatosYSecretos.md) · [Errores y validaciones](https://github.com/siarheilukashou25-maker/Proyecto_Intermodular-By-Me-Too/blob/3c37e0958ee4822848995ef3d82f9e9570c0b770/docs/Sprints/Sprint4/6.3%20Disen%CC%83o%20de%20gestio%CC%81n%20de%20errores%20y%20validaciones%20.md)

## Ejemplo conjunto · Una compra de 20 €

Utilizamos el ejemplo del modelo de datos para revisar si las reglas de reparto y los permisos encajan. **Pablo registra el ticket y Siarhei adelanta los 20 €**. La leche se reparte entre tres personas, el pan entre las cuatro y el jabón corresponde únicamente a Elías.

| Producto | Pablo | Siarhei | Elías | Roberto | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| Leche | 3,34 € | 3,33 € | — | 3,33 € | 10,00 € |
| Pan | 1,00 € | 1,00 € | 1,00 € | 1,00 € | 4,00 € |
| Jabón | — | — | 6,00 € | — | 6,00 € |
| **Parte de cada persona** | **4,34 €** | **4,33 €** | **7,00 €** | **4,33 €** | **20,00 €** |

Al dividir los 10 € de la leche entre tres queda un céntimo. El orden alfabético de los participantes determina que se asigne a Pablo. Guardamos el orden utilizado para que un cambio de nombre posterior conserve el reparto original.

A Siarhei le corresponden 4,33 € de los 20 € que adelantó. Por tanto, debe recuperar **15,67 €**. Las deudas de Pablo, Elías y Roberto suman exactamente esa cantidad.

Si Pablo declara una devolución de 2 €, su deuda permanece en 4,34 € hasta que Siarhei confirme la recepción. Una vez confirmada, Pablo debe **2,34 €** y a Siarhei le quedan **13,67 €** por recuperar. Este ejemplo nos permitió comprobar sobre el papel tanto el cálculo como la autorización del pago.

## Balance del sprint

El principal resultado fue acordar cómo se relacionan las necesidades de los usuarios, las reglas de negocio y las decisiones técnicas. Ahora podemos seguir una compra desde su registro hasta la liquidación e indicar qué datos intervienen, quién puede modificarlos y qué resultado esperamos.

Antes de implementar el diseño debemos completar la trazabilidad de las ampliaciones, decidir cómo almacenar las cuotas y los totales por integrante y revisar la migración de los datos existentes. La comprobación de los índices, la sincronización entre dos sesiones y los permisos en el emulador queda como trabajo de validación técnica.

El trabajo aporta evidencias para el **módulo 0492**. La definición de requisitos y restricciones contribuye al RA1, criterio 1.f. La investigación, la delimitación del alcance, la documentación técnica y la planificación de las comprobaciones contribuyen al RA2, criterios 2.a, 2.d, 2.h y 2.i.

