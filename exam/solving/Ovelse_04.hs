module Ovelse_04 where
import Data.Char
import Data.List

{-
  # Øvingssett 4: Haskell-maraton (28. november)

  Dette er ikke en ekte eksamen. Det er en lang økt som går gjennom de
  temaene som går igjen på nesten alle eksamenene (2017–2024 og var-01/02):

  | Stasjon | Tema                                   | Ca. tid | Kommer på eksamen som          |
  |---------|----------------------------------------|---------|--------------------------------|
  | 1       | Les og evaluer (uten GHCi)             | 30 min  | del 1 "Velg/angi riktige svar" |
  | 2       | Rekursjon på lister og "alle mulige"   | 60 min  | isort, split, perm, kombinasjoner |
  | 3       | foldr, foldl, (.), zipWith, iterate    | 60 min  | "Høyereordens funksjoner"      |
  |         | ---- lunsj ----                        |         |                                |
  | 4       | Halerekursjon og induksjon             | 60 min  | dup/duh, erOdd, minmaks, bevis |
  | 5       | Egen datatype og naturlig fold         | 75 min  | Nat/foldn, Exp, Tre/foldT      |
  | 6       | Fra tekst til uttrykk (prefiks-parser) | 45 min  | prefiks/postfiks, robotspråk   |
  | 7       | IO-løkke med tilstand                  | 60 min  | "Litt IO" (alltid med!)        |
  | 8       | Typeavledning (HM + M-M)               | 45 min  | alltid siste del               |
  | 9       | Generalprøve: mini-eksamen på tid      | 75 min  | alt sammen                     |

  ⭐ betyr "veldig eksamensaktig". Er du sliten eller har dårlig tid, ta ⭐-oppgavene
  først. ★ betyr "ekstra vanskelig", så den kan du hoppe over.

  Ta pauser mellom stasjonene: 5–10 minutter hver time og en skikkelig
  lunsj etter stasjon 3. Stasjon 9 tar du helst sist, på tid og uten å
  bla opp i resten av fila.

  Samme regler som på eksamen:

  - Programmer og angi typen til alle hjelpefunksjoner som du selv innfører.
  - Løsninger av delproblemer som du ikke har besvart kan antas gitt dersom
    de trenges i andre delproblemer.
  - Bruker du funksjoner fra andre moduler enn Prelude (sort, nub, isDigit,
    ...), skriv typen deres i en kommentar.
  - Stasjon 1, 4 og 8 er papiroppgaver: skriv svaret i en kommentar FØR du
    sjekker i GHCi.
-}


-- ============================================================================
-- STASJON 1  Les og evaluer (30 min)
-- ============================================================================

{-
  ## 1  Les og evaluer

  Svar uten GHCi først. Skriv svaret som en kommentar under oppgaven, og
  sjekk deretter i GHCi. Tenk "innerste først", og for foldr/foldl: skriv
  ut parentesene for hånd.
-}

{-
  **1.1.** ⭐ Uttrykket `[x+y | x <- [1,2,3], y <- [10,20], x /= 2]` evaluerer til:

  (a) `[11,21,12,22,13,23]`  (b) `[11,21,13,23]`  (c) `[11,13,21,23]`  (d) `[31,32,33]`
-}

-- (b) [11, 21, 13, 23]


{-
  **1.2.** Uttrykket `[(x,y) | x <- [1..3], y <- "ab", odd x]` evaluerer til:

  (a) `[(1,'a'),(3,'b')]`
  (b) `[(1,'a'),(1,'b'),(3,'a'),(3,'b')]`
  (c) `[(1,'a'),(3,'a'),(1,'b'),(3,'b')]`
  (d) typefeil
-}

-- (b) [(1, a), (1, b), (3, a), (3, b)]


{-
  **1.3.** ⭐ Angi hva GHCi gir for hvert av uttrykkene under: en verdi (hvilken?),
  en feilmelding, eller ingen avslutning.

  (a) `takeWhile (<10) (map (^2) [1..])`
  (b) `filter (<10) (map (^2) [1..])`
  (c) `let xs = 1 : map (*3) xs in take 4 xs`
  (d) `head (filter even [1,3..])`
  (e) `length [undefined, undefined]`
  (f) `let ys = 0 : zipWith (+) ys [1..] in take 5 ys`
-}

-- (a) = [1, 4, 9], takeWhile henter alle verdier under 10 fra en liste som er kvadretet av alle positive tall 1...
-- (b) = [1, 4, 9...], tar alle verdiene fra listen som passer predikatet, men så vet ikke filter at det ikke finnes flere verdier under 10, så den fortsetter uendelig videre
-- (c) = [1, 3, 9, 27], vi ganger alle elementene i xs med 3, og legger svaret på baksiden uendelig, men stopper etter 4 siden det er take 4
-- (d) = ingen avslutning, først finner filter aldri noen partall så den itererer uendelig gjennom den uendelige listen
-- (e) = 2, to elementer i listen, returnerer 2
-- (f) = [0, 1, 3, 6, 10], zipWith legger sammen elementene fra [1..] og ys, så den begynner med å plusse sammen 1 og 0, take 5 stopper når zipWith har tatt de første 5 fra ys

{-
  **1.4.** ⭐ Hva blir resultatet av `f [1,2,3]` med hver av definisjonene?

  (a) `f = foldr (\x acc -> acc ++ [x]) []`
  (b) `f = foldr (\x acc -> x : x : acc) []`
  (c) `f = foldl (\acc x -> x : acc) []`
  (d) `f xs = [x | (x,i) <- zip xs [0..], odd i]`
-}

-- (a) = [3, 2, 1], acc er den tomme listen, og vi legger til hvert element fra listen inn i en ny liste fra høyre til venstre
-- (b) = [1, 1, 2, 2, 3, 3]
-- (c) = [3, 2, 1], foldl begynner fra venstre, legger på elementene fra listen på acc helt frem
-- (d) = [2], zip setter indexen på alle elementene i listen, og henter elementene der indexen er oddetall

{-
  **1.5.** Regn ut for hånd. Skriv parentesene først.

  (a) `foldr (-) 0 [1,2,3]`
  (b) `foldl (-) 0 [1,2,3]`
  (c) `foldr (\x acc -> x + 2*acc) 0 [1,0,1]`
  (d) `(map (+1) . filter odd) [1..6]`
  (e) `(filter odd . map (+1)) [1..6]`
  (f) `zipWith ($) [(+1), (*2)] [10,20,30]`
-}

-- (a) = 2
-- (b) = -6
-- (c) = 5
-- (d) = [2, 4, 6]
-- (e) = [3, 5, 7]
-- (f) = [11, 40]

{-
  **1.6.** ⭐ Angi typen til hvert uttrykk (uten klasse-begrensninger der det
  ikke trengs):

  (a) `map fst`
  (b) `(:) 'x'`
  (c) `zipWith ($)`
  (d) `(. snd)`
  (e) `\f -> f (f True)`
  (f) `\f x -> f x x`
-}

-- (a)  = map fst :: [(x, y)] -> [x]
-- (a') = map not :: [Bool] -> [Bool]
-- (b)  = (:) 'x' :: [Char] -> [Char]
-- (b') = replicate 2 :: a -> [a] 
-- (c)  = zipWith ($) :: [(p -> q)] -> [p] -> [q] 
-- (c') = zipWith (,) :: [a] -> [b] -> [(a, b)]
-- (d)  = (. snd) :: (y -> c) -> (x, y) -> c
-- (d') = (. length) :: (Int -> c) -> [t] -> c
-- (e)  = \f -> f (f True) :: (Bool -> Bool) -> Bool
-- (e') = \g -> not (g 'a') :: (Char -> Bool) -> Bool
-- (f)  = \f x -> (f x) x :: (a -> a -> b) -> a -> b



-- ============================================================================
-- STASJON 2  Rekursjon på lister og "alle mulige" (60 min)
-- ============================================================================

{-
  ## 2  Rekursjon på lister og "alle mulige"

  Del 1 av nesten alle eksamener er "programmer følgende funksjoner".
  Oppskriften: hva er svaret for `[]`? Hvis du har svaret for halen `xs`,
  hvordan lager du svaret for `x:xs`?

  2.5–2.8 er "alle mulige"-oppgaver (som `split` i 2019, `perm` i
  2024konte og `allExp` i 2019). Der er oppskriften: ta det rekursive
  svaret for halen (en liste av løsninger), og bygg nye løsninger med `map`
  eller en listekomprehensjon.
-}

{-
  **2.1.** `hverAndre :: [a] -> [a]` beholder elementene på plass 0, 2, 4, ...
  Bruk mønstre, ikke indekser.

  ```haskell
  hverAndre "abcdefg"  = "aceg"
  hverAndre [1,2]      = [1]
  hverAndre ""         = ""
  ```
-}

hverAndre :: [a] -> [a]
hverAndre [] = [] 
hverAndre (x:y:xs) = x : hverAndre xs
hverAndre xs = xs

{-
  **2.2.** `veksle :: [a] -> [a] -> [a]` tar annenhver fra hver liste. Når den
  ene er tom, kommer resten av den andre.

  ```haskell
  veksle [1,2,3] [10,20]  = [1,10,2,20,3]
  veksle "ab" "xyz"       = "axbyz"
  ```
-}

veksle :: [a] -> [a] -> [a]
veksle [] ys = ys
veksle xs [] = xs
veksle (x:xs) (y:ys) = x : y : veksle xs ys

{-
  **2.3.** ⭐ `flett :: Ord a => [a] -> [a] -> [a]` fletter to sorterte lister
  til én sortert liste.

  ```haskell
  flett [1,4,9] [2,3,10,11]  = [1,2,3,4,9,10,11]
  ```
-}

flett :: Ord a => [a] -> [a] -> [a]
flett [] ys = ys
flett xs [] = xs
flett (x:xs) (y:ys) 
  | x <= y = x : flett xs (y:ys)
  | otherwise = y : flett xs ys


{-
  **2.4.** ⭐ Flettesortering, i samme stil som `ins`/`isort` fra 2019:

  (a) `halver :: [a] -> ([a],[a])` deler lista på midten (du kan bruke
      `splitAt` og `length`): `halver [1,2,3,4,5] = ([1,2],[3,4,5])`
  (b) `msort :: Ord a => [a] -> [a]`: tom liste og liste med ett element er
      sortert. Ellers halver, sorter hver halvdel rekursivt og flett.

  ```haskell
  msort [5,2,9,1,5,6]  = [1,2,5,5,6,9]
  ```

  Hvorfor trenger `msort` *både* `[]` og `[x]` som basistilfeller? Svar i en kommentar.
-}

-- (a)
halver :: [a] -> ([a], [a])
halver xs = splitAt (length xs `div` 2) xs

-- (b)
msort :: Ord a => [a] -> [a]
msort [] = []
msort [x] = [x]
msort xs = flett (msort a) (msort b)
  where (a, b) = halver xs

  -- vi trenger to basistilfeller her siden en tom liste og en liste som bare har 1 element er teknisk sett sortert. 
  -- Man kan ikke endre på rekkefølgen til verken av disse to listene. Samtidig, om msort kommer til en ugjevn liste, flett (msort []) (msort (x))
  -- kommer den til å uendelig gå gjennom listen uten basistilfeller for begge to sider

{-
  **2.5.** ⭐ `settInnOveralt :: a -> [a] -> [[a]]` setter `x` inn på hver mulige
  plass i lista.

  ```haskell
  settInnOveralt 0 [1,2]    = [[0,1,2],[1,0,2],[1,2,0]]
  settInnOveralt 'x' "ab"   = ["xab","axb","abx"]
  settInnOveralt 7 []       = [[7]]
  ```

  Tips: den første løsningen er alltid `x:y:ys`. Hvor kommer resten fra?
-}

settInnOveralt :: a -> [a] -> [[a]]
settInnOveralt x [] = [[x]]
settInnOveralt x (y:ys) = (x:y:ys) : map (y:) (settInnOveralt x ys)

{-
  **2.6.** ⭐ `delmengder :: [a] -> [[a]]` gir alle delmengdene (delsekvensene)
  av lista. Hver delmengde enten *har med* hodet, eller *har det ikke med*.

  ```haskell
  delmengder [1,2,3]  = [[1,2,3],[1,2],[1,3],[1],[2,3],[2],[3],[]]
  delmengder []       = [[]]
  ```

  (Rekkefølgen kan være en annen hos deg. Det viktige er at alle 8 er med.)
-}

delmengder :: [a] -> [[a]]
delmengder [] = [[]]
delmengder (x:xs) = map (x:) r ++ r
  where r = delmengder xs

{-
  **2.7.** `summerTil :: Int -> [Int] -> [[Int]]` gir alle delmengdene med
  sum `n`. Bruk `delmengder`.

  ```haskell
  summerTil 5 [1,2,3,4]  = [[1,4],[2,3]]
  summerTil 6 [1,2,3]    = [[1,2,3]]
  ```
-}

summerTil :: Int -> [Int] -> [[Int]]
summerTil s xs = filter (\ys -> s == sum ys) (delmengder xs)

{-
  **2.8.** ★ `velg :: Int -> [a] -> [[a]]` gir alle måter å velge `k` elementer
  på, i samme rekkefølge som de står i lista. Uten `delmengder` denne gangen:
  tenk på de tre tilfellene `k == 0`, tom liste, og `x:xs`.

  ```haskell
  velg 2 "abcd"  = ["ab","ac","ad","bc","bd","cd"]
  velg 0 "abc"   = [""]
  velg 4 "abc"   = []
  ```
-}

velg :: Int -> [a] -> [[a]]
velg 0 xs = [[]]
velg _ [] = []
velg k (x:xs) 
  | k > length (x:xs) = []
  | otherwise = map (x:) (velg (k - 1) xs) ++ (velg k xs)



-- ============================================================================
-- STASJON 3  foldr, foldl, (.), zipWith, iterate (60 min)
-- ============================================================================

{-
  ## 3  Høyereordens funksjoner

  Husk:
  - `foldr f e [a,b,c] = f a (f b (f c e))`: lambdaen er `\x acc -> ...`
  - `foldl f e [a,b,c] = f (f (f e a) b) c`: lambdaen er `\acc x -> ...`
  - `zipWith f xs (drop 1 xs)` ser på hvert nabopar.
  - `foldr (.) id [f,g,h] = f . g . h`

  Når oppgaven sier "med foldr", skal svaret være ett kall til `foldr`,
  uten egen rekursjon.
-}

{-
  **3.1.** ⭐ `nGanger :: Int -> (a -> a) -> a -> a` bruker `f` `n` ganger på `x`.

  (a) med rekursjon
  (b) som `nGanger'`, med `foldr`, `(.)`, `id` og `replicate`, uten rekursjon

  ```haskell
  nGanger 3 (*2) 1      = 8
  nGanger 2 ('a':) "b"  = "aab"
  nGanger 0 (+1) 5      = 5
  ```
-}

-- (a)
nGanger :: Int -> (a -> a) -> a -> a
nGanger 0 _ x = x
nGanger n f x = nGanger (n - 1) f (f x)

-- (b)
nGanger' n f x = foldr (.) (id) (replicate n f) x

-- ----------------------------------------------------------------------------
-- 3F  Foldtrening: x, acc og parentesene (ekstra, før 3.2)
-- ----------------------------------------------------------------------------

{-
  ## 3F  Foldtrening

  Tavla: i hvert steg visker du ut `acc` og skriver det lambdaen gir tilbake.
  Den gamle `acc` legges ikke til noe. Den er allerede med inni den nye.

  | | foldr | foldl |
  |---|---|---|
  | Lambda | `\x acc -> ...` | `\acc x -> ...` |
  | `acc` betyr | svaret for resten (til høyre) | svaret så langt (til venstre) |
  | Første steg bruker | siste element og startverdien | startverdien og første element |

  Parentesene: står `acc` til høyre i lambdaen (`x : acc`), vokser de mot
  høyre: `3 : (2 : (1 : []))`. Står `acc` til venstre (`acc ++ x`), vokser de
  mot venstre: `(("" ++ "a") ++ "b") ++ "c"`.

  Kortform: `foldr (op) e` = `foldr (\x acc -> x op acc) e`
            `foldl (op) e` = `foldl (\acc x -> acc op x) e`

  **Del I (papir):** for hver oppgave skriver du (1) tavle-tabellen
  (`acc`, `x`, ny `acc`), (2) uttrykket med alle parentesene og (3) svaret.
  Skriv det i en kommentar FØR du sjekker i GHCi.
-}

{-
  **F.1.** `foldr (\x acc -> acc - x) 0 [1,2,3]`
  (Obs: det er foldr, men `acc` står til venstre i lambdaen.)
-}

-- ((acc - x3) - x2) - x1
-- ((0 - 3) - 2) - 1 = ((-3) - 2) - 1 = -6

{-
  **F.2.** `foldl (\acc x -> 2*acc + x) 0 [1,1,0]`
-}

-- 2* (2* (2*acc + x1) + x2) + x3 = 2* (2* (2*0 + 1) + 1) + 0
-- 2* (2* (1) + 1) + 0 = 2* (3) + 0 = 6 

{-
  **F.3.** `foldr (\x acc -> if x > 0 then x : acc else acc) [] [3,-1,4,-5]`
-}

-- 3 : (4 : []) = [3, 4] 

{-
  **F.4.** `foldl (\acc x -> acc ++ [x, x]) [] "ab"`
-}

-- ([] ++ ['a', 'a']) ++ ['b', 'b'] = "aabb"


{-
  **F.5.** `foldr (\x acc -> [x] : acc) [] "hei"`
-}

-- ['h'] : (['e'] : (['i'] : [])) = [['h'], ['e'], ['i']]


{-
  **F.6.** To nesten like:

  (a) `foldl (\acc x -> x) 0 [7,8,9]`
  (b) `foldr (\x acc -> x) 0 [7,8,9]`

  Hvorfor blir svarene forskjellige?
-}

-- (a)
-- 9

-- (b)
-- 7

-- svarene er forskjellige fordi foldl itererer fra venstre, og foldr fra høyre

{-
  **F.7.** Akkumulatoren kan være et par. Paret tas fra hverandre i lambdaen:

  `foldr (\x (s, n) -> (s + x, n + 1)) (0, 0) [5,1,3]`

  Tabellen har nå to kolonner for acc: `s` og `n`.
-}

-- ((((0 + 3) + 1) + 5), (((0 + 1) + 1) + 1)) = (9, 3)

{-
  **Del II: kortform og lambda**

  **F.8.** Skriv ut med lambda, og regn ut svaret:

  (a) `foldr (:) [] [1,2,3]`
  (b) `foldr max 0 [3,7,2]`
  (c) `foldl (-) 100 [10,20]`
  (d) `foldr (&&) True [True,False]`

  Og motsatt, skriv med kortform:

  (e) `foldr (\x acc -> x * acc) 1`
  (f) `foldl (\acc x -> acc + x) 0`

  (g) `foldl (\acc x -> x : acc) []` kan IKKE skrives som `foldl (:) []`.
      Hvorfor ikke? (Tips: skriv ut `foldl (:) []` med lambda, og se på
      hvilken side av `:` lista havner.)
-}

-- (a) = foldr (\x acc -> x : acc) [] [1,2,3] = [1,2,3]
-- (b) = foldr (\x acc -> max x acc) 0 [3,7,2] = 7
-- (c) = foldl (\acc x -> acc - x) 100 [10,20] = 70
-- (d) = foldr (\x acc -> x && acc) True [True,False] = False

-- (e) = foldr (*) 1
-- (f) = foldl (+) 0

-- (g) foldl (:) [] = foldl (\acc x -> acc : x) [] [1,2,3] -> (([] : 1) : 2) : 3 = [3,2,1]
-- med foldl kjører koden fra venstre til høyre som da flipper rekkefølgen


{-
  **Del III: kod med fold**

  Hver oppgave er ett kall til `foldr` eller `foldl` (det står hvilken), uten
  egen rekursjon. Start med å skrive tavle-tabellen for det første eksempelet,
  og finn ut hva ny `acc` skal være. Da har du lambdaen.
-}

{-
  **F.9.** `lengdeF :: [a] -> Int` med `foldr`. Elementet selv bryr du deg
  ikke om.

  ```haskell
  lengdeF "hei"  = 3
  lengdeF []     = 0
  ```
-}

lengdeF :: [a] -> Int
lengdeF xs = foldr (\_ acc -> acc + 1) 0 xs


{-
  **F.10.** `kvadraterF :: Int -> [Int]` med `foldr` over `[1..n]`.

  ```haskell
  kvadraterF 4  = [1,4,9,16]
  kvadraterF 0  = []
  ```
-}

kvadraterF :: Int -> [Int]
kvadraterF n = foldr (\x acc -> x^2 : acc) [] [1..n]

{-
  **F.11.** `erstattF :: Eq a => a -> a -> [a] -> [a]` bytter ut alle `a` med
  `b`, med `foldr`.

  ```haskell
  erstattF 'a' 'o' "banan"  = "bonon"
  erstattF 0 9 [0,1,0]      = [9,1,9]
  ```
-}

erstattF :: Eq a => a -> a -> [a] -> [a]
erstattF a b xs = foldr (\x acc -> if x == a then b : acc else x : acc) [] xs

{-
  **F.12.** `sisteF :: [a] -> Maybe a` gir siste element, med `foldl`.
  (Tips: se på F.6 (a). Hva må startverdien være?)

  ```haskell
  sisteF [1,2,3]  = Just 3
  sisteF ""       = Nothing
  ```
-}

sisteF :: [a] -> Maybe a
sisteF xs = foldl (\acc x -> Just x) Nothing xs


{-
  **F.13.** ⭐ `snittF :: [Double] -> Double` gir gjennomsnittet, med ÉN `foldr`
  som har et par `(sum, antall)` som akkumulator (se F.7). Du kan anta at
  lista ikke er tom. Etter folden deler du. Det kan gjøres med `where` eller
  `let`. (Dette er oppvarming til 3.6.)

  ```haskell
  snittF [2,4,9]  = 5.0
  snittF [1,2]    = 1.5
  ```
-}

snittF :: [Double] -> Double
snittF xs = snitt
  where snitt = sum / antall
        (sum, antall) = foldr (\x (sum, antall) -> (x + sum, antall + 1)) (0, 0) xs

snittFl xs = sum `div` antall
  where sum = foldr (+) 0 xs
        antall = length xs


{-
  **F.14.** ⭐ `komprimerF :: Eq a => [a] -> [a]` fjerner like naboer, med `foldr`.
  (Tips: `acc` er resten, ferdig komprimert. Se på det første elementet i
  `acc`. Er det lik `x`? Bruk `case acc of`.)

  ```haskell
  komprimerF "aaabccaa"  = "abca"
  komprimerF [1,1,2,1]   = [1,2,1]
  komprimerF ""          = ""
  ```
-}

komprimerF :: Eq a => [a] -> [a]
komprimerF xs = foldr (\x acc -> case acc of 
  [] -> [x]
  (y:_) -> if x == y then acc else x : acc
  ) [] xs


{-
  **F.15.** ★ `lopendeSum :: [Int] -> [Int]` med `foldl`. Hvert tall i svaret
  er summen av alt fram til og med den plassen.
  (Tips: `acc` er lista så langt. Du trenger det siste tallet i den, og
  tom `acc` må behandles for seg.)

  ```haskell
  lopendeSum [1,2,3,4]   = [1,3,6,10]
  lopendeSum [5,-5,5]    = [5,0,5]
  lopendeSum []          = []
  ```
-}

lopendeSum :: [Int] -> [Int]
lopendeSum xs = foldl (\acc x -> case acc of
  [] -> [x]
  _ -> acc ++ [last acc + x]  
  ) [] xs

{-
  **3.2.** `differanser :: [Int] -> [Int]` gir forskjellen mellom hvert nabopar,
  med `zipWith`.

  ```haskell
  differanser [1,4,9,16]  = [3,5,7]
  differanser [5]         = []
  ```
-}

differanser :: [Int] -> [Int]
differanser xs = zipWith (-) (drop 1 xs) xs

{-
  **3.3.** `erSortert :: Ord a => [a] -> Bool` med `zipWith` og `and`.

  ```haskell
  erSortert [1,2,2,5]  = True
  erSortert "bad"      = False
  erSortert []         = True
  ```
-}

erSortert :: Ord a => [a] -> Bool
erSortert xs = and (zipWith (<=) xs (drop 1 xs))


{-
  **3.4.** `mapIndeks :: (Int -> a -> b) -> [a] -> [b]` er som `map`, men
  funksjonen får også indeksen. Én linje.

  ```haskell
  mapIndeks (\i x -> i*x) [5,5,5]  = [0,5,10]
  mapIndeks (\i c -> if even i then toUpper c else c) "haskell"  = "HaSkElL"
  ```
-}

mapIndeks :: (Int -> a -> b) -> [a] -> [b]
mapIndeks f xs = zipWith (f) [0..] xs


{-
  **3.5.** ⭐ `takeWhileF :: (a -> Bool) -> [a] -> [a]` med `foldr`.

  ```haskell
  takeWhileF even [2,4,5,6]       = [2,4]
  takeWhileF (/= ' ') "hei du"    = "hei"
  ```
-}

takeWhileF :: (a -> Bool) -> [a] -> [a]
takeWhileF p xs = foldr (\x acc -> if p x then x : acc else []) [] xs

{-
  **3.6.** ⭐ `partisjon :: (a -> Bool) -> [a] -> ([a],[a])` med `foldr`.
  Akkumulatoren er et *par*, og lambdaen kan ta paret i et mønster:
  `\x (ja, nei) -> ...`

  ```haskell
  partisjon even [1..6]     = ([2,4,6],[1,3,5])
  partisjon isUpper "HeLLo" = ("HLL","eo")
  ```
-}

partisjon :: (a -> Bool) -> [a] -> ([a], [a])
partisjon p xs = foldr (\x (ja, nei) -> if p x then (x: ja, nei) else (ja, x: nei)) ([], []) xs


{-
  **3.7.** `lengsteOrd :: String -> String` gir det lengste ordet, med `words`
  og en fold (ikke `maximum` eller `sort`). Ved likt antall vinner det
  første ordet.

  ```haskell
  lengsteOrd "en to tre fire fem"  = "fire"
  lengsteOrd "ab cd e"             = "ab"
  ```
-}

lengsteOrd :: String -> String
lengsteOrd xs = foldr (\x acc -> if length x >= length acc then x else acc) [] (words xs)

{-
  **3.8.** Skriv om med `(.)`, uten å nevne argumentet (punktfri):

  (a) `f1 xs = sum (map (^2) (filter odd xs))`
  (b) `f2 s = length (filter (== ' ') s)`
  (c) `f3 xss = map (map toUpper) (filter (not . null) xss)`

  Og motsatt: skriv denne med argument og vanlige parenteser:

  (d) `f4 = reverse . map negate . takeWhile (> 0)`
-}

-- (a)
f1 = sum . map (^2) . (filter odd)

-- (b)
f2 = length . (filter (== ' '))

-- (c)
f3 = map (map toUpper) . filter (not . null)

-- (d)
f4 xs = reverse (map negate (takeWhile (> 0) xs))


{-
  **3.9.** `collatz :: Int -> [Int]` med `iterate` og `takeWhile`. Neste tall er
  `n div 2` hvis `n` er partall, ellers `3*n+1`, og lista stopper ved 1
  (1 er med).

  ```haskell
  collatz 6  = [6,3,10,5,16,8,4,2,1]
  collatz 1  = [1]
  ```
-}

neste :: Int -> Int
neste n 
  | even n = n `div` 2
  | otherwise = 3 * n + 1

collatz :: Int -> [Int]
collatz n = takeWhile (>1) (iterate neste n)


bestaatt :: [(String, Int)] -> Int
bestaatt xs = sum `div` length antall
  where (antall, sum) = foldr (\x (ja, sum) -> if snd x >= 40 then (x:ja, sum + snd x) else (ja, sum)) ([], 0) xs

-- ============================================================================
-- STASJON 4  Halerekursjon og induksjon (60 min)
-- ============================================================================

{-
  ## 4  Halerekursjon og induksjon

  **Halerekursiv** betyr at det rekursive kallet er det *siste* som skjer: det
  står ytterst i høyresiden, og ingenting venter på svaret. `n * fak (n-1)` er
  ikke halerekursiv, fordi `*` venter. Teknikken er en hjelpefunksjon med en
  **akkumulator** som bærer svaret så langt, og som returneres i basistilfellet.

  **Induksjon over lister**: vis påstanden for `[]` (basis), og deretter for
  `x:xs` ved å *anta* at den holder for `xs` (induksjonshypotesen, IH). Skriv
  hver overgang på egen linje og merk den med regelen du brukte:

      venstre side
    = ...           (p2)
    = ...           (IH)
    = høyre side
-}

{-
  **4.1.** ⭐ Er definisjonen halerekursiv? Svar ja/nei og begrunn med én setning.

  (a) `lengde [] = 0;  lengde (_:xs) = 1 + lengde xs`
  (b) `sfd a 0 = a;    sfd a b = sfd b (a `mod` b)`
  (c) `siste [x] = x;  siste (_:xs) = siste xs`
  (d) `snu [] = [];    snu (x:xs) = snu xs ++ [x]`
  (e) `opp n acc = if n == 0 then acc else opp (n-1) (acc+n)`
-}


{-
  **4.2.** Programmer halerekursive `sumH :: [Int] -> Int`, `fakH :: Int -> Int`
  og `snuH :: [a] -> [a]` (hver med en hjelpefunksjon med akkumulator).
-}


{-
  **4.3.** `fibH :: Int -> Int` halerekursiv, med *to* akkumulatorer (de to
  siste Fibonacci-tallene).

  ```haskell
  fibH 0 = 0,  fibH 1 = 1,  fibH 10 = 55
  ```
-}


{-
  **4.4.** ⭐ Følgende funksjon teller positive og ikke-positive tall:
-}

tell :: [Int] -> (Int,Int)
tell [] = (0,0)
tell (x:xs) = let (p,n) = tell xs in if x > 0 then (p+1,n) else (p,n+1)

{-
  `tell [3,-1,0,5] = (2,2)`. Er den halerekursiv? Gi en halerekursiv `tellH`
  (og evt. hjelpefunksjoner) slik at `tellH xs = tell xs` for alle `xs`.
-}


{-
  **4.5.** ★ Samme for denne, som deler lista i annenhver:
-}

skill :: [a] -> ([a],[a])
skill [] = ([],[])
skill (x:xs) = let (as,bs) = skill xs in (x:bs, as)

{-
  `skill [1..5] = ([1,3,5],[2,4])`, `skill "abcd" = ("ac","bd")`.
  Gi en halerekursiv `skillH`. Pass på rekkefølgen!
-}


{-
  **4.6.** ⭐ Gitt definisjonene:

  ```haskell
  a1. [] ++ ys     = ys
  a2. (x:xs) ++ ys = x : (xs ++ ys)
  s1. sum []       = 0
  s2. sum (x:xs)   = x + sum xs
  ```

  Bevis ved induksjon over `xs` at for alle lister `xs`, `ys`:
  `sum (xs ++ ys) = sum xs + sum ys`
-}


{-
  **4.7.** ⭐ Gitt `a1`, `a2` over og

  ```haskell
  l1. length []     = 0
  l2. length (x:xs) = 1 + length xs
  r1. reverse []     = []
  r2. reverse (x:xs) = reverse xs ++ [x]
  ```

  (a) Angi typene til `length` og `reverse` (for lister).
  (b) Bevis `length (xs ++ ys) = length xs + length ys`.
  (c) Bevis `length (reverse xs) = length xs`. Du får bruke (b).
-}


{-
  **4.8.** Med `m1. map f [] = []` og `m2. map f (x:xs) = f x : map f xs`, bevis
  `map f (xs ++ ys) = map f xs ++ map f ys`.
-}


{-
  **4.9.** ★ Med

  ```haskell
  f1. filter p []     = []
  f2. filter p (x:xs) = if p x then x : filter p xs else filter p xs
  ```

  bevis `filter p (xs ++ ys) = filter p xs ++ filter p ys`.
  (I induksjonssteget må du dele i to tilfeller: `p x = True` og `p x = False`.)
-}



-- ============================================================================
-- STASJON 5  Egen datatype og naturlig fold (75 min)
-- ============================================================================

{-
  ## 5  Egen datatype og naturlig fold

  Oppskriften for naturlig fold (samme som du brukte på `Uttr`):
  - ett argument per konstruktør, i samme rekkefølge
  - der konstruktøren har den rekursive typen, står `b` i stedet
  - én likning per konstruktør, og rekursivt kall på hver rekursiv del

  Vi starter med lister fordi folden der er en gammel kjenning.
-}

data Liste a = Tom | Kons a (Liste a) deriving Show

{-
  **5.1.** `fraListe :: [a] -> Liste a` og `tilListe :: Liste a -> [a]`.

  ```haskell
  fraListe "ab"                   = Kons 'a' (Kons 'b' Tom)
  tilListe (fraListe [1,2,3])     = [1,2,3]
  ```
-}


{-
  **5.2.** ⭐ Angi typen og programmer den naturlige folden `foldL` for `Liste`.
  Hvilken Prelude-funksjon ligner den på? Bruk den for å definere (ett kall til
  `foldL` hver):

  ```haskell
  lengdeL (fraListe "hei")                       = 3
  sumL (fraListe [1..10])                        = 55
  tilListe (mapL (*10) (fraListe [1,2,3]))       = [10,20,30]
  ```
-}


{-
  Nå en datatype for logiske uttrykk. `Var 'p'` er en variabel.
-}

data Logisk = Sann | Usann | Var Char | Ikke Logisk
            | Og Logisk Logisk | Eller Logisk Logisk
            deriving (Show, Eq)

e1, e2 :: Logisk
e1 = Og (Var 'p') (Ikke (Var 'q'))
e2 = Eller (Var 'p') (Ikke (Var 'p'))

{-
  **5.3.** ⭐ `evalL :: [(Char,Bool)] -> Logisk -> Bool` regner ut verdien.
  Verdien til en variabel slås opp i lista (bruk `lookup` og `case`, og gi
  `error` hvis den mangler).

  ```haskell
  evalL [('p',True),('q',False)] e1  = True
  evalL [('p',True),('q',True)]  e1  = False
  ```
-}


{-
  **5.4.** `vis :: Logisk -> String` skriver uttrykket med parenteser rundt
  hvert `&` og `|`.

  ```haskell
  vis e1                      = "(p & !q)"
  vis e2                      = "(p | !p)"
  vis (Ikke (Og Sann Usann))  = "!(T & F)"
  ```
-}


{-
  **5.5.** ⭐ Angi typen og programmer den naturlige folden `foldLog` for `Logisk`
  (seks konstruktører, så seks funksjonsargumenter pluss selve uttrykket).
-}


{-
  **5.6.** ⭐ Med ett kall til `foldLog` hver:

  (a) `antOp :: Logisk -> Int` teller operatorer (`Ikke`, `Og`, `Eller`):
      `antOp e1 = 2`, `antOp (Var 'x') = 0`
  (b) `variabler :: Logisk -> [Char]` gir variablene uten duplikater (du kan
      bruke `nub` etter folden): `variabler e1 = "pq"`,
      `variabler (Og (Var 'a') (Eller (Var 'b') (Var 'a'))) = "ab"`
  (c) `vis'` som gir det samme som `vis`
-}


{-
  **5.7.** ⭐ `tilordninger :: [Char] -> [[(Char,Bool)]]` gir alle måter å gi
  variablene en sannhetsverdi ("alle mulige" igjen!).

  ```haskell
  tilordninger "pq" = [[('p',True),('q',True)],[('p',True),('q',False)],
                       [('p',False),('q',True)],[('p',False),('q',False)]]
  tilordninger ""   = [[]]
  ```
-}


{-
  **5.8.** `tautologi :: Logisk -> Bool` er `True` hvis uttrykket er sant for
  *alle* tilordninger av variablene sine.

  ```haskell
  tautologi e2                     = True
  tautologi e1                     = False
  tautologi (Eller Sann (Var 'x')) = True
  ```
-}


{-
  Til slutt et tre der hver node kan ha *mange* barn (som i 2021konte del 3).
-}

data Rose a = R a [Rose a] deriving Show

r1 :: Rose Int
r1 = R 1 [R 2 [R 4 []], R 3 [], R 5 [R 6 [R 7 []]]]

{-
  **5.9.** Tegn `r1` på papir. Programmer `storrelseR :: Rose a -> Int` (antall
  noder) og `dybdeR :: Rose a -> Int` (antall noder på den lengste stien fra
  roten).

  ```haskell
  storrelseR r1 = 7,   dybdeR r1 = 4
  ```
-}


{-
  **5.10.** ★ Angi typen til den naturlige folden for `Rose` (hint: konstruktøren
  har en *liste* av rekursive deler, så funksjonen får en `[b]`). Programmer
  den, og bruk den til å summere alle tallene i `r1` (svar: 28).
-}



-- ============================================================================
-- STASJON 6  Fra tekst til uttrykk: prefiks-parser (45 min)
-- ============================================================================

{-
  ## 6  Prefiks-parser

  Nå leser vi `Logisk` fra tekst i *prefiks* (operatoren først, som i 2019):
  `T`, `F`, en liten bokstav (variabel), `! e`, `& e1 e2`, `| e1 e2`.
  Tokens skilles med mellomrom, så `words` er nok.

  Teknikken (rekursiv nedstigning): `les` spiser starten av token-lista og
  gir tilbake uttrykket *og resten* av tokens. For `&` leser du ett uttrykk,
  så et nytt uttrykk fra det som ble igjen. Bruk `case` på `Maybe`, som i
  `kjorAlle` fra Øvingssett 2.
-}

{-
  **6.1.** ⭐ `les :: [String] -> Maybe (Logisk, [String])`

  ```haskell
  les ["&","a","!","b"]  = Just (Og (Var 'a') (Ikke (Var 'b')), [])
  les ["!","T","x"]      = Just (Ikke Sann, ["x"])
  les ["&","a"]          = Nothing
  les ["?"]              = Nothing
  ```
-}


{-
  **6.2.** ⭐ `parse :: String -> Maybe Logisk` gir `Just` bare hvis *hele*
  strengen er ett uttrykk (ingen tokens igjen).

  ```haskell
  parse "& a ! b"       = Just (Og (Var 'a') (Ikke (Var 'b')))
  parse "| ! p & q T"   = Just (Eller (Ikke (Var 'p')) (Og (Var 'q') Sann))
  parse "& a b c"       = Nothing
  parse "& a"           = Nothing
  ```
-}


{-
  **6.3.** `visPrefiks :: Logisk -> String` går motsatt vei, slik at
  `parse (visPrefiks e) == Just e` for alle `e`.

  ```haskell
  visPrefiks e1  = "& p ! q"
  ```
-}



-- ============================================================================
-- STASJON 7  IO-løkke med tilstand (60 min)
-- ============================================================================

{-
  ## 7  IO-løkke med tilstand

  Mønsteret fra alle IO-oppgavene:

  ```haskell
  lokke tilstand = do
    linje <- getLine
    case words linje of
      ["q"] -> return ()
      ...   -> do ... ; lokke nyTilstand
      _     -> do putStrLn "..."; lokke tilstand
  ```

  Husk: lag teksten med en vanlig funksjon først, og skriv den ut til slutt.
  `<-` bare på IO-aksjoner, `let` for vanlige verdier.
-}

{-
  **7.1.** `gjett :: Int -> IO ()` lar brukeren gjette på det hemmelige tallet.
  Etter hver gjetning skrives `For lavt`, `For hoyt` eller `Riktig etter N forsok`.
  (Hint: løkken trenger antall forsøk som tilstand, så lag en hjelpeaksjon.)

  ```
  > gjett 42
  50
  For hoyt
  30
  For lavt
  42
  Riktig etter 3 forsok
  ```
-}
gjett :: Int -> IO ()
gjett x = loop x 1

loop :: Int -> Int -> IO ()
loop x acc = do
  input <- getLine
  let tall = read input
  if tall > x then do
    putStrLn "For hoyt"
    loop x (acc + 1)
    else if 
      tall < x then do
        putStrLn "For lavt"
        loop x (acc + 1)
    else do
      putStrLn ("Riktig etter " ++ show acc ++ " forsok")
      return ()

{-
  Resten av stasjonen bygger en handleliste. Tilstanden er `[(String,Int)]`
  (vare, antall).
-}

{-
  **7.2.** `visListe :: [(String,Int)] -> String` (vanlig funksjon!) lager en
  nummerert tekst med én vare per linje.

  ```haskell
  visListe [("melk",2),("egg",6)]  = "1. melk x2\n2. egg x6\n"
  ```
-}


{-
  **7.3.** `leggTil :: String -> Int -> [(String,Int)] -> [(String,Int)]` legger
  til en vare. Finnes den fra før, økes antallet. `fjern :: String -> [(String,Int)]
  -> [(String,Int)]` fjerner en vare.

  ```haskell
  leggTil "egg" 6 [("melk",2)]              = [("melk",2),("egg",6)]
  leggTil "melk" 1 [("melk",2),("egg",6)]   = [("melk",3),("egg",6)]
  fjern "melk" [("melk",2),("egg",6)]       = [("egg",6)]
  ```
-}


{-
  **7.4.** ⭐ `handel :: [(String,Int)] -> IO ()` leser én kommando per linje:

  - `+ vare n`: legg til `n` av varen (`n` skal bare være siffer; ellers
    skriv `Ugyldig antall`)
  - `- vare`: fjern varen
  - `vis`: skriv ut lista med `visListe`
  - `q`: avslutt
  - alt annet: skriv `Ukjent kommando`

  ```
  > handel []
  + melk 2
  + egg 6
  + melk 1
  vis
  1. melk x3
  2. egg x6
  - melk
  + ost mye
  Ugyldig antall
  vis
  1. egg x6
  hei
  Ukjent kommando
  q
  ```
-}


{-
  **7.5.** ★ `handelA` er som `handel`, men har også kommandoen `angre`, som
  går tilbake til lista slik den var før forrige endring (flere ganger på rad,
  helt til start). Er det ingenting å angre, skriv `Ingenting å angre`.
  (Hint: tilstanden blir en liste av lister: den nåværende først, og de
  gamle bak.)
-}



-- ============================================================================
-- STASJON 8  Typeavledning (45 min)
-- ============================================================================

{-
  ## 8  Typeavledning

  For hver: (1) skriv med λ, (2) sett opp likningene med t1–t4,
  (3) løs med u1–u6 fra vedlegget (eller regel 1–4 og {mengde}-stegene fra
  Skivdals notat), (4) les av typen,
  eller vis hvor du får NO. Husk at u5 *beholder* likningen `x = t`.

  θ(not) = Bool → Bool,  θ(True) = Bool,  θ('c') = Char,  θ((:)) = a → [a] → [a]
-}

{-
  **8.1.** `to f x = f (f x)`
-}


{-
  **8.2.** ⭐ `s f g x = f x (g x)`
-}


{-
  **8.3.** `bak f g x = f (g x) x`
-}


{-
  **8.4.** `ikke2 f = not (f (f True))`
-}


{-
  **8.5.** `dobbel x xs = (:) x ((:) x xs)`
-}


{-
  **8.6.** ⭐ `\x -> x x`   (her skal du få NO: hvilken regel, og hvorfor?)
-}


{-
  **8.7.** ⭐ `\f -> f (f True) 'c'`   (også NO, men med en annen regel enn 8.6)
-}


{-
  **8.8.** ★ `\x -> \f -> f x (f x)`
-}



-- ============================================================================
-- STASJON 9  Generalprøve: mini-eksamen (75 min, på tid!)
-- ============================================================================

{-
  ## 9  Generalprøve

  Sett en klokke på 75 minutter. Ikke bla opp i fila, og ikke bruk GHCi før
  tiden er ute. Skriv alt først, og test etterpå.

  | Del | Tema                  | Vekt |
  |-----|-----------------------|------|
  | G.1 | Velg/angi             | 15%  |
  | G.2 | Listefunksjon         | 20%  |
  | G.3 | Datatype og fold      | 30%  |
  | G.4 | Halerekursjon         | 15%  |
  | G.5 | Typeavledning         | 20%  |
-}

{-
  **G.1.** (a) Hva gir `[y | (x,y) <- zip [1..] "abcde", x `mod` 2 == 0]`?
  (b) Hva er typen til `foldr (\x acc -> x : take 1 acc) []`?
  (c) Hva gir `take 3 (iterate (`div` 2) 100)`?
-}


{-
  **G.2.** `okende :: [Int] -> [[Int]]` deler lista i strengt stigende biter.

  ```haskell
  okende [1,2,5,3,4,1]  = [[1,2,5],[3,4],[1]]
  okende [3,2,1]        = [[3],[2],[1]]
  okende []             = []
  ```
-}


{-
  **G.3.** Et filsystem:
-}

data Fil = Fil String Int | Mappe String [Fil] deriving Show

hjem :: Fil
hjem = Mappe "hjem" [ Fil "a.txt" 10
                    , Mappe "bilder" [Fil "b.png" 200, Fil "c.png" 300]
                    , Mappe "tom" [] ]

{-
  (a) `str :: Fil -> Int` gir total størrelse: `str hjem = 510`
  (b) `filnavn :: Fil -> [String]` gir navnene på alle filene (ikke mappene):
      `filnavn hjem = ["a.txt","b.png","c.png"]`
  (c) Angi typen og programmer den naturlige folden `foldFil`, og definer
      `str` på nytt med ett kall til den.
  (d) `sti :: String -> Fil -> Maybe [String]` gir stien til en fil:

  ```haskell
  sti "c.png" hjem  = Just ["hjem","bilder","c.png"]
  sti "a.txt" hjem  = Just ["hjem","a.txt"]
  sti "x" hjem      = Nothing
  ```
-}


{-
  **G.4.** Er `maks` halerekursiv? Gi en halerekursiv `maksH` slik at
  `maksH xs = maks xs` for hver ikke-tom `xs`.

  ```haskell
  maks [x]    = x
  maks (x:xs) = max x (maks xs)
  ```
-}


{-
  **G.5.** Skriv med λ og avled typen med Hindley-Milner og M-M:
  `k f g x = g (f x x)`
-}

-- Johanness oppgave
-- IO -> Tar inn liste med tall, enter når listen er ferdig, tar listen og sorterer dem, lage sorterings algoritme selv,
-- organisere den sorterte listen til et binert søketre.
-- Bruker gir kommando etterpå, for eks 3, er tallet 3 i treet? True False, effektiv søkealgoritme gjennom treet.
-- Optional: Insert kommando for å sette inn et element i treet.

data Tre = Empty | Node Tre Int Tre
  deriving Show

sorter :: Ord a => [a] -> [a]
sorter [] = []
sorter (x:xs) = (sorter mindre) ++ [x] ++ (sorter storre)
  where mindre = filter (< x) xs
        storre = filter (>= x) xs

byggTre :: [Int] -> Tre
byggTre [] = Empty
byggTre xs = Node (byggTre v) m (byggTre h)
  where (v, m:h) = (splitAt (length xs `div` 2) xs)

finnes :: Int -> Tre -> Bool
finnes n Empty = False
finnes n (Node v x h)
  | n > x = finnes n h
  | n < x = finnes n v
  | otherwise = True

settInn :: Int -> Tre -> Tre
settInn n Empty = Node Empty n Empty
settInn n tre@(Node v x h)
  | n > x = Node v x (settInn n h)
  | n < x = Node (settInn n v) x h
  | otherwise = tre

lesTall :: [Int] -> IO [Int]
lesTall xs = do
  putStrLn "Skriv inn et tall du vil legge inn i listen:"
  tall <- getLine
  if tall == "" then
    return (xs) else lesTall (read tall : xs)

lesTall' :: [Int] -> IO [Int]
lesTall' xs =
  putStrLn "Sriv inn et tall du vil legge inn i listen:" >>
  getLine >>= \tall ->
    if tall == "" then
      return (xs) else lesTall' (read tall : xs)

loop :: Tre -> IO ()
loop tre = do
  putStrLn "Skriv inn et tall du vil lete etter eller sette inn i treet:"
  input <- getLine
  case words input of
    [] -> return ()
    [tall] -> do 
      print (finnes (read input) tre) 
      loop tre
    ["x", tall] -> do 
      loop (settInn (read tall) tre)
    _ -> error"Ugyldig input"

loop' :: Tre -> IO ()
loop' tre = 
  putStrLn "Skriv inn et tall du vil lete etter eller sette inn i treet:" >>
  getLine >>= \input ->
    case words input of
      [] -> return ()
      [tall] -> 
        print (finnes (read input) tre) >> 
        loop' tre
      ["x", tall] ->
        loop' (settInn (read tall) tre)
      _ -> putStrLn "Ugyldig input" >>
        loop' tre

main :: IO ()
main = do
  liste <- lesTall []
  let sortertListe = sorter liste
  let nyttTre = byggTre sortertListe
  loop nyttTre

main' :: IO ()
main' = 
  lesTall' [] >>= \liste ->
  let sortertListe = sorter liste in
  let nyttTre = byggTre sortertListe in
  loop' nyttTre