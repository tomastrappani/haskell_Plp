
{-- Ejercicio 1. Dar tipo y describir funcionamiento de las funciones del Prelude de Haskell

    -- a) null :: Foldable t => t a -> Bool
    -- Recibe una coleccion t de elementos de tipo a, y devuelve True si no contiene elementos

    -- b) head :: [a] -> a
    -- Sobre una lista de elementos de tipo a, nos devuelve el primer elementos

    -- c) tail :: [a] -> [a]
    -- Sobre una lista de elementos de tipo a, nos devuelve la lista sin el primer elementos

    -- d) init :: [a] -> [a]
    -- Sobre una lista de elementos de tipo a, nos devuelve la lista sin el ULTIMO elementos

    -- e) last :: [a] -> a
    -- Sobre una lista de elementos de tipo a, nos devuelve el ULTIMO elemento

    -- f) take :: Int -> [a] -> [a]
    -- Toma una cantidad n y una lista de elementos a, para devolver una lista con los primeros n elementos de la lista a

    -- g) drop :: Int -> [a] -> [a]
    -- Toma una cantidad n y una lista de elementos a, para devolver una lista luego de borrar los primeros n elementos de la lista a

    -- h) (++) :: [a] -> [a] -> [a]
    -- Toma dos listas "l1" y "l2", y crea una tercer lista luego de concatenar los elementos de l1 y de l2

    -- i) concat :: [[a]] -> [a]
    -- Toma una lista de lista de elementos de tipo a, y devuelve una unica lista concatenando las listas internas

    -- j) reverse :: [a] -> [a]
    -- Toma una lista de elementos y devuelve una nueva lista con los elementos en orden invertido

    -- k) elem :: a -> [a] -> Bool
    -- Toma un elemento de tipo a, una coleccion de elementos de tipo a, y devuelve true si el primer elemento se encuentra en la coleccion recibida
--}

{-- Ejercicio 2. Definir las siguientes funciones
    a) valorAbsoluto :: Float → Float, que dado un número devuelve su valor absoluto.
    b) bisiesto :: Int → Bool, que dado un número que representa un año, indica si el mismo es bisiesto
    c) factorial :: Int → Int, definida únicamente para enteros positivos, que computa el factorial.
    d) cantDivisoresPrimos :: Int → Int, que dado un entero positivo devuelve la cantidad de divisores primos.
--}

valorAbsoluto :: Float -> Float
valorAbsoluto n | n < 0 = -n 
                | otherwise = n

bisiesto :: Int -> Bool
bisiesto n = divisiblePor n 4 && ((not (divisiblePor n 100)) || divisiblePor n 400)

divisiblePor :: Int -> Int -> Bool
divisiblePor a b = mod a b == 0

factorial :: Int -> Int
factorial 0 = 1
factorial n = n * factorial (n-1)

cantDivisoresPrimos :: Int -> Int
cantDivisoresPrimos 1 = 0
cantDivisoresPrimos n = length (divisoresPrimos (divisores n))

esPrimo :: Int -> Bool
esPrimo n = length (divisores n) == 2

divisores :: Int -> [Int]
divisores n = divisoresDesde n 1

divisoresDesde :: Int -> Int -> [Int]
divisoresDesde n d | d > n = []
                   | divisiblePor n d = d : divisoresDesde n (d+1)
                   | otherwise = divisoresDesde n (d+1)

divisoresPrimos :: [Int] -> [Int]
divisoresPrimos [] = []
divisoresPrimos (x:xs) | esPrimo x = x : divisoresPrimos xs
                       | otherwise = divisoresPrimos xs

{-- Ejercicio 3. Definir usando Maybe y Either:
    data Maybe a = Nothing | Just a
    data Either a b = Left a | Right b

    a. Definir la función inverso :: Float → Maybe Float que dado un número devuelve su 
    inverso multiplicativo si está deifnido, o Nothing en caso contrario.
    b. Definir la función aEntero :: Either Int Bool → Int que convierte a entero 
    una expresión que puede ser booleana o entera. En el caso de los booleanos, 
    el entero que corresponde es 0 para False y 1 para True.
--}

inverso :: Float -> Maybe Float
inverso 0.0 = Nothing
inverso n = Just (1/n)

aEntero :: Either Int Bool -> Int
aEntero (Left n) = n
aEntero (Right False) = 0
aEntero (Right True) = 1


{-- Ejercicio 4. Definir sobre listas
    a. limpiar :: String → String → String, que elimina todas las apariciones de cualquier 
    carácter de la primera cadena en la segunda. 
    Por ejemplo, limpiar "susto" "puerta" evalúa a "pera". 
    Nota: String es un renombre de [Char]. 
    La notación "hola" es equivalente a ['h','o','l','a'] y a 'h':'o':'l':'a':[].
  
    b. difPromedio :: [Float] → [Float] que dada una lista de números devuelve 
    la diferencia de cada uno con el promedio general. 
    Por ejemplo, difPromedio [2, 3, 4] evalúa a [-1, 0, 1].
   
    c. todosIguales :: [Int] → Bool que indica si una lista de enteros tiene 
    todos sus elementos iguales.
--}

limpiar :: String -> String -> String 
limpiar [] frase = frase
limpiar (x:xs) frase = limpiar xs (borrar x frase)

borrar :: Char -> [Char] -> [Char]
borrar letra [] = []
borrar letra (x:xs) | letra == x = borrar letra xs
                    | otherwise = x : borrar letra xs

difPromedio :: [Float] -> [Float]
difPromedio [] = []
difPromedio (x:xs) = restarPorElem (promedio (x:xs)) (x:xs)

promedio :: [Float] -> Float
promedio [] = 0.0
promedio (x:xs) = sum (x:xs) / fromIntegral (length (x:xs))

restarPorElem :: Float -> [Float] -> [Float]
restarPorElem n [] = []
restarPorElem n (x:xs) = x-n : restarPorElem n xs


todosIguales :: [Int] -> Bool
todosIguales [] = True
todosIguales [x] = True
todosIguales (x:y:xs) | x /= y = False
                      | otherwise = todosIguales (y:xs)

{-- Ejercicio 5. Dado el arbol binario, definir las siguientes funciones
    data AB a = Nil | Bin (AB a) a (AB a)

    a. vacioAB :: AB a → Bool que indica si un árbol es vacío (i.e. no tiene nodos).
    b. negacionAB :: AB Bool → AB Bool 
    que dado un árbol de booleanos construye otro formado por la negación de cada uno de los nodos.
    c. productoAB :: AB Int → Int que calcula el producto de todos los nodos del árbol

--}


data AB a = Nil | Bin (AB a) a (AB a)

vacioAB :: AB a -> Bool
vacioAB Nil = True
vacioAB arbol = False

negacionAB :: AB Bool -> AB Bool
negacionAB Nil = Nil
negacionAB (Bin i r d) | r == True = (Bin (negacionAB i) False (negacionAB d))
                       | otherwise = (Bin (negacionAB i) True (negacionAB d))

productoAB :: AB Int -> Int
productoAB Nil = 1
productoAB (Bin i r d) = r * (productoAB i) * (productoAB d)
                      