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

