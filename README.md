REPORTE DE ACTIVIDAD
UNIDAD 2: RESOLUCIÓN DE PROBLEMAS Y PROGRAMACIÓN

Implementación de ejercicios ASP en SWI-Prolog

Materia: Razonamiento y Representación del Conocimiento

Entorno: SWI-Prolog

## 1. Introducción

En esta actividad se trabajaron los ejercicios de programación incluidos en la Unidad 2, originalmente planteados mediante Answer Set Programming (ASP) y Clingo. Para estudiar y ejecutar las ideas principales en SWI-Prolog, se adaptaron las reglas, hechos y consultas a la sintaxis y mecanismos de Prolog. El programa reúne los ejercicios en un menú interactivo que permite ejecutar cada apartado de manera independiente.

## 2. Objetivo

Implementar y organizar en SWI-Prolog los ejercicios de la unidad, aplicando hechos, reglas, relaciones, operaciones aritméticas, recursividad, generación de combinaciones y restricciones, además de representar la lógica básica de un tablero de Tic Tac Toe.

## 3. Desarrollo de los ejercicios

### Ejercicio 1. Clasificación del clima

Se declararon hechos ciudad/2 con las temperaturas indicadas en el PDF. Las reglas templado/1 y calido/1 clasifican las ciudades usando comparaciones estrictas: temperatura menor que 25 y mayor que 25, respectivamente. Las ciudades con exactamente 25 °C no se clasifican en ninguno de los dos grupos.

La consulta permite listar las ciudades que cumplen cada condición. Se utiliza forall/2 para recorrer las soluciones y mostrarlas.

### Ejercicio 2. Relaciones familiares

Se definieron hechos padre/2 y una regla hijo(X,Y) :- padre(Y,X), que invierte el orden de los argumentos para expresar la relación hijo respecto del padre.

La regla se interpreta como: X es hijo de Y si Y figura como padre de X en los hechos. El ejercicio demuestra cómo una relación puede inferirse a partir de otra.

### Ejercicio 3. Aritmética

Se implementaron cuatro predicados para respetar los rangos de los incisos del PDF: p3a/2 (N de 0 a 10), p3b/2 (N de 1 a 11), p3c/2 (N de 1 a 10) calculando N²+N+41; y p3d/2, que genera N de 1 a 4 y M=2*N.

Se emplea between/3 para enumerar valores dentro de rangos y is para evaluar expresiones aritméticas.

### Ejercicio 4. Ground atoms

Se generaron los átomos del inciso a usando M=(-1)^N para N de 0 a 4 y del inciso b mediante N de 1 a 4 y M de 1 hasta N.

El ejercicio ilustra cómo los rangos numéricos y las expresiones aritméticas pueden generar instancias concretas de un predicado.

### Ejercicio 5. Polinomio parametrizado

Se definió polinomio/6 para calcular a*N²+b*N+c, usando coeficientes como parámetros y un rango de N que va de 0 a Nmax. El menú presenta un ejemplo con a=1, b=1 y c=41.

La parametrización permite reutilizar el predicado con diferentes coeficientes y límites.

### Ejercicio 6. parent, father y mother

Se declararon los hechos father(juan,maria) y mother(pedro,ana), junto con dos reglas parent/2: una deriva la relación a partir de father/2 y otra a partir de mother/2.

Se muestra la definición de un predicado mediante varias cláusulas, que permiten obtener resultados a partir de diferentes fuentes de conocimiento.

### Ejercicio 7. Números primos

Se implementó compuesto/1 para identificar números mayores que uno que tengan un divisor entre 2 y N-1. primo/1 establece el caso 2 y define los números mayores mediante la negación por fallo del predicado compuesto/1.

El programa recorre los valores del 2 al 100 y muestra los que se consideran primos. El corte en compuesto/1 detiene la búsqueda una vez que encuentra un divisor.

### Ejercicio 8. Factorial

Se implementó factorial/2 mediante un caso base factorial(0,1) y una regla recursiva que calcula N multiplicado por el factorial de N-1. El menú muestra el factorial de 5.

Se demuestra la recursividad: una operación se reduce a un caso más pequeño hasta alcanzar el caso base.

### Ejercicio 9. Choice rule

Se declararon seis candidatos y se generaron combinaciones de tres mediante combinacion3/3. Las comparaciones de orden A@<B y B@<C evitan repetir las mismas combinaciones en distinto orden.

Esta enumeración representa las selecciones de exactamente tres candidatos, sin duplicados por permutación, pero no es un solver ASP ni calcula modelos estables de Clingo.

### Ejercicio 10. Constraint

El constraint del PDF excluye el caso en que p(a) y q(b) están ambos ausentes. En la adaptación se enumeran explícitamente tres modelos permitidos: [p(a)], [q(b)] y [p(a),q(b)].

La representación muestra los modelos que satisfacen la restricción; el modelo vacío queda excluido. Es una enumeración explicativa de los resultados, no una búsqueda automática de modelos estables.

### Ejercicio 11. Modelos y restricciones

Para el primer inciso, el constraint sobre p(2*X) excluye las instancias pares y se enumeran los subconjuntos de p(1), p(3), p(5), p(7) y p(9), mediante un predicado recursivo subconjunto/2. Para el segundo inciso, se define p(1,1) y q(X) se deriva para X=1..2 cuando no existe p(X,_).

El resultado de q/1 es q(2), porque p(1,1) impide derivar q(1), mientras que no hay hecho p(2,_). La generación de subconjuntos representa las combinaciones posibles de los átomos impares.

### Ejercicio 12. Tic Tac Toe

Se representan las casillas ocupadas mediante casilla/3 y se definen reglas gana/1 para filas, columnas y diagonales. El programa consulta si alguno de los jugadores tiene una línea de tres.

La orientación de las coordenadas debe coincidir con la figura del PDF. La versión comentada inicial necesita corregir las posiciones de X para reflejar el tablero: X en (3,3) y (1,1), O en (2,2), si se usa fila 1 en la parte inferior y fila 3 en la parte superior.

## 4. Corrección que debe realizarse en el ejercicio 12

Al revisar la orientación de las coordenadas en la figura del PDF (página 7), las X aparecen en las esquinas superior derecha e inferior izquierda, y O en el centro. Si las filas se numeran de abajo hacia arriba (1 abajo, 2 centro, 3 arriba) y las columnas de izquierda a derecha (1, 2, 3), los hechos correspondientes son:

casilla(3,3,x).
casilla(2,2,o).
casilla(1,1,x).

Estas posiciones forman la diagonal principal con X. En consecuencia, el predicado gana(x) debe reconocer a X como ganador en el tablero ilustrado. Esta corrección es importante para que el código refleje la figura y no reporte una partida sin ganador.

## 5. Diferencias entre ASP/Clingo y Prolog

Aunque ambos paradigmas son declarativos y permiten expresar conocimiento mediante reglas, su comportamiento y mecanismos de inferencia no son idénticos. Clingo utiliza semántica de modelos estables y choice rules y constraints propios de ASP. SWI-Prolog utiliza un mecanismo de resolución basado en cláusulas y búsqueda. Por ello, los ejercicios 9, 10 y 11 se adaptan mediante enumeración explícita, predicados y restricciones lógicas, en lugar de reproducir el cálculo de modelos estables de Clingo.

## 6. Conclusión

La actividad permitió practicar la representación de hechos y reglas, la consulta de relaciones, el uso de rangos y cálculos aritméticos, la recursividad, la enumeración de combinaciones y la detección de patrones en un tablero. Organizar los ejercicios en un menú facilita probar cada solución y estudiar los predicados de forma independiente. La adaptación también permitió identificar que, para representar con precisión algunos ejercicios de ASP en Prolog, es necesario explicitar la enumeración de alternativas y tener en cuenta las diferencias entre ambos sistemas.
