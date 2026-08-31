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
curry :: ((a, b) -> c) -> a -> b -> c
curry f = \x -> \y -> f (x, y)

uncurry :: (a -> b -> c) ->  ((a, b) -> c)
uncurry f = \(x, y) -> f x y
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
