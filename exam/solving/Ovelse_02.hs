module Ovelse_02 where
import Data.Char

{-
  # Øvingssett 2: samme fire deler som eksamen 2024

  Dette er ikke en ekte eksamen, men en samling oppgaver ordnet som
  eksamen 9. desember 2024:

  - A  Velg/angi riktige svar
  - B  Høyereordens funksjoner
  - C  Stabel og IO
  - D  Typeavledning

  Hver del starter lett og blir gradvis vanskeligere. Ta dem i den
  rekkefølgen du vil, og hopp gjerne over det du allerede kan.

  Samme regler som på eksamen:

  - Programmer og angi typen til alle hjelpefunksjoner som du selv innfører.
  - Løsninger av delproblemer som du ikke har besvart kan antas gitt dersom de
    trenges i andre delproblemer.
  - I del A: svar først uten GHCi, og sjekk deretter.
-}


{-
  ## A  Velg/angi riktige svar
-}

{-
  **A.1.** Evaluering av `map (`div` 2) (filter odd [1..9])` gir:

  (a) `[0,1,2,3,4]`  (b) `[1,2,3,4,5]`  (c) `[1,1,2,2,3,3,4,4]`  (d) `[0,1,1,2,2,3,3,4,4]`
-}

-- Ta innerste uttryk først:
-- filter odd [1..9] tar bare med tall fra listen som følger predikatet, som er oddetall
-- [1,3,5,7,9] er resultatet.
-- så skjer map (`div` 2) [1,3,5,7,9] som da mapper funksjonen over alle elementene i listen.
-- 1 div 2 = 0, 3 div 2 = 1, 5 div 2 = 2, 7 div 2 = 3, 9 div 2 = 4. Siden div er heltallts divisjon, blir x.5 rundet ned, for eksempel 2.5 rundes til 2
-- svaret er = [1,2,3,4,5]

{-
  **A.2.** Hva blir resultatet av

  ```haskell
  [ (x,y) | x <- [1..3], y <- "ab", odd x ]
  ```
-}

-- svaret er = [(1, 'a'), (1, 'b'), (3, 'a'), (3, 'b')]

{-
  **A.3.** Hva blir resultatet av `f ["ab","","cde"]` med hver av følgende
  definisjoner? Hvis det blir en feil, si hvilken. Hvis resultatet ikke kan
  vises, gi typen.

  ```haskell
  (a) f xss = [length xs | xs <- xss]
  (b) f xss = [ys | ys <- xss, not (null ys)]
  (c) f xss = head xss : f (tail xss)
  (d) f xss = map (:) xss
  ```
-}

-- (a) = [2, 0, 3]
-- (b) = ["ab", "cde"]
-- (c) = ["ab" : "", "cde"] -> så krasjer koden, siden f prøver å kalle head på []
-- (d) = [(:) "ab", (:) "", (:) "cde"] med type :: [[String] -> [String]]

{-
  **A.4.** Hva blir resultatet av `take 5 xs` med hver av følgende
  definisjoner? Bruk boks-bildet: hvilken boks trenger hvilken?

  ```haskell
  (a) xs = 1 : map (*3) xs
  (b) xs = 1 : 2 : zipWith (+) xs (tail xs)
  (c) xs = 5 : xs
  (d) xs = head xs : [1..]
  (e) xs = iterate (`div` 2) 100
  ```
-}

-- (a) = [1, 3, 9, 27, 81]
-- (b) = [1, 2, 3, 5, 8]
-- (c) = [5, 5, 5, 5, 5]
-- (d) = henger uendelig siden head xs avhenger av seg selv siden det ikke er noen elementer i xs enda
-- (e) = [100, 50, 25, 12, 6]

{-
  **A.5.** Funksjonen `snu` definert ved `snu f x y = f y x` har typen:

  (a) `(a->b->c)->a->b->c`  (b) `(a->b->c)->b->a->c`  (c) `a->b->(b->a->c)`  (d) `(b->a)->a->b`
-}

-- (b), (a -> b -> c) er funksjonen f som tar inn en x en y og gir en c.
-- Snu flipper om på inputene, så da må vi endre på typene
-- Snu tar y først, så x, og siden start funksjonen tar x så y bare flipper vi dem.
-- (a -> b -> c) er funksjonen f, der a er x, b er y og c er resultatet,
-- men med snu blir det (a -> b -> c) -> b -> a -> c
{-
  **A.6.** Funksjonen `etter` definert ved `etter f g x = f (g x)` har typen:

  (a) `(a->b)->(b->c)->a->c`  (b) `(b->c)->(a->b)->a->c`  (c) `(a->b)->(a->c)->a->c`  (d) `(b->c)->(a->b)->c->a`
-}

-- (b) vi kaller x :: a, det betyr at g er en funksjon som tar inn en a og gir en b
-- g :: a -> b, så (g x) :: b. dermed ser vi på f som da tar inn (g x) som er b,
-- så f :: b -> c, til slutt da setter vi det inn slik:
-- (b -> c) (a -> b) -> a -> c

{-
  **A.7.** Regn ut for hånd. Skriv parentesene som `foldr`/`foldl` setter dem.

  ```haskell
  (a) foldr (\x acc -> x : acc) [] "abc"
  (b) foldl (\acc x -> x : acc) [] "abc"
  (c) foldr (-) 10 [1,2]
  (d) foldl (-) 10 [1,2]
  ```
-}

-- (a) linje for linje:
-- 'c' : [] = "c"
-- 'b' : "c" = "bc"
-- 'a' : "bc" = "abc"

-- (b) linje for linje:
-- 'a' : [] = "a"
-- 'b' : "a" = "ba"
-- 'c' : "ba" = "cba"

-- (c) linje for linje:
-- foldr (-) 10 [1,2] = 1 (-) (2 (-) 10) = 1 - (-8) = 9

-- (d) linje for linje:
-- foldl (-) 10 [1,2] = (10 (-) 1) (-) 2 = 9 - 2 = 7

{-
  **A.8.** Hvilke av disse gir en typefeil, og hvilke er i orden? Gi typen til
  de som er i orden.

  ```haskell
  (a) map (+1) "abc"
  (b) map (++ "!") ["hei","du"]
  (c) [length, head]
  (d) [(+1), (*2), subtract 3]
  ```
-}

-- (a) typefeil, (+1) venter på en Int, kan ikke legge 1 til en Char
-- (b) i orden, resultat ["hei!", "du!"] :: [String]
-- (c) i orden, listen inneholder 2 funksjoner, length som returnerer Int, og head som returnerer a. polymorf funksjon som da blir til typen Int sammen med length::[[Int] -> Int]
-- (d) i orden, listen inneholder 3 funksjoner som alle er avv typen Int -> Int, så listen::[Int -> Int]

{-
  ## B  Høyereordens funksjoner

  B.1 og B.2 skal programmeres med mønstre. Fra og med B.3 skal funksjonene
  programmeres **uten mønstre**, og du bruker høyst funksjonene `foldr`, `$`,
  `(.)`, `id` og `map`. Lambdaer (`\x acc -> ...`), `if`, aritmetikk og
  funksjoner du har programmert tidligere i settet er lov.
-}

{-
  **B.1.** Programmer `zipWith3' :: (a->b->c->d) -> [a] -> [b] -> [c] -> [d]`
  med mønstre. Den stopper når den korteste listen er tom. Definer deretter
  `zip3' :: [a] -> [b] -> [c] -> [(a,b,c)]` med ett kall til `zipWith3'`.

  ```haskell
  zipWith3' (\a b c -> a + b*c) [1,2,3] [4,5,6] [7,8]  = [29,42]
  zip3' [1,2] "ab" [True,False,True]                  = [(1,'a',True),(2,'b',False)]
  ```
-}

zipWith3':: (a -> b -> c -> d) -> [a] -> [b] -> [c] -> [d]
zipWith3' _ [] _ _ = []
zipWith3' _ _ [] _ = []
zipWith3' _ _ _ [] = []
zipWith3' f (x:xs) (y:ys) (z:zs) = f x y z : zipWith3' f xs ys zs

zip3' :: [a] -> [b] -> [c] -> [(a, b, c)]
zip3' xs ys zs = zipWith3' func xs ys zs

func :: a -> b -> c -> (a, b ,c)
func a b c = (a, b, c)

{-
  **B.2.** Programmer `parvis :: (a -> a -> b) -> [a] -> [b]` som bruker
  funksjonen på hvert par av *naboer* i listen. Bruk ett kall til `zipWith`
  (Prelude sin eller din egen fra 2024).

  ```haskell
  parvis (\a b -> b - a) [1,4,9,16]  = [3,5,7]
  parvis (,) "abc"                   = [('a','b'),('b','c')]
  parvis max []                      = []
  ```
-}

parvis :: (a -> a -> b) -> [a] -> [b]
parvis f xs = zipWith f xs list
  where list = tail xs

{-
  **B.3.** Programmer `brukAlle :: [a -> b] -> a -> [b]` som bruker hver
  funksjon i listen på det samme argumentet.

  ```haskell
  brukAlle [(+1),(*2),subtract 3] 10  = [11,20,7]
  brukAlle [] 10                      = []
  ```
-}

brukAlle :: [a -> b] -> a -> [b]
brukAlle [] n = []
brukAlle (x:xs) n = x n : brukAlle xs n

brukAlle' :: [a -> b] -> a -> [b]
brukAlle' fs n = map (\f -> f n) fs

{-
  **B.4.** Programmer `flat :: [[a]] -> [a]` med `foldr`.

  ```haskell
  flat ["ab","","cde"]  = "abcde"
  flat [[1],[2,3],[]]   = [1,2,3]
  ```
-}

flat :: [[a]] -> [a]
flat xs = foldr (\x acc -> x ++ acc) [] xs
-- eller flat xs = foldr (++) [] xs

{-
  **B.5.** Programmer `mapF :: (a -> b) -> [a] -> [b]` med `foldr`, uten å
  bruke `map`.

  ```haskell
  mapF (*2) [1,2,3]  = [2,4,6]
  mapF toUpper "hei" = "HEI"
  ```
-}

mapF :: (a -> b) -> [a] -> [b]
mapF f xs = foldr (\x acc -> f x : acc) [] xs


{-
  **B.6.** Programmer `filterF :: (a -> Bool) -> [a] -> [a]` med `foldr`.

  ```haskell
  filterF even [1..6]     = [2,4,6]
  filterF isUpper "HeI"   = "HI"
  ```
-}

filterF :: (a -> Bool) -> [a] -> [a]
filterF f xs = foldr (\x acc -> if f x then x : acc else acc) [] xs

{-
  **B.7.** Programmer `tellAlle :: [[a]] -> Int` som teller hvor mange
  elementer det er i alle de indre listene til sammen. Bruk `foldr` og `map`,
  ikke `length`.

  ```haskell
  tellAlle ["ab","","cde"]  = 5
  tellAlle []               = 0
  ```
-}

tellAlle :: [[a]] -> Int
tellAlle xs = foldr (\x acc -> acc + x) 0 liste 
  where liste = map (\_ -> 1) (flat xs)

{-
  **B.8.** Programmer `venstreFoerst :: [a -> a] -> a -> a`. Den gjør det
  samme som `ap` fra 2024, men den *første* funksjonen i listen brukes
  først.

  ```haskell
  venstreFoerst [(+1),(*3)] 4  = 15
  venstreFoerst [(*3),(+1)] 4  = 13
  venstreFoerst [] 4           = 4
  ```
-}

venstreForst :: [a -> a] -> a -> a
venstreForst fs x = foldr (\f acc -> acc . f) id fs x

{-
  **B.9.** Programmer `brukPaaAlle :: [a -> a] -> [[a]] -> [[a]]` som bruker
  funksjonene (fra høyre mot venstre, som `ap`) på hvert element i hver
  indre liste.

  ```haskell
  brukPaaAlle [(+1),(*3)] [[1,2],[],[4]]  = [[4,7],[],[13]]
  ```
-}

brukPaaAlle :: [a -> a] -> [[a]] -> [[a]]
brukPaaAlle fs x = map (map kjede) x
  where kjede = foldr (\f acc -> f . acc) id fs 

{-
  ## C  Stabel og IO

  En stabel er en liste med toppen først, som i 2024 del 3. C.1–C.6 er ren
  logikk uten IO. C.7–C.10 er IO-løkker.
-}

{-
  **C.1.** Programmer `topp :: [Int] -> Maybe Int` som gir det øverste
  tallet, eller `Nothing` hvis stabelen er tom.

  ```haskell
  topp [5,12,8]  = Just 5
  topp []        = Nothing
  ```
-}

topp :: [Int] -> Maybe Int
topp [] = Nothing
topp (x:xs) = Just x 

{-
  **C.2.** Programmer `pop :: [Int] -> Maybe (Int, [Int])` som tar av det
  øverste tallet og gir både tallet og resten av stabelen.

  ```haskell
  pop [5,12,8]  = Just (5,[12,8])
  pop []        = Nothing
  ```
-}

pop :: [Int] -> Maybe (Int, [Int])
pop [] = Nothing
pop (x:xs) = Just (x, xs)

{-
  **C.3.** Programmer `erTall :: String -> Bool` som sjekker at en streng er
  et ikke-negativt heltall: minst ett tegn, og bare sifre.

  ```haskell
  erTall "123"  = True
  erTall "12a"  = False
  erTall "-4"   = False
  erTall ""     = False
  ```
-}

erTall :: String -> Bool
erTall [] = False
erTall xs = all isDigit xs

{-
  **C.4.** Programmer `kommando :: String -> [Int] -> Maybe [Int]`. Den
  forstår de samme tingene som `steg` fra 2024 (tall, `+`, `-`, `*`), og i
  tillegg:

  - `dup`  legger en kopi av toppen oppå
  - `swap` bytter om de to øverste
  - `drop` fjerner toppen

  Alt annet, og kommandoer med for få tall, gir `Nothing`.

  ```haskell
  kommando "dup"  [5,8]  = Just [5,5,8]
  kommando "swap" [5,8]  = Just [8,5]
  kommando "drop" [5,8]  = Just [8]
  kommando "7"    [5]    = Just [7,5]
  kommando "-"    [2,9]  = Just [7]
  kommando "swap" [5]    = Nothing
  kommando "hei"  []     = Nothing
  ```
-}

kommando :: String -> [Int] -> Maybe [Int]
kommando f xs = func' f xs

func' :: String -> [Int] -> Maybe [Int]
func' "dup" (x:xs) = Just (x : (x:xs))
func' "swap" (x:y:xs) = Just (y:x:xs) 
func' "drop" (x:xs) = Just xs
func' "-" (x:y:xs) = Just (y - x:xs)
func' "+" (x:y:xs) = Just (y + x:xs)
func' "*" (x:y:xs) = Just (y * x:xs)
func' n xs = if erTall n then Just ((read n) : xs) else Nothing

{-
  **C.5.** Programmer `kjorAlle :: [String] -> [Int] -> Maybe [Int]` som
  kjører en liste med kommandoer fra venstre mot høyre, med `kommando` fra
  C.4. Hvis én av dem feiler, blir hele svaret `Nothing`.

  ```haskell
  kjorAlle ["3","4","+","dup","*"] []  = Just [49]
  kjorAlle ["3","+","4"] []            = Nothing
  kjorAlle [] [1,2]                    = Just [1,2]
  ```
-}

kjorAlle :: [String] -> [Int] -> Maybe [Int]
kjorAlle [] tall = Just tall
kjorAlle (x:xs) tall = case kommando x tall of
  Nothing -> Nothing
  Just ny -> kjorAlle xs ny

{-
  **C.6.** Programmer `evalPostfiks :: String -> Maybe Int` som regner ut et
  helt postfiksuttrykk skrevet på én linje, med mellomrom mellom delene.
  Svaret er `Just` tallet bare hvis det ligger nøyaktig ett tall igjen på
  stabelen til slutt. (Tips: `words`.)

  ```haskell
  evalPostfiks "8 12 5 * + 4 -"  = Just 64
  evalPostfiks "1 +"             = Nothing
  evalPostfiks "1 2"             = Nothing
  evalPostfiks ""                = Nothing
  ```
-}

evalPostfiks :: String -> Maybe Int
evalPostfiks [] = Nothing
evalPostfiks xs = case kjorAlle (words xs) [] of
  Nothing -> Nothing
  Just [x] -> Just x 
  _ -> Nothing


{-
  **C.7.** `summerLinjer :: IO ()` leser ett tall per linje til brukeren
  skriver en tom linje, og skriver deretter ut summen. Linjer som ikke er
  tall, hoppes over med meldingen `Ikke et tall`. (Tips: en hjelpeaksjon
  med summen så langt som argument.)

  ```
  > summerLinjer
  4
  x
  Ikke et tall
  10

  Sum: 14
  ```
-}

summerLinjer :: IO ()
summerLinjer = hjelp 0

    

hjelp :: Int -> IO ()
hjelp s = undefined
  

{-
  **C.8.** `stabelMaskin :: IO ()` fungerer som `eval` fra 2024, men bruker
  `kommando` fra C.4, og avslutter når brukeren skriver `q`. En tom linje
  skal bare ignoreres.

  ```
  > stabelMaskin
  3
  [3]
  dup
  [3,3]
  *
  [9]
  swap
  Ugyldig!
  q
  ```
-}



{-
  **C.9.** `Maybe` sier *at* noe gikk galt, men ikke *hva*. `Either` kan ha
  med en melding:

  ```haskell
  data Either a b = Left a | Right b     -- Left = feil, Right = ok
  ```

  Programmer `kommandoE :: String -> [Int] -> Either String [Int]` som
  `kommando`, men med forklarende feilmeldinger. Lag så `stabelMaskinE ::
  IO ()` som skriver ut meldingen ved feil.

  ```haskell
  kommandoE "+"   [3]  = Left "for få tall"
  kommandoE "hei" []   = Left "ukjent kommando: hei"
  kommandoE "dup" [3]  = Right [3,3]
  ```
-}



{-
  **C.10.** `angreMaskin :: IO ()` er som `stabelMaskin`, men husker *alle*
  stabler den har hatt, slik at kommandoen `u` angrer siste steg. Angring
  når det ikke er noe å angre, gir en melding. (Tips: tilstanden er en liste
  av stabler, `[[Int]]`, med den nyeste først.)

  ```
  > angreMaskin
  3
  [3]
  4
  [4,3]
  +
  [7]
  u
  [4,3]
  u
  [3]
  u
  []
  u
  Ingenting å angre
  q
  ```
-}



{-
  ## D  Typeavledning

  Bruk tabellene i vedlegget nederst i `Eksamen_2024.hs`, og formatet fra
  notatet til Skivdal: regel t1–t4 for å sette opp likningene, og
  Martelli-Montanari (u1–u6) for å løse dem. Vis alle stegene med regelnavn.
-}

{-
  **D.1.** Skriv hver definisjon med λ-uttrykk, på formen `f = \x -> ...`

  ```haskell
  (a) f x y = y x
  (b) g f x = f (f x)
  (c) h f g x = f x (g x)
  ```
-}

-- (a) f = \x -> \y -> y x
-- (b) g = \f -> \x -> f (f x)
-- (c) h = \f -> \g -> \x -> f x (g x)


{-
  **D.2.** Avled typen, eller vis at det ikke finnes noen:

  ```haskell
  (a) \x -> \y -> x
  (b) \x -> \y -> y x
  (c) \f -> \x -> f (f x)
  (d) \x -> x x
  (e) \f -> \g -> \x -> f (g x)
  ```
-}

-- (a) : \x -> \y -> x
--  (           | \x -> \y -> x::t      t = a -> b)
--  (x::a       | \y -> x::b            b = c -> d)
--  (x::a, y::c | x::d                  d = a     )
-- { t = a -> b, b = c -> d, d = a } (u5) lim inn d = a
-- { t = a -> b, b = c -> a, d = a } (u5) lim inn b = c -> a
-- { t = a -> c -> a, b = c -> a, d = a } -> Ferdig!
-- t = a -> c -> a

-- (b) : \x -> \y -> y x
--  (           | \x -> \y -> y x::t    t = a -> b)
--  (x::a       | \y -> y x::b          b = c -> d)
--  (x::a, y::c | y x::d                          )
--  (x::a, y::c | x::e                  e = a     )
--  (x::a, y::c | y::e -> d             e -> d = c)
-- { t = a -> b, b = c -> d, e = a, e -> d = c } (u4) snu e -> d = c
-- { t = a -> b, b = c -> d, e = a, c = e -> d } (u5) lim inn e = a
-- { t = a -> b, b = c -> d, e = a, c = a -> d } (u5) lim inn c = a -> d
-- { t = a -> b, b = (a -> d) -> d, e = a, c = a -> d } (u5) lim inn b = (a -> d) -> d
-- { t = a -> (a -> d) -> d, b = (a -> d) -> d, e = a, c = a -> d } -> Ferdig!
-- t = a -> (a -> d) -> d

-- (c) : \f -> \x -> f (f x)
--  (           | \f -> \x -> f (f x)::t    t = a -> b)
--  (f::a       | \x -> f (f x)::b          b = c -> d)
--  (f::a, x::c | f (f x)::d                          )
--  (f::a, x::c | (f x)::e                            )
--  (f::a, x::c | x::g                      g = c     )
--  (f::a, x::c | f::g -> e                 g -> e = a)
--  (f::a, x::c | f::e -> d                 e -> d = a)
-- { t = a -> b, b = c -> d, g = c, g -> e = a, e -> d = a } (u4) snu g -> e = a
-- { t = a -> b, b = c -> d, g = c, a = g -> e, e -> d = a } (u4) snu e -> d = a
-- { t = a -> b, b = c -> d, g = c, a = g -> e, a = e -> d } (u5) lim inn g = c
-- { t = a -> b, b = c -> d, g = c, a = c -> e, a = e -> d } (u5) lim inn a = c -> e
-- { t = (c -> e) -> b, b = c -> d, g = c, a = c -> e, c -> e = e -> d } (u2) splitt c -> e = e -> d
-- { t = (c -> e) -> b, b = c -> d, g = c, a = c -> e, c = e, e = d } (u5) lim inn c = e
-- { t = (e -> e) -> b, b = e -> d, g = e, a = e -> e, c = e, e = d } (u5) lim inn e = d
-- { t = (d -> d) -> b, b = d -> d, g = d, a = d -> d, c = d, e = d } (u5) lim inn b = d -> d)
-- { t = (d -> d) -> d -> d, b = d -> d, g = d, a = d -> d, c = d, e = d } -> Ferdig!
-- t = (d -> d) -> d -> d

-- (d) : \x -> x x
--  (           | \x -> x x::t              t = a -> b)
--  (x::a       | x x::b                              )
--  (x::a       | x::c                      c = a     )
--  (x::a       | x::c -> b                 c -> b = a)
-- { t = a -> b, c = a, c -> b = a } (u4) snu c -> b = a
-- { t = a -> b, c = a, a = c -> b } (u5) lim inn c = a
-- { t = a -> b, c = a, a = a -> b } NO, (u6) feil, definisjonen til a inneholder a, uendelig definisjon og dermed typefeil.

-- (e) : \f -> \g -> \x -> f (g x)
--  (                 | \f -> \g -> \x -> f (g x)::t    t = a -> b)
--  (f::a             | \g -> \x -> f (g x)::b          b = c -> d)
--  (f::a, g::c       | \x -> f (g x)::d                d = e -> h)
--  (f::a, g::c, x::e | f (g x)::h                                )
--  (f::a, g::c, x::e | (g x)::i                                  )
--  (f::a, g::c, x::e | x::j                            j = e     )
--  (f::a, g::c, x::e | g::j -> i                       j -> i = c)
--  (f::a, g::c, x::e | f::i -> h                       i -> h = a)
-- { t = a -> b, b = c -> d, d = e -> h, j = e, j -> i = c, i -> h = a } (u4) snu j -> i = c
-- { t = a -> b, b = c -> d, d = e -> h, j = e, c = j -> i, i -> h = a } (u4) snu i -> h = a
-- { t = a -> b, b = c -> d, d = e -> h, j = e, c = j -> i, a = i -> h } (u5) lim inn j = e
-- { t = a -> b, b = c -> d, d = e -> h, j = e, c = e -> i, a = i -> h } (u5) lim inn d = e -> h
-- { t = a -> b, b = c -> e -> h, d = e -> h, j = e, c = e -> i, a = i -> h } (u5) lim inn c = e -> i
-- { t = a -> b, b = (e -> i) -> e -> h, d = e -> h, j = e, c = e -> i, a = i -> h } (u5) lim inn a = i -> h
-- { t = (i -> h) -> b, b = (e -> i) -> e -> h, d = e -> h, j = e, c = e -> i, a = i -> h } -> (u5) lim inn b = (e -> i) -> e -> h
-- { t = (i -> h) -> (e -> i) -> e -> h, b = (e -> i) -> e -> h, d = e -> h, j = e, c = e -> i, a = i -> h }
-- t = (i -> h) -> (e -> i) -> e -> h

{-
  **D.3.** Med konstanter (regel t1). Bruk θ(not) = Bool → Bool,
  θ(True) = Bool og θ(length) = [a] → Int.

  ```haskell
  (a) \f -> not (f True)
  (b) \x -> not (length x)
  (c) \g -> \x -> g (g x True)
  ```
-}

-- (a) \f -> not (f True)
--  (     | \f -> not (f True)::t     t = a -> b           )
--  (f::a | not (f True)::b                                )
--  (f::a | f True::c                                      )
--  (f::a | True::d                   d = Bool             )
--  (f::a | f::d -> c                 d -> c = a           )
--  (f::a | not::c -> b               c -> b = Bool -> Bool)
-- { t = a -> b, d = Bool, d -> c = a, c -> b = Bool -> Bool } (u4) Snu d -> c = a
-- { t = a -> b, d = Bool, a = d -> c, c -> b = Bool -> Bool } (u2) Splitt c -> b = Bool -> Bool
-- { t = a -> b, d = Bool, a = d -> c, c = Bool, b = Bool } (u5) Lim inn d = Bool
-- { t = a -> b, d = Bool, a = Bool -> c, c = Bool, b = Bool } (u5) Lim inn c = Bool
-- { t = a -> b, d = Bool, a = Bool -> Bool, c = Bool, b = Bool } (u5) Lim inn b = Bool
-- { t = a -> Bool, d = Bool, a = Bool -> Bool, c = Bool, b = Bool } (u5) Lim inn a = Bool -> Bool
-- { t = (Bool -> Bool) -> Bool, d = Bool, a = Bool -> Bool, c = Bool, b = Bool } Ferdig!
-- t = (Bool -> Bool) -> Bool

-- (b) \x -> not (length x)
--  (     | \x -> not (length x)::t      t = a -> b        )
--  (x::a | not (length x)::b                              )
--  (x::a | length x::c                                    )
--  (x::a | x::d                      d = a                )
--  (x::a | length::d -> c            d -> c = [k] -> Int  )
--  (x::a | not::c -> b               c -> b = Bool -> Bool)
-- { t = a -> b, d = a, d -> c = [k] -> Int, c -> b = Bool -> Bool } (u2) Splitt d -> c = [k] -> Int
-- { t = a -> b, d = a, d = [k], c = Int, c -> b = Bool -> Bool } (u2) Splitt c -> b = Bool -> Bool
-- { t = a -> b, d = a, d = [k], c = Int, c = Bool, b = Bool } (u5) Lim inn b = Bool
-- { t = a -> Bool, d = a, d = [k], c = Int, c = Bool, b = Bool } (u5) Lim inn c = Int
-- { t = a -> Bool, d = a, d = [k], c = Int, Int = Bool, b = Bool } (u3) Kollisjon Int = Bool, uttrykket har ingen type

-- (c) \g -> \x -> g (g x True)
--  (           | \g -> \x -> g (g x True)::t     t = a -> b     )
--  (g::a       | \x -> g (g x True)::b           b = c -> d     )
--  (g::a, x::c | g (g x True)::d                                )
--  (g::a, x::c | g x True::e                                    )
--  (g::a, x::c | True::f                         f = Bool       )
--  (g::a, x::c | g x::f -> e                                    )
--  (g::a, x::c | x::i                            i = c          )
--  (g::a, x::c | g::i -> f -> e                  i -> f -> e = a)
--  (g::a, x::c | g::e -> d                       e -> d = a     )
-- { t = a -> b, b = c -> d, f = Bool, i = c, i -> f -> e = a, e -> d = a } (u4) Snu i -> f -> e = a
-- { t = a -> b, b = c -> d, f = Bool, i = c, a = i -> f -> e, e -> d = a } (u4) Snu e -> d = a
-- { t = a -> b, b = c -> d, f = Bool, i = c, a = i -> f -> e, a = e -> d } (u5) Lim inn f = Bool
-- { t = a -> b, b = c -> d, f = Bool, i = c, a = i -> Bool -> e, a = e -> d } (u5) Lim inn i = c
-- { t = a -> b, b = c -> d, f = Bool, i = c, a = c -> Bool -> e, a = e -> d } (u5) Lim inn a = c -> Bool -> e
-- { t = a -> b, b = c -> d, f = Bool, i = c, a = c -> Bool -> e, c -> Bool -> e = e -> d } (u2) Splitt c -> Bool -> e = e -> d
-- { t = a -> b, b = c -> d, f = Bool, i = c, a = c -> Bool -> e, c = e, Bool -> e = d } (u4) Snu Bool -> e = d
-- { t = a -> b, b = c -> d, f = Bool, i = c, a = c -> Bool -> e, c = e, d = Bool -> e } (u5) Lim inn c = e
-- { t = a -> b, b = e -> d, f = Bool, i = e, a = e -> Bool -> e, c = e, d = Bool -> e } (u5) Lim inn d = Bool -> e
-- { t = a -> b, b = e -> Bool -> e, f = Bool, i = e, a = e -> Bool -> e, c = e, d = Bool -> e } (u5) Lim inn b = e -> Bool -> e
-- { t = a -> e -> Bool -> e, b = e -> Bool -> e, f = Bool, i = e, a = e -> Bool -> e, c = e, d = Bool -> e } (u5) Lim inn a = e -> Bool -> e
-- { t = (e -> Bool -> e) -> e -> Bool -> e, b = e -> Bool -> e, f = Bool, i = e, a = e -> Bool -> e, c = e, d = Bool -> e } Ferdig!
-- t = (e -> Bool -> e) -> e -> Bool -> e

{-
  ### Flere oppgaver i stil med 2024 del 4

  **Huskelapp: Martelli-Montanari med vanlige ord**

  | regel | før | etter | likningen |
  |---|---|---|---|
  | (u1) Fjern | `t = t` | (borte) | forsvinner |
  | (u2) Splitt | `a → b = c → d` | `a = c, b = d` | erstattes av bitene |
  | (u3) Kollisjon | `Int = Bool`, `Int = a → b` | NO | alt stopper |
  | (u4) Snu | `a → b = c` | `c = a → b` | erstattes, variabelen til venstre |
  | (u5) Lim inn | `x = t`, `x` ikke i `t` | bytt `x` med `t` i resten | **blir stående** |
  | (u6) Sjekk | `x = t`, `x` finnes i `t` | NO | alt stopper |

  Du er ferdig når hver likning er `variabel = type` og ingen av de venstre
  variablene står noe annet sted. Skriv én regel per linje, med regelnavn.
-}

{-
  **D.4.** Bare unifikasjon. Løs mengden, eller vis at den gir NO.

  ```
  (a) { a = Int,  b = a → a }
  (b) { a → b = Int → Bool }
  (c) { a → Int = Bool → b,  c = a → b }
  (d) { Int → a = b → Bool,  b = Bool }
  (e) { t = a → b,  a = c → d,  b = c,  d = Int }
  (f) { a = b → c,  b = Int,  c = a }
  (g) { a → a = (b → Int) → c,  c = Bool → d }
  ```
-}

-- (a) { a = Int,  b = a → a } (u5) Lim inn a = Int
--     { a = Int, b = Int -> Int } Ferdig!
-- (b) { a → b = Int → Bool } (u2) Splitt a -> b = Int -> Bool
--     { a = Int, b = Bool } Ferdig!
-- (c) { a → Int = Bool → b,  c = a → b } (u2) Splitt a -> Int = Bool -> b
--     { a = Bool, Int = b, c = a -> b } (u4) Snu Int = b
--     { a = Bool, b = Int, c = a -> b } (u5) Lim inn a = Bool
--     { a = Bool, b = Int, c = Bool -> b } (u5) Lim inn b = Int
--     { a = Bool, b = Int, c = Bool -> Int } Ferdig!
-- (d) { Int → a = b → Bool,  b = Bool } (u2) Splitt Int -> a = b -> Bool
--     { Int = b, a = Bool, b = Bool } (u4) Snu Int = b
--     { b = Int, a = Bool, b = Bool } (u5) Lim inn b = Int
--     { b = Int, a = Bool, Int = Bool } (u3) Kollisjon Int = Bool, feiltypet og uttrykket har ingen type
-- (e) { t = a → b,  a = c → d,  b = c,  d = Int } (u5) Lim inn d = Int
--     { t = a -> b, a = c -> Int, b = c, d = Int } (u5) Lim inn b = c
--     { t = a -> c, a = c -> Int, b = c, d = Int } (u5) Lim inn a = c -> Int
--     { t = (c -> Int) -> c, a = c -> Int, b = c, d = Int } Ferdig!
-- (f) { a = b → c,  b = Int,  c = a } (u5) Lim inn c = a
--     { a = b -> a, b = Int, c = a } (u6) Occurs in feil a = b -> a, feiltypet og uttrykket har ingen type
-- (g) { a → a = (b → Int) → c,  c = Bool → d } (u2) Splitt a -> a = (b -> Int) -> c
--     { a = b -> Int, a = c, c = Bool -> d } (u5) Lim inn a = c
--     { c = b -> Int, a = c, c = Bool -> d } (u5) Lim inn c = Bool -> d
--     { Bool -> d = b -> Int, a = Bool -> d, c = Bool -> d } (u2) Splitt Bool -> d = b -> Int
--     { Bool = b, d = Int, a = Bool -> d, c = Bool -> d } (u4) Snu Bool = B
--     { b = Bool, d = Int, a = Bool -> d, c = Bool -> d } (u5) Lim inn d = Int
--     { b = Bool, d = Int, a = Bool -> Int, c = Bool -> Int } Ferdig!


{-
  **D.5–D.14.** Hver oppgave er bygget som 2024 del 4:

  1. Skriv definisjonen med λ-uttrykk.
  2. Bruk Hindley-Milner og unifikasjon til å avlede typen, eller vis at
     den ikke har noen type i Haskell.

  Sjekk med `:t` i GHCi bare etter at hele utledningen står på arket.
-}

{-
  **D.5.** `id' x = x`
-}

-- id' = \x -> x
-- (      | \x -> x::t      t = a -> b)
-- (x::a  | x::b            b = a     )
-- { t = a -> b, b = a } (u5) Lim inn b = a
-- { t = a -> a, b = a } Ferdig!
-- t = a -> a

{-
  **D.6.** `konst x y = y`
-}

-- konst = \x -> \y -> y
-- (           | \x -> \y -> y::t    t = a -> b)
-- (x::a       | \y -> y::b          b = c -> d)
-- (x::a, y::c | y::d                d = c     )
-- { t = a -> b, b = c -> d, d = c } (u5) Lim inn d = c
-- { t = a -> b, b = c -> c, d = c } (u5) Lim inn b = c -> c
-- { t = a -> c -> c, b = c -> c, d = c } Ferdig!
-- t = a -> c -> c

{-
  **D.7.** `bruk f x = f x`
-}

-- bruk = \f -> \x -> f x

{-
  **D.8.** `tre f g x = g (f x)`
-}

-- tre = \f -> \g -> \x -> g (f x)

{-
  **D.9.** `p x y = y x x`   (husk: `y x x` er `(y x) x`)
-}

-- p = \x -> \y -> (y x) x

{-
  **D.10.** `q x = x (\y -> y)`   (en lambda inni kroppen: bruk t4 der også)
-}

-- q = \x -> x (\y -> y)

{-
  **D.11.** `z f x = f x (f x)`
-}

-- z = \f -> \x -> f x (f x)

{-
  **D.12.** `h f x = not (f x x)`   (θ(not) = Bool → Bool)
-}

-- h = \f -> \x -> not (f x x)

{-
  **D.13.** `k f = f True (f False True)`   (θ(True) = θ(False) = Bool)
-}

-- k = \f -> f True (f False True)

{-
  **D.14.** `fun3 x y = y (x y)`
-}

-- fun3 = \x -> \y -> y (x y)