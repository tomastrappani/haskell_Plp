import Data.List (nub) -- Ejercicio 9.iv 

{--
-- Ej 1 Considerar las siguientes definiciones de funciones:

    -- max2 (x, y) | x >= y = x
                   | otherwise = y
    -- normaVectorial (x, y) = sqrt (x^2 + y^2)
    -- subtract = flip (-)
    -- predecesor = subtract 1
    -- evaluarEnCero = \f -> f 0
    -- dosVeces = \f -> f . f
    -- flipAll = map flip
    -- flipRaro = flip flip

1.1 ¿Cuál es el tipo de cada función? (Suponer que todos los números son de tipo Float).
1.2 Indicar cuáles de las funciones anteriores no están currificadas. 
Para cada una de ellas, definir la función currificada correspondiente. Recordar dar el tipo de la función.
--} 

max2 :: (Float, Float) -> Float
max2 (x, y) | x >= y = x
            | otherwise = y
max3Curry :: Float -> Float -> Float
max3Curry x y | x >= y = x
              | otherwise = y

normaVectorial :: (Float, Float) -> Float
normaVectorial (x, y) = sqrt(x^2 + y^2)

normaVectorial2Curry :: Float -> Float -> Float
normaVectorial2Curry x y = sqrt(x^2 + y^2)

subtract2 :: Float -> Float -> Float
subtract2 = flip (-)

predecesor :: Float -> Float
predecesor = subtract2 1

evaluarEnCero :: (Float -> b) -> b
evaluarEnCero = \f -> f 0

dosVeces :: (a -> a) -> a -> a
dosVeces = \f -> f . f

flipAll :: [(a -> b -> c)] -> [(b -> a -> c)]
flipAll = map flip

flipRaro :: b -> (a -> b -> c) -> a -> c
flipRaro = flip flip


{-- Ejercicio 2 
    -- i. Definir la función curry, que dada una función de dos argumentos, devuelve su equivalente currificada.
    -- ii. Definir la función uncurry, que dada una función currificada de dos argumentos, devuelve su versión no currificada equivalente. Es la inversa de la anterior.
    -- iii. ¿Se podría definir una función curryN, que tome una función de un número arbitrario de argumentos y devuelva su versión currificada?
--}
curry2 :: ((a, b) -> c) -> a -> b -> c
curry2 f = \x -> \y -> f (x, y)

uncurry2 :: (a -> b -> c) ->  ((a, b) -> c)
uncurry2 f = \(x, y) -> f x y
-- No se puede hacer una funcion curryN en Haskell todo debe tener un tipo exacto conocido en tiempo de compilación


{-- Ejercicio 3 Considerar las siguientes definiciones:

listaDesde x = x : (listaDesde (x+1))

esMultiploDe10 n = mod n 10 == 0

takeHastaMultiploDe10 [] = []
takeHastaMultiploDe10 (x:xs) = if esMultiploDe10 x then [] else x : (takeHastaMultiploDe10 xs)

    -- Mostrar paso a paso cómo reduce Haskell la expresión takeHastaMultiploDe10 (listaDesde 29)

RTA:
takeHastaMultiploDe10 (listaDesde 29)

*aplico listaDesde 29
takeHastaMultiploDe10 (29 : (listaDesde 30)

*aplico takeHastaMultiploDe10 (x <- 29 ; xs <- (listaDesde 30))
if esMultiploDe10 29 then [] else (29 : (takeHastaMultiploDe10 (listaDesde 30))

*aplico esMultiploDe10
if (mod 29 10 == 0) then [] else (29 : (takeHastaMultiploDe10 (listaDesde 30))

if (9 == 0) then [] else (29 : (takeHastaMultiploDe10 (listaDesde 30))

if FALSE then [] else (29 : (takeHastaMultiploDe10 (listaDesde 30))

29 : (takeHastaMultiploDe10 (listaDesde 30)

*aplico listaDesde 30
29 : (takeHastaMultiploDe10 (30 : (listaDesde 31)

*aplico takeHastaMultiploDe10 (x <- 30 ; xs <- (listaDesde 31))
29 : (if esMultiploDe10 30 then [] else 30 : (takeHastaMultiploDe10 (listaDesde 31)))

*aplico esMultiploDe10
29 : (if (mod 30 10 == 0) then [] else 30 : (takeHastaMultiploDe10 (listaDesde 31)))

29 : (if (0 == 0) then [] else 30 : (takeHastaMultiploDe10 (listaDesde 31)))

29 : (if TRUE then [] else 30 : (takeHastaMultiploDe10 (listaDesde 31)))

29 : ([]))

[29]
--}

listaDesde x = x : (listaDesde (x+1))

esMultiploDe10 n = mod n 10 == 0

takeHastaMultiploDe10 [] = []
takeHastaMultiploDe10 (x:xs) = if esMultiploDe10 x then [] else x : (takeHastaMultiploDe10 xs)


{-- Ejercicio 4  -- GENERACION INFINITA
Definir la lista infinita paresDeNat::[(Int,Int)], que contenga todos los pares de números naturales: (0,0), (0,1), (1,0), etc.
--}

paresDeNat :: [(Int,Int)]
paresDeNat = [(x,s-x) | s <-[0..], x <- [0..s]]

{-- Ejercicio 5
Una tripla pitagórica es una tripla (a, b, c) de enteros positivos tal que: a^2 + b^2 = c^2
La siguiente expresión intenta ser una definición de una lista (infinita) de triplas pitagóricas

pitagóricas :: [(Integer, Integer, Integer)]
pitagóricas = [(a, b, c) | a <- [1..], b <-[1..], c <- [1..], a^2 + b^2 == c^2]
Explicar por qué esta definición no es útil. Dar una definición mejor
--}
{--
RTA:
La definicion no es util porque diverge al quedarse atrapada buscando infinitamente en el último generador sin éxito.
La solución correcta es acotar los generadores internos (como a y b) usando el generador externo (c) para garantizar que cada paso de búsqueda sea finito

pitagóricas :: [(Integer, Integer, Integer)]
pitagóricas = [(a, b, c) | c <- [1..], a <- [1..c], b <-[1..c], a^2 + b^2 == c^2]
-- De la ultima condicion sabemos matematicamente que los resultados que buscamos son del estilo: a < c y b < c por eso podemos acortar
--}



{-- Ejercicio 6 ⋆
Escribir la función listasQueSuman :: Int -> [[Int]] que, dado un número natural n, devuelve todas las
listas de enteros positivos (es decir, mayores o iguales que 1) cuya suma sea n. Para este ejercicio se permite
usar recursión explícita. Pensar por qué la recursón utilizada no es estructural. (Este ejercicio no es de
generación infinita, pero puede ser útil para otras funciones que generen listas infinitas de listas)

listasQueSuman 3
[3] 
 [2,1] [1,2]
  [1,1,1]

listasQueSuman 4
[4]
 [1,3] [2,2] [3,1]
  [1,1,2] [1,2,1] [2,1,1]
   [1,1,1,1]

listasQueSuman 5
[5]
 [1,4] [2,3] [3,2] [4,1] 
  [1,2,2] [2,1,2] [2,2,1] [1,1,3] [1,3,1] [3,1,1]
   [1,1,1,2] [1,1,2,1] [1,2,1,1] [2,1,1,1]
    [1,1,1,1,1]
--}

listasQueSuman :: Int -> [[Int]]
listasQueSuman 0 = [[]]
listasQueSuman n = [x : xs | x <- [1..n], xs <- listasQueSuman (n - x)]


{-- Ejercicio 7 ⋆
Definir en Haskell una lista que contenga todas las listas finitas de enteros positivos (esto es, con elementos mayores o iguales que 1)
--}

listaDeListasPositivos :: [[Int]]
listaDeListasPositivos = [lista | n <- [1..], lista <- listasQueSuman n]


-- *********************ESQUEMAS DE RECURSION*********************
{-- Ejercicio 8 - 

    -- i. Definir utilizando map y filter:
    a) Una función que dada una lista de palabras devuelve una lista con aquellas que tienen menos de 5 letras.
    b) Una función que dada una lista de notas devuelve una lista de booleanos que indiquen si la nota está aprobada (es mayor a 6).
    c) Una función que dada una lista de números devuelve una lista que contiene solo los números pares elevados al cuadrado
--}


menosDeCinco :: [[Char]] -> [[Char]]
menosDeCinco = filter (menoresDeCinco)

menoresDeCinco :: [a] -> Bool
menoresDeCinco lista = length lista < 5

menosDeCincoOPTIMA :: [[Char]] -> [[Char]]
menosDeCincoOPTIMA = filter (\x -> length x < 5)

aprobados :: [Int] -> [Bool]
aprobados = map (>6)

paresPorDos :: [Int] -> [Int]
paresPorDos = map (^2) . (filter even)

{--
ii. Redefinir usando foldr las funciones sum, elem, (++), filter y map.
--}
sumaF :: Num a => [a] -> a
sumaF = foldr (+) 0

elemF :: Eq a => a -> [a] -> Bool
elemF e = foldr (\x rec -> e == x || rec) False

concatF :: [a] -> [a] -> [a]
concatF xs ys = foldr (\x acc -> x : acc) ys xs

filterFolder :: (a -> Bool) -> [a] -> [a]
filterFolder p = foldr (\x rec -> if p x then x : rec else rec) []

mapFolder :: (a -> b) -> [a] -> [b]
mapFolder f = foldr (\x rec -> f x : rec) []

{--
iii. Definir la función mejorSegún :: (a -> a -> Bool) -> [a] -> a, que devuelve el máximo elemento de la lista según una función de comparación, utilizando foldr1. 
Por ejemplo, maximum = mejorSegún (>).
--}

mejorSegun :: (a -> a -> Bool) -> [a] -> a
mejorSegun esMejor [x] = x
mejorSegun esMejor (x : xs) = 
    if esMejor x (mejorSegun esMejor xs)
    then x
    else mejorSegun esMejor xs


mejorSegun2 :: (a -> a -> Bool) -> [a] -> a
mejorSegun2 p = foldr1 (\x res -> if p x res then x else res) 

{--
iv. Definir la función sumasParciales :: Num a => [a] -> [a], que dada una lista de números devuelve otra de la misma longitud,
que tiene en cada posición la suma parcial de los elementos de la lista original desde la cabeza hasta la posición actual. 
Por ejemplo, sumasParciales [1,4,-1,0,5] ❀ [1,5,4,4,9].
--}

sumasParciales :: Num a => [a] -> [a]
sumasParciales [] = []
sumasParciales (x:xs) = x : sumasParciales (sumarPrimero x xs)

sumarPrimero :: Num a => a -> [a] -> [a]
sumarPrimero n [] = []
sumarPrimero n (x:xs) = n+x : xs

sumasParciales2 :: Num a => [a] -> [a]
sumasParciales2 lista = sumarAnterior 0 lista
    where 
        sumarAnterior ::  Num a => a -> [a] -> [a]
        sumarAnterior _ [] = []
        sumarAnterior n (x:xs) = n+x : (sumarAnterior (n+x) xs)

sumasParcialesFoldR :: Num a => [a] -> [a]
sumasParcialesFoldR = foldr (\x acc -> x : map (+x) acc) []
{--
sumasParcialesFoldR [1,4,-1,0,5]
Caso Base: []
Paso 1 (x = 5, acc = [])            => 5 : map (+5) []                      -> [5]
Paso 2 (x = 0, acc = [5])           =>  0 : map (+0) [5]  -> [0, 0+5]       -> [0,5]
Paso 3 (x = -1, acc = [0, 5])       => (-1) : map (+(-1)) [0,5]             -> [-1, -1, 4]
Paso 4 (x = 4, acc = [-1, -1, 4])   => 4 : map (+4) [-1, -1, 4]             -> [4, 3, 3, 8]
Paso 5 (x = 1, acc = [4, 3, 3, 8])  => 1 : map (+1) [4, 3, 3, 8]            -> [1, 5, 4, 4, 9]
--}

{--
v. Definir la función sumaAlt, que realiza la suma alternada de los elementos de una lista. 
Es decir, da como resultado: el primer elemento, menos el segundo, más el tercero, menos el cuarto, etc. Usar foldr.
--}
sumaAlt :: Num a => [a] -> a
sumaAlt [] = 0
sumaAlt (x:xs) = x + sumaAlt (map (*(-1)) xs)

sumaAltF :: Num a => [a] -> a
sumaAltF = foldr (\x acc -> x - acc) 0

sumaAltF2 :: Num a => [a] -> a
sumaAltF2 = foldr (-) 0

{--
vi. Hacer lo mismo que en el punto anterior, pero en sentido inverso (el último elemento menos el anteúltimo,
etc.). Pensar qué esquema de recursión conviene usar en este caso
--}

sumaAltInverso :: Num a => [a] -> a
sumaAltInverso = sumaAltF . reverse

sumaAltInverso2 :: Num a => [a] -> a
sumaAltInverso2 = foldl (\acc x -> x - acc) 0

sumaAltInverso3 :: Num a => [a] -> a
sumaAltInverso3 = foldl (flip (-)) 0

{--
vii. Definir la función componerTodas que, dada una lista de funciones, devuelve la composición de todas ellas. 
Ejemplo: componerTodas [flip mod 2, (+1), (*3)] ❀ 1
--}
componerTodas :: [a->a] -> (a -> a)
componerTodas = foldr (.) (id)

{-- Ejercicio 9
i. Definir la función permutaciones :: [a] -> [[a]], que dada una lista devuelve todas sus permutaciones. 
Se recomienda utilizar concatMap :: (a -> [b]) -> [a] -> [b], y también take y drop.
--}
insertarEnTodas :: a -> [a] -> [[a]]
insertarEnTodas x ys = map (\n -> take n ys ++ [x] ++ drop n ys) indices
    where indices = [0..length ys]

permutaciones :: [a] -> [[a]]
permutaciones [] = [[]]
permutaciones (x:xs) = concatMap (insertarEnTodas x) (permutaciones xs)

permutaciones2 :: [a] -> [[a]]
permutaciones2 = foldr (concatMap . insertarEnTodas) [[]]

{--
ii. Definir la función partes, que recibe una lista L y devuelve la lista de todas las listas formadas por los mismos elementos de L, en su mismo orden de aparición.
Ejemplo: partes [5, 1, 2] → [[], [5], [1], [2], [5, 1], [5, 2], [1, 2], [5, 1, 2]] (en algún orden).
--}

partes :: [Int] -> [[Int]]
partes [] = [[]]
partes (x:xs) = partes xs ++ map (x:) (partes xs)

partes2 :: [Int] -> [[Int]]
partes2 = foldr (\x rec -> rec ++ map (x:) rec) [[]]

{--
iii. Definir la función prefijos, que dada una lista, devuelve todos sus prefijos.
Ejemplo: prefijos [5, 1, 2] → [[], [5], [5, 1], [5, 1, 2]]
--}

prefijos :: [a] -> [[a]]
prefijos []     = [[]]
prefijos (x:xs) = [] : map (x:) (prefijos xs)

prefijos2 :: [a] -> [[a]]
prefijos2 xs = map (\n -> take n xs) [0..length xs]

prefijos3 :: [a] -> [[a]]
prefijos3 = foldr (\x rec -> [] : map (x:) rec) [[]]

{--
iv. Definir la función sublistas que, dada una lista, devuelve todas sus sublistas (listas de elementos que aparecen consecutivos en la lista original).
Ejemplo: sublistas [5, 1, 2] → [[], [5], [1], [2], [5, 1], [1, 2], [5, 1, 2]] (en algún orden).

PISTA: La clave del ejercicio es esta: toda sublista consecutiva de una lista es un prefijo de alguno de sus sufijos.
Si generás todos los sufijos, y de cada uno generás todos sus prefijos, vas a obtener todas las sublistas posibles
--}
sufijos :: [a] -> [[a]]
sufijos []     = [[]]
sufijos (x:xs) = (x:xs) : sufijos xs


sublistas :: Eq a => [a] -> [[a]]
sublistas xs = nub subListasRepetidas
    where subListasRepetidas = concatMap prefijos (sufijos xs)




{-- Ejercicio 10 ⋆
El siguiente esquema captura la recursión primitiva sobre listas.
recr :: (a -> [a] -> b -> b) -> b -> [a] -> b
recr _ z [] = z
recr f z (x : xs) = f x xs (recr f z xs)

a. Definir la función sacarUna :: Eq a => a -> [a] -> [a], que dados un elemento y una lista devuelve
el resultado de eliminar de la lista la primera aparición del elemento (si está presente).
b. Explicar por qué el esquema de recursión estructural (foldr) no es adecuado para implementar la función sacarUna del punto anterior.
c. Definir la función insertarOrdenado :: Ord a => a -> [a] -> [a] 
que inserta un elemento en una lista ordenada (de manera creciente), de manera que se preserva el ordenamiento.
--}

recr :: (a -> [a] -> b -> b) -> b -> [a] -> b
recr _ z [] = z
recr f z (x : xs) = f x xs (recr f z xs)

sacarUna :: Eq a => a -> [a] -> [a]
sacarUna e = recr (\x xs rec -> if x == e then xs else x : rec ) [] 
-- Foldr NO es adecuado ya que recr tiene la posibilidad de acceder a la cola "xs" sin procesar la funcion f (en este caso de comparar y eliminar)
-- por ende foldr NO tiene esa posbilidad y unicamente le aplicaria la "propiedad f" a toda la cola (en este caso eliminando TODAS las apariciones tal que e==x)

insertarOrdenado :: Ord a => a -> [a] -> [a] 
insertarOrdenado elemento = recr (\x xs rec -> 
                                            if elemento > x 
                                            then x:rec
                                            else elemento:x:xs) [elemento]


{-- Ejercicio 11 ⋆
Indicar qué tipo de recursión se utiliza en cada una de las siguientes definiciones. 
Para los esquemas estructural y primitivo reescribir utilizando recr y foldr

elementosEnPosicionesPares :: [a] -> [a]
elementosEnPosicionesPares [] = []
elementosEnPosicionesPares (x:xs) = if null xs
                                    then [x]
                                    else x : elementosEnPosicionesPares (tail xs)
elementosEnPosicionesPares - RECURSION GLOBAL ya que usa "tail xs" en la recursion saltea una subestructura intermedia - no podemos usar ni foldr ni recr

entrelazar :: [a] -> [a] -> [a]
entrelazar [] = id
entrelazar (x:xs) = \ys -> if null ys
                            then x : entrelazar xs []
                            else x : head ys : entrelazar xs (tail ys)
entrelazar - RECURSION ESTRUCTURAL SOBRE (X:XS) - usamos foldr
entrelazar = foldr (\x rec -> \ys -> if null ys 
                                     then x:rec [] 
                                     else x: head ys: rec (tail ys)) id

slowSort :: Ord a => [a] -> [a]
slowSort [] = []
slowSort (p:xs) = slowSort menores ++ [p] ++ slowSort mayores
                    where menores = [x | x <- xs, x <= p]
                    mayores = [x | x <- xs, x > p]
slowSort - RECURSION GLOBAL ya que trabajamos sobre la lista completa para dividirla y luego hacemos las recursiones en las partes de menores y mayores

sufijos :: [a] -> [[a]]
sufijos [] = [[]]
sufijos (x:xs) = (x:xs) : sufijos xs
sufijos - RECURSION PRIMITIVA - usamos a xs fuera de la recursion de sufijos - usariamos recr
sufijos = recr (\x xs rec -> (x:xs) : rec) [[]]


miScanr :: (a -> b -> b) -> b -> [a] -> [b]
miScanr f n [] = [n]
miScanr f n (x:xs) = let (y:ys) = miScanr f n xs
                                  in (f x y) : (y:ys)
miScanr - RECURSION ESTRUCTURAL - Usamos foldr
miScanr f n = foldr (\x rec -> let (y:ys) = rec in (f x y) : (y:ys)) [n]

--}


{-- Ejercicio 12 ⋆
Definir las siguientes funciones para trabajar sobre listas, y dar su tipo. Todas ellas deben poder aplicarse a listas finitas e infinitas.

i. mapPares, una versión de map que toma una función currificada de dos argumentos y una lista de pares
de valores, y devuelve la lista de aplicaciones de la función a cada par. Pista: recordar curry y uncurry

ii. armarPares, que dadas dos listas arma una lista de pares que contiene, en cada posición, el elemento
correspondiente a esa posición en cada una de las listas. Si una de las listas es más larga que la otra,
ignorar los elementos que sobran (el resultado tendrá la longitud de la lista más corta). Esta función en
Haskell se llama zip. Pista: aprovechar la currificación y utilizar evaluación parcial.

iii. mapDoble, una variante de mapPares, que toma una función currificada de dos argumentos y dos listas
(de igual longitud), y devuelve una lista de aplicaciones de la función a cada elemento correspondiente de
las dos listas. Esta función en Haskell se llama zipWith.
--}

mapPares :: (a -> b -> c) -> [(a, b)] -> [c]
mapPares f = map (uncurry f)
-- uncurry f :: (a, b) -> c
-- map (uncurry f) :: [(a,b)] -> [c] 

armarPares :: [a] -> [b] -> [(a,b)]
armarPares [] _ = []
armarPares _ [] = []
armarPares (x:xs) (y:ys) = (x,y) : armarPares xs ys

mapDoble :: (a -> b -> c) -> [a] -> [b] -> [c]
mapDoble f xs ys = mapPares f (armarPares xs ys)

{-- Ejercicio 13

i. Escribir la función sumaMat, que representa la suma de matrices, usando zipWith. Representaremos una
matriz como la lista de sus filas. Esto quiere decir que cada matriz será una lista finita de listas finitas,
todas de la misma longitud, con elementos enteros. Recordamos que la suma de matrices se define como
la suma celda a celda. Asumir que las dos matrices a sumar están bien formadas y tienen las mismas dimensiones.
sumaMat :: [[Int]] -> [[Int]] -> [[Int]]

ii. Escribir la función trasponer, que, dada una matriz como las del ítem i, devuelva su traspuesta. Es decir,
en la posición i, j del resultado está el contenido de la posición j, i de la matriz original. Notar que si la
entrada es una lista de N listas, todas de longitud M, la salida debe tener M listas, todas de longitud N.
trasponer :: [[Int]] -> [[Int]]
--}

sumaMat :: [[Int]] -> [[Int]] -> [[Int]]
sumaMat = zipWith (zipWith (+))

trasponer :: [[Int]] -> [[Int]]
trasponer []     = []
trasponer (f:fs) = zipWith (:) f (trasponer fs)

-- *********************OTRAS ESTRUCTURAS*********************

{--Ejercicio 14 ⋆

i. Definir y dar el tipo del esquema de recursión foldNat sobre los naturales. Utilizar el tipo Integer de
Haskell (la función va a estar definida sólo para los enteros mayores o iguales que 0).

ii. Utilizando foldNat, definir la función potencia.
--}

foldNat :: (a -> a) -> a -> Int -> a
foldNat fSucesor fZero entrada = case entrada of 
                                    0 -> fZero
                                    n -> fSucesor (foldNat fSucesor fZero (n-1))

potenciaNat :: Int -> Int -> Int
potenciaNat base = foldNat (base *) 1


{--Ejercicio 15

i. Definir la función genLista :: a -> (a -> a) -> Integer -> [a], que genera una lista de una cantidad dada de elementos, 
a partir de un elemento inicial y de una función de incremento entre los elementosde la lista. 
Dicha función de incremento, dado un elemento de la lista, devuelve el elemento siguiente.

ii. Usando genLista, definir la función desdeHasta, que dado un par de números (el primero menor que el
segundo), devuelve una lista de números consecutivos desde el primero hasta el segundo.
--}


genLista :: a -> (a -> a) -> Int -> [a]
genLista inicial f n | n <= 0    = []
                     | otherwise = inicial : genLista (f inicial) f (n-1)

genListaIterada :: a -> (a -> a) -> Int -> [a]
genListaIterada inicial f n = take n (iterate f inicial)
-- iterate :: (a -> a) -> a -> [a]
-- funciona asi: iterate f x = x : iterate f (f x)
-- definicion: creates an infinite list where the first item is calculated by applying the function on the secod argument
desdeHasta :: (Int, Int) -> [Int]
desdeHasta (desde, hasta) = genLista desde (+1) (hasta-desde+1)

-- Probando con los tipos inductivos Naturales podemos usar folds
data Naturales = Zero | Suc Naturales

foldNaturales :: a -> 
                (a -> a) ->
                Naturales ->
                a
foldNaturales fZero fSucesor n = case n of 
                                    Zero -> fZero
                                    Suc m -> fSucesor (foldNaturales fZero fSucesor m)



genListaFNats :: a -> (a -> a) -> Naturales -> [a]
genListaFNats inicial f n = genListaFNatsAux n f inicial

genListaFNatsAux :: Naturales -> (a -> a) -> (a -> [a])
genListaFNatsAux num f = foldNaturales (const []) (\rec inicial -> inicial : rec (f inicial)) num

intToNat :: Int -> Naturales
intToNat n | n <= 0    = Zero
           | otherwise = Suc (intToNat (n - 1))

desdeHastaNats :: (Int, Int) -> [Int]
desdeHastaNats (desde, hasta) = genListaFNats desde (+1) (intToNat (hasta - desde + 1)) 
-- genListaFNats recibe:
-- primerElemento Int desde
-- funcionCrecimiento para los Ints
-- cantidadRepeticiones en Naturales para recursionar la cantidad de veces pedidas

{-- Ejercicio 16 - Polinomio
Definir el esquema de recursión estructural para el siguiente tipo:
data Polinomio a =  X
                    | Cte a
                    | Suma (Polinomio a) (Polinomio a)
                    | Prod (Polinomio a) (Polinomio a)
Luego usar el esquema definido para escribir la función evaluar :: Num a => a -> Polinomio a -> a
que, dado un número y un polinomio, devuelve el resultado de evaluar el polinomio dado en el número dado.
--}

data Polinomio a =  X
                    | Cte a
                    | Suma (Polinomio a) (Polinomio a)
                    | Prod (Polinomio a) (Polinomio a)
                    deriving Show

foldPoli :: b ->                    -- Caso X                   - Base
            (a -> b) ->             -- Caso Cte a               - Base
            (b -> b -> b) ->        -- Caso Suma Poli Poli      - Recursivo
            (b -> b -> b) ->        -- Caso Prod Poli Poli      - Recursivo
            Polinomio a ->          -- Tipo de dato inductivo a aplicar funcion
            b                       -- Devuelve un tipo de dato final b despues de aplicar las funciones
foldPoli fX fCte fSuma fProd casos = case casos of 
                                            X            -> fX
                                            (Cte input)  -> fCte input 
                                            (Suma p1 p2) -> fSuma (rec p1) (rec p2)
                                            (Prod p1 p2) -> fProd (rec p1) (rec p2)
                                            where rec = foldPoli fX fCte fSuma fProd

evaluar :: Num a => a -> Polinomio a -> a
evaluar num = foldPoli num id (+) (*)

--evaluar :: Num a => a -> Polinomio a -> a
--evaluar e X       = e
--evaluar e (Cte b) = b
--evaluar e (Suma p1 p2) = (evaluar e p1) + (evaluar e p2)
--evaluar e (Prod p1 p2) = (evaluar e p1) * (evaluar e p2)
--  evaluar 3 (Prod (Suma X (Cte 2)) (Cte 4))   -- 20
--  evaluar 0 (Prod (Suma X (Cte 2)) (Cte 4))   -- 8


{-- Ejercicio 17 ⋆
Considerar el siguiente tipo, que representa a los árboles binarios:
data AB a = Nil | Bin (AB a) a (AB a)

i. Usando recursión explícita, definir los esquemas de recursión estructural (foldAB) y primitiva (recAB), y dar sus tipos.

ii. Definir las funciones esNil, altura y cantNodos (para esNil puede utilizarse case en lugar de foldAB o recAB).

iii. Definir la función mejorSegún :: (a -> a -> Bool) -> AB a -> a, análoga a la del ejercicio 8, para árboles.
Se recomienda definir una función auxiliar para comparar la raíz con un posible resultado de la recursión para un árbol que puede o no ser Nil.

iv. Definir la función esABB :: Ord a => AB a -> Bool que chequea si un árbol es un árbol binario de búsqueda.
Recordar que, en un árbol binario de búsqueda, el valor de un nodo es mayor o igual que los valores que
aparecen en el subárbol izquierdo y es estrictamente menor que los valores que aparecen en el subárbol derecho.

v. Justificar la elección de los esquemas de recursión utilizados para los tres puntos anteriores.
--}

data AB a = Nil | Bin (AB a) a (AB a) deriving Show

foldAB ::   b ->
            (b -> a -> b -> b) ->
            AB a ->
            b
foldAB fNil fBin arbol = case arbol of
                                Nil         -> fNil
                                Bin i r d   -> fBin (rec i) r (rec d)
                        where rec = foldAB fNil fBin

recrAB ::   b ->                                             -- caso Base
            (AB a -> b -> a -> AB a -> b -> b) ->            -- AB a (árbol izq original) -> b (rec izq) -> a (raíz) -> AB a (árbol der original) -> b (resumen der.) -----> b (resultado final)
            AB a ->
            b
recrAB fNil fBin arbol = case arbol of
                                Nil         -> fNil
                                Bin i r d   -> fBin i (rec i) r d (rec d)
                        where rec = recrAB fNil fBin

esNilBasico :: AB a -> Bool
esNilBasico arbol = case arbol of 
                    Nil         -> True
                    Bin _ _ _   -> False

esNil :: AB a -> Bool
esNil = foldAB True (\_ _ _ -> False)

altura :: AB a -> Int
altura = foldAB 0 (\reci _ recd -> 1 + max reci recd)

cantNodos :: AB a -> Int
cantNodos = foldAB 0 (\reci _ recd -> 1 + reci + recd)


mejorEntreAB :: (a -> a -> Bool) -> a -> Maybe a -> a
mejorEntreAB f x Nothing  = x                         
mejorEntreAB f x (Just y) = if f x y then x else y     

mejorSegunAB :: (a -> a -> Bool) -> AB a -> a
mejorSegunAB f arbol = case foldAB Nothing fBin arbol of
                        Nothing -> error "mejorSegún: árbol vacío"
                        Just x  -> x
  where
    fBin ri r rd = Just (mejorEntreAB f (mejorEntreAB f r ri) rd)


inOrder :: AB a -> [a]
inOrder = foldAB [] (\ri r rd -> ri ++ [r] ++ rd)

listaOrdenada :: Ord a => [a] -> Bool
listaOrdenada [] = True
listaOrdenada (x:[]) = True
listaOrdenada (x:y:xs) | x > y = False
                       | otherwise = listaOrdenada (y:xs)

esABBListado :: Ord a => AB a -> Bool
esABBListado = listaOrdenada . inOrder 

-- Con esquemas de recursion usamos recr porque necesitamos chequear con la subestructura sin recursionar
-- basicamente necesitarmos que nuestra raiz chequee que sea mayor que el lado izquierdo y menor que el lado derecho
-- luego recursionamos para chequear que se cumple para los subarboles
esABB :: Ord a => AB a -> Bool
esABB = recrAB True fBin 
    where fBin i ri r d rd = ri && rd && todos (<= r) i && todos (> r) d

todos :: (a -> Bool) -> AB a -> Bool
todos p = foldAB True (\pi x pd -> p x && pi && pd)

{-- Ejercicio 18
Dado el tipo AB a del ejercicio 17:
i. Definir las funciones ramas (caminos desde la raíz hasta las hojas), cantHojas y espejo.

ii. Definir la función mismaEstructura :: AB a -> AB b -> Bool que, dados dos árboles, 
indica si éstos tienen la misma forma, independientemente del contenido de sus nodos. 
Pista: usar evaluación parcial y recordar el ejercicio 12
--}
ramas :: AB a -> [[a]]
ramas = foldAB [] fBin
  where
    fBin ri r rd = 
        if null ri && null rd 
        then [[r]]                    
        else map (r:) (ri ++ rd)

cantHojas :: AB a -> Int
cantHojas = foldAB 0 (\ri _ rd -> if ri == 0 && rd == 0 then 1 else ri + rd)

espejo :: AB a -> AB a
espejo = foldAB Nil (\ri r rd -> Bin rd r ri)

mismaEstructura :: AB a -> AB b -> Bool
mismaEstructura = foldAB fNil fBin 
    where
        fNil arbol2 = case arbol2 of
                            Nil         -> True
                            Bin _ _ _   -> False
        fBin ri _ rd = \arbol2 -> case arbol2 of
                            Nil -> False
                            Bin ri2 _ rd2 -> ri ri2 && rd rd2



{-- Ejercicio 19
Se desea modelar en Haskell los árboles con información en las hojas (y sólo en ellas). Para esto introduciremos
el siguiente tipo:
data AIH a = Hoja a | BinAIH (AIH a) (AIH a)

a) Definir el esquema de recursión estructural foldAIH y dar su tipo. Por tratarse del primer esquema de
recursión que tenemos para este tipo, se permite usar recursión explícita.

b) Escribir las funciones altura :: AIH a -> Integer y tamaño :: AIH a -> Integer.
Considerar que la altura de una hoja es 1 y el tamaño de un AIH es su cantidad de hojas.

c) Definir la lista (infinita) de todos los AIH cuyas hojas tienen tipo (). 
Se recomienda definir una función auxiliar. Para este ejercicio se permite utilizar recursión explícita.

d) Explicar por qué la recursión utilizada en el punto anterior no es estructural
--}

data AIH a = Hoja a | BinAIH (AIH a) (AIH a) deriving Show


foldAIH :: (a -> b) -> 
           (b -> b -> b) ->
            AIH a ->
            b
foldAIH fHoja fB arbol = case arbol of 
                            Hoja a -> fHoja a
                            (BinAIH i d) -> fB (rec i) (rec d)
                        where rec = foldAIH fHoja fB


alturaAIH :: AIH a -> Integer
alturaAIH = foldAIH (\_ -> 1) (\ri rd -> 1 + max ri rd)


tamaño :: AIH a -> Integer
tamaño = foldAIH (\_ -> 1) (\ri rd -> ri + rd)
--tamaño de un AIH es su cantidad de hojas

todosLosAIH :: [AIH ()]
todosLosAIH = concatMap arbolesAIHDeTamaño [1 ..]

arbolesAIHDeTamaño :: Integer -> [AIH ()]
arbolesAIHDeTamaño 1 = [Hoja ()]
arbolesAIHDeTamaño n = [BinAIH izq der | k <- [1 .. n-1]
                                   , izq <- arbolesAIHDeTamaño k
                                   , der <- arbolesAIHDeTamaño (n - k) ]
-- La recursion se va haciendo sobre el parametro n de tipo Integer, por ende no se va recorriendo las subestructuras de AIH

{-- Ejercicio 20 (Opcional)
i. Definir el tipo RoseTree de árboles no vacíos, con una cantidad indeterminada de hijos para cada nodo.

ii. Escribir el esquema de recursión estructural para RoseTree. Importante escribir primero su tipo.

iii. Usando el esquema definido, escribir las siguientes funciones:
a) hojas, que dado un RoseTree, devuelva una lista con sus hojas ordenadas de izquierda a derecha,
según su aparición en el RoseTree.

b) distancias, que dado un RoseTree, devuelva las distancias de su raíz a cada una de sus hojas.

c) altura, que devuelve la altura de un RoseTree (la cantidad de nodos de la rama más larga). Si el
RoseTree es una hoja, se considera que su altura es 1
--}

data RoseTree a = Rose a [RoseTree a] deriving Show

foldRoseTree :: (a -> [b] -> b) -> RoseTree a -> b
foldRoseTree f (Rose hoja hijos) = f hoja (recSobreRoses hijos)
    where recSobreRoses = map (foldRoseTree f)

hojasRoseTree :: RoseTree a -> [a]
hojasRoseTree = foldRoseTree fHojas
    where fHojas rosa hijosRosa | null hijosRosa = [rosa]
                                | otherwise = concat hijosRosa
--Si no tiene hijos (hijosRec viene de una lista vacía de hijos → es una hoja)
-- el resultado es [x] (esta hoja es la única hoja de este "subárbol").
--Si tiene hijos: el resultado son todas las hojas de todos los hijos, concatenadas en orden (izquierda a derecha). 
-- El valor rosa del nodo actual no se incluye, porque no es una hoja (tiene hijos).

distanciasRT :: RoseTree a -> [Int]
distanciasRT = foldRoseTree fHoja
  where
    fHoja rosa hijosRec | null hijosRec = [0]
                        | otherwise     = concatMap (map (+1)) hijosRec

alturaRT :: RoseTree a -> Int
alturaRT = foldRoseTree fHoja
  where
    fHoja :: a -> [Int] -> Int
    fHoja rosa hijosRec
      | null hijosRec = 1
      | otherwise     = 1 + maximum hijosRec
-- maximum :: [Int] -> Int --toma el mayor elemento de una lista (no vacía) 



{-- Ejercicio 21 (Opcional) - Hash - Pendiente


Se desea representar conjuntos mediante Hashing abierto (chain addressing). El Hashing abierto consta de
dos funciones: una función de Hash, que dado un elemento devuelve un valor entero (el cual se espera que no se
repita con frecuencia), y una tabla de Hash, que dado un número entero devuelve los elementos del conjunto a
los que la función de Hash asignó dicho número (es decir, la preimagen de la función de Hash para ese número).
Los representaremos en Haskell de la siguiente manera:
data HashSet a = Hash (a -> Integer) (Integer -> [a])
Por contexto de uso, vamos a suponer que la tabla de Hash es una función total, que devuelve listas vacías
para los números que no corresponden a elementos del conjunto. Este es un invariante que deberá preservarse
en todas las funciones que devuelvan conjuntos.
Definir las siguientes funciones:
i. vacío :: (a -> Integer) -> HashSet a, que devuelve un conjunto vacío con la función de Hash indicada.
ii. pertenece :: Eq a => a -> HashSet a -> Bool, que indica si un elemento pertenece a un conjunto. Es
decir, si se encuentra en la lista obtenida en la tabla de Hash para el número correspondiente a la función
de Hash del elemento.
Por ejemplo:
pertenece 5 $ agregar 1 $ agregar 2 $ agregar 1 $ vacío (flip mod 5) devuelve False.
pertenece 2 $ agregar 1 $ agregar 2 $ agregar 1 $ vacío (flip mod 5) devuelve True.
iii. agregar :: Eq a => a -> HashSet a -> HashSet a, que agrega un elemento a un conjunto. Si el elemento ya estaba en el conjunto, se debe devolver el conjunto sin modificaciones.
iv. intersección :: Eq a => HashSet a -> HashSet a -> HashSet a que, dados dos conjuntos, devuelve un conjunto con la misma función de Hash del primero y con los elementos que pertenecen a ambos
conjuntos a la vez.
v. foldr1(no relacionada con los conjuntos). Dar el tipo y definir la función foldr1 para listas sin usar
recursión explícita, recurriendo a alguno de los esquemas de recursión conocidos.
Se recomienda usar la función error :: String -> a para el caso de la lista vacía
--}

{-- Ejercicio 22 (Tipo parcial) - Buffer - Pendiente

El siguiente tipo de datos sirve para representar un buffer con historia que permite escribir o leer en cualquiera
de sus posiciones (las posiciones tienen tipo Int). El tipo del buffer es paramétrico en el tipo de los contenidos
que se pueden guardar en él. Si se escribe dos veces en la misma posición, el nuevo contenido pisa al anterior
(por simplicidad). La lectura elimina el contenido leído.2
data Buffer a = Empty | Write Int a (Buffer a) | Read Int (Buffer a)
Definimos el siguiente buffer para los ejemplos:
buf = Write 1 “a” $ Write 2 “b” $ Write 1 “c” $ Empty
i. Dar el tipo y definir la función foldBuffer y recBuffer, que implementan respectivamente los esquemas
de recursión estructural y primitiva para el tipo Buffer a. Solo en este inciso se permite usar recursión
explícita.
ii. Definir la función posicionesOcupadas::Buffer a -> [Int], que lista las posiciones ocupadas en un
buffer (sin posiciones repetidas).
Por ejemplo: posicionesOcupadas buf ❀ [1, 2]
iii. Definir la función contenido::Int -> Buffer a -> Maybe a, que devuelva el contenido de una posición
en un buffer si hay algo en ella, y Nothing en caso contrario.
Por ejemplo:
contenido 1 buf ❀ Just “a”.
contenido (-2) buf ❀ Nothing.
contenido 1 (Read 1 buf) ❀ Nothing.
iv. Definir la función puedeCompletarLecturas::Buffer a -> Bool, que indique si todas las lecturas pueden completarse exitosamente (es decir, si cada vez que se intenta leer una posición, hay algo escrito en
ella).
Por ejemplo:
puedeCompletarLecturas (Read 1 Empty) ❀ False.
puedeCompletarLecturas (Read 1 buf) ❀ True.
puedeCompletarLecturas (Read 1 $ Read 1 buf) ❀ False.
v. Definir la función deshacer::Buffer a -> Int -> Buffer a, que dados un buffer y un número natural
n (es decir, un Int que por contexto de uso no es negativo), deshaga las últimas n operaciones del buffer,
sacando los n constructores más externos para obtener un buffer como el original antes de realizar dichas
operaciones. Si se realizaron menos de n operaciones, el resultado debe quedar vacío.
Por ejemplo: deshacer buf 2 ❀ Write 1 “c” Empty.
Pista: aprovechar la currificación y utilizar evaluación parcial.
--}