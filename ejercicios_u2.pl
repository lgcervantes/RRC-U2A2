/************************************************************************
* Actividad: Unidad 2 - Resolución de Problemas y Programación
* Implementación en SWI-Prolog de los ejercicios del PDF (ASP/Clingo)
*
* Esta versión incluye comentarios explicativos para estudiar y justificar
* las reglas. Prolog no calcula modelos estables como Clingo: en los
* ejercicios 9, 10 y 11 se simulan/representan los resultados esperados.
************************************************************************/

% =========================
% MENU PRINCIPAL
% =========================

menu :-
    repeat,                  % Repite el menú hasta que se seleccione salir.
    nl,                      % Imprime una línea en blanco.
    writeln('====================================='),
    writeln(' MENU DE EJERCICIOS'),
    writeln('====================================='),
    writeln('1. Clima'),
    writeln('2. Relaciones familiares'),
    writeln('3. Ejercicio aritmetico (incisos a-d)'),
    writeln('4. Ground atoms'),
    writeln('5. Polinomio parametrico'),
    writeln('6. Parent/Father/Mother'),
    writeln('7. Numeros primos'),
    writeln('8. Factorial'),
    writeln('9. Choice rule: elegir 3'),
    writeln('10. Restriccion ASP'),
    writeln('11. Modelos y restricciones'),
    writeln('12. Tic Tac Toe (tablero del PDF)'),
    writeln('0. Salir'), nl,
    write('Seleccione una opcion: '),
    read(Op),                 % Lee la opción que escribe el usuario.
    ejecutar(Op),             % Ejecuta el predicado asociado a esa opción.
    Op = 0, !.                % Si fue 0, corta repeat y termina el menú.

% Cada cláusula de ejecutar/1 dirige una opción hacia su ejercicio.
% El corte (!) evita que Prolog intente otras cláusulas al elegir una opción.
ejecutar(1) :- !, ejercicio1.
ejecutar(2) :- !, ejercicio2.
ejecutar(3) :- !, ejercicio3.
ejecutar(4) :- !, ejercicio4.
ejecutar(5) :- !, ejercicio5.
ejecutar(6) :- !, ejercicio6.
ejecutar(7) :- !, ejercicio7.
ejecutar(8) :- !, ejercicio8.
ejecutar(9) :- !, ejercicio9.
ejecutar(10) :- !, ejercicio10.
ejecutar(11) :- !, ejercicio11.
ejecutar(12) :- !, ejercicio12.
ejecutar(0) :- !, writeln('Fin del programa.').
ejecutar(_) :- writeln('Opcion invalida.'). % Caso para opciones no reconocidas.

% =========================
% EJERCICIO 1: CLIMA
% PDF: templado si T < 25; cálido si T > 25.
% =========================

% Hechos: ciudad(Nombre,Temperatura).
ciudad(cdmx,24).
ciudad(puebla,24).
ciudad(leon,25).
ciudad(san_luis_potosi,27).
ciudad(aguascalientes,25).
ciudad(guadalajara,25).
ciudad(monterrey,36).
ciudad(ciudad_juarez,29).

% Una ciudad es templada cuando su temperatura es estrictamente menor a 25.
templado(C) :- ciudad(C,T), T < 25.

% Una ciudad es cálida cuando su temperatura es estrictamente mayor a 25.
calido(C) :- ciudad(C,T), T > 25.

% Presenta las ciudades que cumplen cada condición.
ejercicio1 :-
    nl,
    writeln('--- CIUDADES TEMPLADAS (<25) ---'),
    forall(templado(C),writeln(C)), % forall muestra cada ciudad templada.
    nl,
    writeln('--- CIUDADES CALIDAS (>25) ---'),
    forall(calido(C),writeln(C)),   % forall muestra cada ciudad cálida.
    nl,
    writeln('Las ciudades con exactamente 25 grados no entran en ninguna categoria.').

% =========================
% EJERCICIO 2: RELACIONES FAMILIARES
% Regla del PDF: hijo(X,Y) :- padre(Y,X).
% =========================

% Hechos padre(Persona que es padre,Persona que es hijo/a).
padre(ana,juan).
padre(juan,karina).
padre(juan,dany).

% Invierte el orden de los argumentos para consultar quién es hijo de quién.
% X es hijo de Y cuando Y aparece como padre de X.
hijo(X,Y) :- padre(Y,X).

% Recorre todas las relaciones hijo/2 existentes y las imprime.
ejercicio2 :-
    nl,
    writeln('--- RELACIONES HIJO-PADRE ---'),
    forall(
        hijo(H,P),               % Busca cada hijo H y su padre P.
        (write(H),                % Imprime el nombre del hijo.
         write(' es hijo de '),   % Imprime el texto explicativo.
         writeln(P))              % Imprime el padre y termina la línea.
    ).

% =========================
% EJERCICIO 3: ARITMÉTICO
% PDF: cuatro rangos/reglas para N^2+N+41 y M=2*N.
% =========================

% Inciso a: N toma valores de 0 a 10 inclusive.
p3a(N,R) :- between(0,10,N), R is N*N+N+41.

% Inciso b: N toma valores de 1 a 11 inclusive.
p3b(N,R) :- between(1,11,N), R is N*N+N+41.

% Inciso c: N es mayor que 0 y menor o igual que 10 (1 a 10).
p3c(N,R) :- between(1,10,N), R is N*N+N+41.

% Inciso d: N va de 1 a 4 y M es el doble de N.
p3d(N,M) :- between(1,4,N), M is 2*N.

% Ejecuta e imprime los cuatro incisos.
ejercicio3 :-
    nl,
    writeln('--- 3a: N=0..10, N*N+N+41 ---'),
    forall(p3a(N,R),(write(N),write(' -> '),writeln(R))), % Imprime N y resultado.
    nl,
    writeln('--- 3b: N=1..11, N*N+N+41 ---'),
    forall(p3b(N,R),(write(N),write(' -> '),writeln(R))),
    nl,
    writeln('--- 3c: N=1..10, N*N+N+41 ---'),
    forall(p3c(N,R),(write(N),write(' -> '),writeln(R))),
    nl,
    writeln('--- 3d: N=1..4, M=2*N ---'),
    forall(p3d(N,M),                    % Genera cada pareja N,M.
           (write('p('),write(M),write(','),write(N),writeln(')'))). % Imprime p(M,N).

% =========================
% EJERCICIO 4: GROUND ATOMS
% Genera los conjuntos de átomos indicados en el PDF.
% =========================

% Inciso a: N=0..4 y M=(-1)^N.
ground_a(N,M) :- between(0,4,N), M is (-1)**N.

% Inciso b: N=1..4 y M toma los valores de 1 hasta N.
ground_b(N,M) :- between(1,4,N), between(1,N,M).

% Imprime los átomos p(N,M) producidos por ambos incisos.
ejercicio4 :-
    nl,
    writeln('--- INCISO A: p(N,(-1)^N), N=0..4 ---'),
    forall(ground_a(N,M),writeln(p(N,M))),
    nl,
    writeln('--- INCISO B: p(N,M), N=1..4, M=1..N ---'),
    forall(ground_b(N,M),writeln(p(N,M))).

% =========================
% EJERCICIO 5: POLINOMIO PARAMÉTRICO
% Regla general: a*N^2+b*N+c.
% =========================

% A,B,C son coeficientes; Nmax establece el límite del rango.
% N se genera de 0 a Nmax, y R calcula el resultado aritmético.
polinomio(A,B,C,Nmax,N,R) :-
    between(0,Nmax,N),
    R is A*N*N+B*N+C.

% Muestra un ejemplo con los coeficientes 1,1,41 y N de 0 a 10.
ejercicio5 :-
    nl,
    writeln('--- POLINOMIO PARAMETRICO: a*N*N+b*N+c ---'),
    writeln('Ejemplo con a=1, b=1, c=41 y N=0..10:'),
    forall(polinomio(1,1,41,10,N,R),
           (write('N='),write(N),write(' -> '),writeln(R))).

% =========================
% EJERCICIO 6: DEFINICIONES parent/father/mother
% =========================

% Hechos: father(Persona que es padre,Persona descendiente).
father(juan,maria).

% Hecho: mother(Persona que es madre,Persona descendiente).
mother(pedro,ana).

% parent/2 se cumple si existe un hecho father/2 correspondiente.
parent(X,Y) :- father(X,Y).

% parent/2 también se cumple si existe un hecho mother/2 correspondiente.
parent(X,Y) :- mother(X,Y).

% Imprime todas las relaciones parent que se pueden inferir.
ejercicio6 :-
    nl,
    writeln('--- PARENT ---'),
    forall(parent(X,Y),writeln(parent(X,Y))).

% =========================
% EJERCICIO 7: NÚMEROS PRIMOS
% =========================

% N es compuesto si es entero mayor que 1 y tiene divisor entre 2 y N-1.
% El corte (!) detiene la búsqueda una vez encontrado un divisor.
compuesto(N) :-
    integer(N),
    N>1,
    Limite is N-1,
    between(2,Limite,D),
    0 is N mod D,
    !.

% El número 2 es primo; se declara explícitamente como caso base.
primo(2).

% Para N>2, N es primo si no se logra demostrar que sea compuesto.
primo(N) :-
    integer(N),
    N>2,
    \+ compuesto(N).

% Muestra los números primos que se encuentran entre 2 y 100.
ejercicio7 :-
    nl,
    writeln('--- NUMEROS PRIMOS DEL 2 AL 100 ---'),
    forall((between(2,100,N),primo(N)),writeln(N)).

% =========================
% EJERCICIO 8: FACTORIAL
% =========================

% Caso base: el factorial de 0 es 1.
factorial(0,1).

% Caso recursivo: N! = N * (N-1)! para enteros positivos.
factorial(N,F) :-
    integer(N),               % Verifica que N sea entero.
    N>0,                      % Limita la regla a valores positivos.
    N1 is N-1,                 % Calcula el número anterior.
    factorial(N1,F1),           % Obtiene recursivamente el factorial anterior.
    F is N*F1.                  % Multiplica N por el factorial anterior.

% Calcula y muestra el factorial de 5, como ejemplo del PDF.
ejercicio8 :-
    nl,
    factorial(5,F),
    write('Factorial de 5 = '),
    writeln(F).

% =========================
% EJERCICIO 9: CHOICE RULE
% ASP: elegir exactamente 3 elementos de la lista de candidatos.
% En Prolog enumeramos las combinaciones de tres sin repetir ni reordenar.
% =========================

% Conjunto de candidatos disponible.
candidato(ann).
candidato(bob).
candidato(carol).
candidato(dan).
candidato(elaine).
candidato(fred).

% Selecciona tres candidatos distintos.
% A@<B y B@<C ordenan los nombres para evitar permutaciones duplicadas.
combinacion3(A,B,C) :-
    candidato(A),
    candidato(B),
    candidato(C),
    A@<B,
    B@<C.

% Imprime cada combinación posible de exactamente tres candidatos.
ejercicio9 :-
    nl,
    writeln('--- COMBINACIONES DE EXACTAMENTE 3 CANDIDATOS ---'),
    forall(combinacion3(A,B,C),writeln([A,B,C])).

% =========================
% EJERCICIO 10: CONSTRAINT ASP
% Constraint: :- not p(a), not q(b).
% Se descarta cualquier modelo en el que falten ambos átomos.
% =========================

% Representación explícita de los tres modelos que satisfacen la restricción.
modelo10([p(a)]).              % El modelo contiene p(a), por lo que satisface.
modelo10([q(b)]).              % El modelo contiene q(b), por lo que satisface.
modelo10([p(a),q(b)]).          % El modelo contiene ambos átomos.

% Muestra los modelos permitidos y explica por qué se descarta el vacío.
ejercicio10 :-
    nl,
    writeln('--- MODELOS QUE SATISFACEN EL CONSTRAINT ---'),
    forall(modelo10(M),writeln(M)),
    writeln('El modelo vacio se descarta: no contiene p(a) ni q(b).').

% =========================
% EJERCICIO 11: MODELOS Y RESTRICCIONES
% =========================

% El choice rule p(1..10) permite elegir los átomos p(1)...p(10).
% El constraint :- p(2*X). descarta los átomos p con valores pares.
% En consecuencia, quedan disponibles p(1),p(3),p(5),p(7),p(9).

% Lista de los cinco átomos impares que pueden aparecer en los modelos.
lista_impares([p(1),p(3),p(5),p(7),p(9)]).

% Subconjunto vacío: se puede generar una selección sin elementos.
subconjunto([],[]).

% Regla: se incluye el primer elemento y se genera un subconjunto del resto.
subconjunto([X|Xs],[X|Ys]) :- subconjunto(Xs,Ys).

% Regla: se omite el primer elemento y se genera un subconjunto del resto.
subconjunto([_|Xs],Ys) :- subconjunto(Xs,Ys).

% Segundo inciso: hecho p(1,1).
p11(1,1).

% q(X) se obtiene para X=1..2 si no existe p(X,_).
% Como existe p(1,1), q(1) no se deriva; q(2) sí se deriva.
q11(X) :- between(1,2,X), \+ p11(X,_).

% Muestra todos los subconjuntos de los átomos impares (32 combinaciones).
% Después muestra el hecho p(1,1) y la consulta q(X), que produce q(2).
ejercicio11 :-
    nl,
    writeln('--- 11a: SUBCONJUNTOS DE p(1),p(3),p(5),p(7),p(9) ---'),
    lista_impares(L),
    forall(subconjunto(L,M),writeln(M)),
    nl,
    writeln('--- 11b: HECHO p(1,1) Y q(X) ---'),
    writeln(p(1,1)),
    forall(q11(X),writeln(q(X))).

% =========================
% EJERCICIO 12: TIC TAC TOE
% Representa las casillas marcadas en el tablero del PDF (página 7).
% Coordenadas (fila,columna): X en (3,1) y (1,3); O en (2,2).
% =========================

% Hechos que representan únicamente las casillas ocupadas.
casilla(3,1,x).                 % X en la fila superior, columna izquierda.
casilla(2,2,o).                 % O en el centro del tablero.
casilla(1,3,x).                 % X en la fila inferior, columna derecha.

% Gana J si ocupa las tres casillas de una misma fila.
gana(J) :- casilla(F,1,J), casilla(F,2,J), casilla(F,3,J).

% Gana J si ocupa las tres casillas de una misma columna.
gana(J) :- casilla(1,C,J), casilla(2,C,J), casilla(3,C,J).

% Gana J si ocupa la diagonal que va de arriba izquierda a abajo derecha.
gana(J) :- casilla(1,1,J), casilla(2,2,J), casilla(3,3,J).

% Gana J si ocupa la diagonal que va de arriba derecha a abajo izquierda.
gana(J) :- casilla(1,3,J), casilla(2,2,J), casilla(3,1,J).

% Busca si existe un ganador; si no, informa que no se detecta ganador.
ejercicio12 :-
    nl,
    writeln('--- TIC TAC TOE: TABLERO DEL PDF ---'),
    ( once(gana(J))              % once/1 toma la primera solución ganadora.
      -> write('Ganador: '),writeln(J)
      ;  writeln('No hay ganador en el tablero mostrado (posible empate/partida incompleta).')
    ).
