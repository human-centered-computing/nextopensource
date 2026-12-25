[English](README.md) · [Türkçe](README.tr.md) · [Deutsch](README.de.md) · [العربية](README.ar.md) · [Kurmancî](README.ku.md) · [Español](README.es.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md)

# NextOpenSource

## Qué es NextOpenSource?

Espacio independiente de NextLife para la adaptación de software de origen y código abierto, al servicio de todos los proyectos HCC. Compara software reutilizable, repositorios Core y desarrollo propio; documenta procedencia, compatibilidad de licencias, mantenimiento, seguridad y límites de adaptación.

Espacio público de Core y documentación. No implica servicio operativo, agentes desplegados, permisos, resultados verificados ni aplicación automatizada.

## Función y normas de trabajo

La función **Especialista en código abierto** en [NextDeveloper](https://github.com/human-centered-computing/nextdeveloper) actúa aquí como persona, IA o actor híbrido autorizado. Siguen siendo necesarios la responsabilidad humana, la revisión independiente y la aprobación humana.

- Registra la URL de origen, el commit o etiqueta exactos, la licencia, los avisos, el estado de mantenimiento y las pruebas de dependencias.
- Compara el Core existente, alternativas de origen, extensiones o adaptadores y desarrollo propio. Evalúa costes y beneficios para las personas.
- Conserva el historial, los créditos y las licencias del origen; distingue los cambios de Core de los datos localizados, la presentación y el valor original del producto.
- Documenta parches, estrategia de actualización, contratos y límites de licencia y seguridad. Envía la comprobación independiente a NextSecurity.

NextRoadmap custodia los análisis aprobados; NextOpenSource, las evaluaciones detalladas y la procedencia. La [Core](Core/README.md) es el lugar compartido para importar código de origen autorizado, con un directorio por componente. Los repositorios Core y de producto independientes siguen siendo titulares de sus propias adaptaciones: regístralos y enlázalos en lugar de crear copias competidoras. No se autorizan automáticamente bifurcaciones, lanzamientos, licencias ni integraciones.

## Espacios de proyecto y flujo de trabajo

- Lee primero el análisis aprobado de [NextRoadmap](https://github.com/human-centered-computing/nextroadmap) y las políticas de HCC aplicables. Usa [la plantilla del registro](templates/WORKSPACE.md).
- Registra alcance, función, responsable humano, revisión exacta de la fuente, pruebas, decisiones, limitaciones, criterios de aceptación medibles y beneficio para las personas, revisión independiente y autorización humana requerida. Presenta cambios delimitados mediante PR revisables.
- No incluyas secretos, datos personales ni pruebas confidenciales en el historial ordinario de Git. Enlaza las pruebas con acceso controlado cuando se autorice. No te autoapruebes, no amplíes el alcance sin comunicarlo ni afirmes resultados de pruebas sin pruebas documentadas.

## Biblioteca Core

La biblioteca [Core](Core/README.md) conserva código abierto reutilizable de terceros y sus registros de procedencia cuando se autorizan las importaciones. Separa las versiones de origen de las adaptaciones de HCC, los datos localizados y la presentación del producto. El primer componente registrado es [NextID-Core](Core/NextID-Core/README.md), una instantánea exacta y fijada del código original de Keycloak.

## Proyectos

- [NextData](NextData/README.md) — PostgreSQL, ClickHouse y Apache Parquet.

## Política común

[Normas de ingeniería](https://github.com/human-centered-computing/.github/blob/main/ENGINEERING-STANDARDS.md) · [Gobernanza de IA](https://github.com/human-centered-computing/.github/blob/main/AI-GOVERNANCE.md) · [Seguridad](https://github.com/human-centered-computing/.github/blob/main/SECURITY.md)

El inglés es la fuente canónica. La publicación y las licencias futuras requieren revisión. No se implica una publicación ni una concesión de licencia.
