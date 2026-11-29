# 04. Diseño del frontal y experiencia de usuario: De los datos y modelos a una experiencia útil para el usuario

## 1. Utilidad y valor del producto

Kefera es una plataforma digital orientada al sector de la restauración que busca mejorar la experiencia de los clientes y facilitar la gestión de los pedidos.

A través de un código QR, los clientes pueden acceder a la carta digital, consultar los productos, conocer sus características y realizar pedidos de una forma sencilla e intuitiva.

El proyecto también incorpora técnicas de Data Science para aportar un valor añadido a la experiencia. A partir del análisis del catálogo y de las características de los productos, se plantea un sistema de recomendaciones que permita mostrar opciones similares y sugerencias complementarias.

Además, Kefera contempla la posibilidad de dividir la cuenta entre los comensales, facilitando el reparto de los productos consumidos por cada persona.

El objetivo es reunir en una misma plataforma la consulta de la carta, la selección de productos, las recomendaciones y la gestión del pedido.

## 2. Flujo de usuario

El flujo de usuario se ha diseñado para que cualquier cliente pueda utilizar la aplicación sin necesidad de conocimientos técnicos.

El recorrido principal consta de cinco pasos:

1. **Carta digital:** el cliente accede mediante el código QR y consulta las distintas categorías de productos.
2. **Detalle del producto:** selecciona un producto y puede consultar su descripción, precio, calorías y tiempo de preparación.
3. **Recomendaciones:** la aplicación muestra productos similares y posibles complementos que pueden resultar interesantes.
4. **Pedido:** el cliente revisa los productos seleccionados, modifica las cantidades y confirma el pedido.
5. **División de cuenta:** los comensales pueden repartir el importe del pedido asignando los productos a cada persona.

Este recorrido permite que el cliente tenga el control durante todo el proceso, desde que consulta la carta hasta que finaliza la gestión de su pedido.

## 3. Diseño del frontal

La propuesta visual mantiene la identidad de Kefera, basada en una estética egipcia con predominio del negro y detalles dorados.

Se ha buscado un diseño elegante y visual, pero también funcional, dando prioridad a las imágenes de los productos, la información importante y la facilidad de navegación.


El mockup recoge las cinco pantallas principales:

- **Carta digital:** muestra las categorías disponibles y permite explorar el catálogo.
- **Detalle del producto:** presenta la información del producto seleccionado y la opción de añadirlo al pedido.
- **Recomendaciones:** muestra una propuesta similar y otra complementaria.
- **Resumen del pedido:** permite revisar los productos seleccionados, sus cantidades y el importe total.
- **División de cuenta:** permite organizar el reparto de los productos y del importe entre los comensales.

![Diseño de las cinco pantallas de Kefera](mockup_kefera_5_pantallas.png)

## 4. Experiencia de usuario

La experiencia de usuario se ha planteado teniendo en cuenta la sencillez, la claridad y la accesibilidad.

Se han considerado los siguientes aspectos:

- **Claridad de la información:** los precios, descripciones y características de los productos aparecen de forma organizada.
- **Navegación sencilla:** las distintas secciones permiten avanzar por el proceso sin pasos innecesarios.
- **Diseño visual:** se mantiene una identidad gráfica coherente con la marca Kefera.
- **Recomendaciones:** se diferencian los productos similares de las propuestas complementarias para que el usuario entienda el motivo de cada sugerencia.
- **Gestión del pedido:** el cliente puede revisar los productos y sus cantidades antes de confirmar.
- **División de cuenta:** se facilita el reparto de los productos entre los comensales, evitando tener que realizar los cálculos manualmente.

También es importante contemplar posibles errores o situaciones en las que no existan recomendaciones disponibles. En esos casos, la aplicación debería permitir continuar con el pedido sin bloquear la navegación.

Por otra parte, los datos nutricionales y los tiempos de preparación deberán revisarse y mantenerse actualizados para evitar mostrar información incorrecta.

## 5. Continuidad hacia el MVP final

El diseño propuesto servirá como referencia para el desarrollo del MVP funcional de Kefera.

Las funcionalidades prioritarias que se pretenden integrar son:

- Acceso a la carta digital mediante código QR.
- Consulta de categorías y productos.
- Visualización de la información de cada producto.
- Incorporación de un sistema de recomendaciones.
- Gestión y revisión del pedido.
- División de la cuenta entre los comensales.

En la parte de Data Science, el proyecto ya cuenta con un proceso de preparación de datos organizado en las capas Raw, Silver y Gold, además de un análisis de segmentación mediante K-Means.

También se ha realizado un experimento de recomendaciones utilizando la distancia euclídea sobre variables estandarizadas como el precio, las calorías y el tiempo de preparación. Por ejemplo, tomando la hamburguesa Cleopatra como referencia, Bastet aparece como una de las alternativas más similares.

Las recomendaciones complementarias se plantean inicialmente mediante reglas de negocio, diferenciándolas del cálculo de similitud. De esta manera, se evita atribuir al modelo resultados que todavía no genera.

Como mejoras futuras, se plantea integrar el modelo de recomendaciones en el frontal, utilizar datos reales de pedidos para mejorar las sugerencias y ampliar las posibilidades de personalización según las preferencias de los clientes.

En definitiva, esta propuesta busca conectar el trabajo realizado en el análisis de datos y el Machine Learning con una aplicación práctica, acercando los resultados técnicos a una experiencia útil y sencilla para el usuario.