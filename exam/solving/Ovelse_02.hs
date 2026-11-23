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



{-
  **B.3.** Programmer `brukAlle :: [a -> b] -> a -> [b]` som bruker hver
  funksjon i listen på det samme argumentet.

  ```haskell
  brukAlle [(+1),(*2),subtract 3] 10  = [11,20,7]
  brukAlle [] 10                      = []
  ```
-}



{-
  **B.4.** Programmer `flat :: [[a]] -> [a]` med `foldr`.

  ```haskell
  flat ["ab","","cde"]  = "abcde"
  flat [[1],[2,3],[]]   = [1,2,3]
  ```
-}



{-
  **B.5.** Programmer `mapF :: (a -> b) -> [a] -> [b]` med `foldr`, uten å
  bruke `map`.

  ```haskell
  mapF (*2) [1,2,3]  = [2,4,6]
  mapF toUpper "hei" = "HEI"
  ```
-}



{-
  **B.6.** Programmer `filterF :: (a -> Bool) -> [a] -> [a]` med `foldr`.

  ```haskell
  filterF even [1..6]     = [2,4,6]
  filterF isUpper "HeI"   = "HI"
  ```
-}



{-
  **B.7.** Programmer `tellAlle :: [[a]] -> Int` som teller hvor mange
  elementer det er i alle de indre listene til sammen. Bruk `foldr` og `map`,
  ikke `length`.

  ```haskell
  tellAlle ["ab","","cde"]  = 5
  tellAlle []               = 0
  ```
-}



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



{-
  **B.9.** Programmer `brukPaaAlle :: [a -> a] -> [[a]] -> [[a]]` som bruker
  funksjonene (fra høyre mot venstre, som `ap`) på hvert element i hver
  indre liste.

  ```haskell
  brukPaaAlle [(+1),(*3)] [[1,2],[],[4]]  = [[4,7],[],[13]]
  ```
-}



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



{-
  **C.2.** Programmer `pop :: [Int] -> Maybe (Int, [Int])` som tar av det
  øverste tallet og gir både tallet og resten av stabelen.

  ```haskell
  pop [5,12,8]  = Just (5,[12,8])
  pop []        = Nothing
  ```
-}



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



{-
  **D.3.** Med konstanter (regel t1). Bruk θ(not) = Bool → Bool,
  θ(True) = Bool og θ(length) = [a] → Int.

  ```haskell
  (a) \f -> not (f True)
  (b) \x -> not (length x)
  (c) \g -> \x -> g (g x True)
  ```
-}
