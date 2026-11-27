{-# LANGUAGE DataKinds #-}
module Ovelse_03 where
import Data.Char
import Data.List

{-
  # Øvingssett 3: samme teknikker som kont 2021, del 1 og 2

  Dette er ikke en ekte eksamen. Det er nye oppgaver som øver på de samme
  teknikkene som du brukte i Eksamen_2021konte, del 1 og 2:

  - A  Rekursjon på et tall og en liste        (som 1.1 abc, 1.2 tryggIndeks)
  - B  Indekser og glidende vinduer           (som 1.3 inds)
  - C  Sorter, grupper, tell                  (som 1.4 ordTeller)
  - D  Siffer, baser og feilmeldinger         (som 1.5 dec)
  - E  Lister i flere lag                     (som 2.1 antLinjer/antOrd, 2.2 eqs)
  - T  Binære trær                           (som var_01 del 3, 2017 1.4)

  Hver del starter lett og blir gradvis vanskeligere. Den første oppgaven i
  hver del er nesten lik eksamensoppgaven, og de neste vrir litt på den.

  Samme regler som på eksamen:

  - Programmer og angi typen til alle hjelpefunksjoner som du selv innfører.
  - Bruker du funksjoner fra andre moduler enn Prelude (sort, group,
    digitToInt, ...), skriv typen deres i en kommentar.
  - Test hvert eksempel i GHCi før du går videre.
-}


{-
  ## A  Rekursjon på et tall og en liste

  Teknikken: tell `n` ned med én for hvert kall. Bestem hva som skjer når
  `n` er 0 (eller lista er tom), og legg ett element foran i hvert steg.
  Ikke bruk `replicate`, `!!`, `take` eller `drop` i denne delen.
-}

{-
  **A.1.** Programmer `gjenta :: Int -> a -> [a]` som gir en liste med `n`
  kopier av `x`. For `n <= 0` blir lista tom.

  ```haskell
  gjenta 3 'x'   = "xxx"
  gjenta 0 'x'   = ""
  gjenta 2 True  = [True,True]
  ```
-}

gjenta :: Int -> a -> [a]
gjenta n s
  | n > 0 = s : gjenta (n - 1) s
  | otherwise = []


{-
  **A.2.** Programmer `ramme :: t -> t -> Int -> t -> [t]`. Kallet
  `ramme a m n b` gir `a`, så `n` kopier av `m`, og til slutt `b`.
  Du kan bruke `gjenta` fra A.1.

  ```haskell
  ramme '<' '=' 3 '>'  = "<===>"
  ramme 0 1 0 9        = [0,9]
  ```
-}

ramme :: t -> t -> Int -> t -> [t]
ramme a m n b = a : gjenta n m ++ [b]


{-
  **A.3.** Programmer `annenhver :: Int -> a -> a -> [a]` som gir en liste
  med `n` elementer som veksler mellom `x` og `y`, og starter med `x`.

  Tips: hva skjer hvis du bytter plass på `x` og `y` i det rekursive kallet?

  ```haskell
  annenhver 5 'x' 'o'  = "xoxox"
  annenhver 4 1 0      = [1,0,1,0]
  annenhver 0 'a' 'b'  = ""
  ```
-}

annenhver :: Int -> a -> a -> [a]
annenhver n x y
  | n > 0 = x : annenhver (n - 1) y x
  | otherwise = []


{-
  **A.4.** Programmer `byttPaa :: Int -> t -> [t] -> [t]`. Kallet
  `byttPaa n y xs` bytter ut elementet med indeks `n` i `xs` med `y`. Er `n`
  ikke en lovlig indeks, kommer lista tilbake uendret. Samme kappløp som i
  `tryggIndeks`: `n` og lista teller ned i takt. Men nå må du ta vare på
  elementene du går forbi.

  ```haskell
  byttPaa 1 'X' "abc"     = "aXc"
  byttPaa 0 9 [1,2]       = [9,2]
  byttPaa 5 'X' "abc"     = "abc"
  byttPaa (-1) 'X' "abc"  = "abc"
  ```
-}

byttPaa :: Int -> t -> [t] -> [t]
byttPaa 0 y (x:xs) = y : xs
byttPaa _ _ [] = []
byttPaa n y (x:xs) = x : byttPaa (n - 1) y xs


{-
  ## B  Indekser og glidende vinduer

  Teknikken: `zip [0..] xs` setter et nummer på hvert element, og
  `take n (drop i xs)` er "vinduet" med bredde `n` på posisjon `i`. Bruk
  list comprehension: *det du vil ha ut* `|` *hvor det kommer fra*, *betingelse*.
-}

{-
  **B.1.** Programmer `nummerer :: [a] -> [(Int,a)]` som setter indeksen
  foran hvert element.

  ```haskell
  nummerer "abc"  = [(0,'a'),(1,'b'),(2,'c')]
  ```
-}

nummerer :: [a] -> [(Int, a)]
nummerer xs = zip [0..] xs


{-
  **B.2.** Programmer `storeBokstaver :: String -> [Int]` som gir indeksene
  til alle store bokstaver. (`isUpper :: Char -> Bool` finnes i `Data.Char`.)

  ```haskell
  storeBokstaver "heiPaaDeg"  = [3,6]
  storeBokstaver "abc"        = []
  ```
-}

storeBokstaver :: String -> [Int]
storeBokstaver xs = [i | (i, x) <- zip [0..] xs, isUpper x]

{-
  **B.3.** Programmer `vinduer :: Int -> [a] -> [[a]]` som gir alle vinduene
  med bredde `n`, fra venstre mot høyre. Bare hele vinduer skal være med, så
  tenk over hvilken som er den siste posisjonen et vindu kan starte på.

  ```haskell
  vinduer 2 "abcd"       = ["ab","bc","cd"]
  vinduer 3 [1,2,3,4,5]  = [[1,2,3],[2,3,4],[3,4,5]]
  vinduer 5 "abc"        = []
  ```
-}

vinduer :: Int -> [a] -> [[a]]
vinduer n xs = [take n (drop i xs) | i <- [0..length xs - n]]


{-
  **B.4.** Programmer `startsMed :: String -> String -> Bool` som sjekker om
  den andre strengen starter med den første. Bruk `take` og `length`, ikke
  `isPrefixOf`.

  ```haskell
  startsMed "ab" "abc"    = True
  startsMed "ac" "abc"    = False
  startsMed ""   "abc"    = True
  startsMed "abcd" "abc"  = False
  ```
-}

startsMed :: String -> String -> Bool
startsMed xs ys = xs == take xL ys
  where xL = length xs


{-
  **B.5.** Programmer `antallForekomster :: String -> String -> Int` som
  teller hvor mange ganger den første strengen forekommer i den andre.
  Treff kan overlappe, akkurat som i `inds`. Bruk gjerne `startsMed`.

  ```haskell
  antallForekomster "aa" "aaaa"       = 3
  antallForekomster "ab" "xabaabbab"  = 3
  antallForekomster "z"  "abc"        = 0
  ```
-}

antallForekomster :: String -> String -> Int
antallForekomster xs ys = length [i | (i, _) <- zip [0..] ys, startsMed xs (drop i ys)]


{-
  **B.6.** Programmer `foersteIndeks :: String -> String -> Maybe Int` som
  gir indeksen til det første treffet, eller `Nothing` hvis det ikke finnes
  noe. Tips: lag lista med alle treff først, og se så på om den er tom.

  ```haskell
  foersteIndeks "ab" "xabab"  = Just 1
  foersteIndeks "zz" "abc"    = Nothing
  ```
-}

foersteIndeks :: String -> String -> Maybe Int
foersteIndeks xs ys = case [i | (i, _) <- zip [0..] ys, startsMed xs (drop i ys)] of
  [] -> Nothing
  (i:_) -> Just i

{-
  ## M  Mellomspill: Maybe, Just, Nothing og case

  `Maybe` er en boks som enten har noe i seg eller er tom:

      Just 5     en boks med 5 i
      Nothing    en tom boks

  - `Maybe Int` er TYPEN ("kanskje en Int"). Den står bare i typesignaturen.
  - `Just ...` og `Nothing` er VERDIENE. Det er dem du skriver i koden.
  - For å få noe UT av boksen må du sjekke om den er tom, med mønstre
    eller med `case ... of`.

  Først tre ferdige eksempler (les dem og prøv dem i GHCi), så øvelser.
-}

-- Eksempel 1: mønstre på Maybe, på samme måte som [] og (x:xs) på lister.
-- `Just x` åpner boksen og kaller innholdet x.
beskriv :: Maybe Int -> String
beskriv Nothing  = "tom boks"
beskriv (Just x) = "boksen har " ++ show x

--   beskriv (Just 5)  = "boksen har 5"
--   beskriv Nothing   = "tom boks"


-- Eksempel 2: NØYAKTIG det samme som eksempel 1, men med case.
-- case gjør de samme mønstrene, bare inni funksjonen.
beskriv' :: Maybe Int -> String
beskriv' m = case m of
  Nothing -> "tom boks"
  Just x  -> "boksen har " ++ show x


-- Eksempel 3: case på noe du REGNER UT (ikke et argument).
-- `lookup :: Eq a => a -> [(a,b)] -> Maybe b` fra Prelude slår opp i en
-- liste av par. Navnet finnes kanskje ikke, derfor gir den Maybe.
telefon :: String -> String
telefon navn = case lookup navn [("ola","12345678"), ("kari","87654321")] of
  Nothing -> "ukjent"
  Just nr -> navn ++ ": " ++ nr

--   telefon "kari"  = "kari: 87654321"
--   telefon "per"   = "ukjent"
--
-- Her MÅ du bruke case: det du vil se på (resultatet av lookup) er ikke et
-- argument, så du kan ikke matche på det til venstre for =.


{-
  **M.1.** Programmer `tryggHode :: [a] -> Maybe a` som gir det første
  elementet i en `Just`, eller `Nothing` for en tom liste. Bruk mønstre.

  ```haskell
  tryggHode [3,4]  = Just 3
  tryggHode "hei"  = Just 'h'
  tryggHode []     = Nothing
  ```
-}

tryggHode :: [a] -> Maybe a
tryggHode xs = case xs of
  [] -> Nothing
  (x:xs) -> Just x

-- eller :

tryggHodet :: [a] -> Maybe a
tryggHodet [] = Nothing
tryggHodet (x:xs) = Just x


{-
  **M.2.** Programmer `ellers :: Maybe a -> a -> a` som tar innholdet ut av
  boksen, eller gir reserveverdien hvis boksen er tom. (Som `def` i
  `tryggIndeks`!)

  ```haskell
  ellers (Just 5) 0  = 5
  ellers Nothing  0  = 0
  ```
-}

ellers :: Maybe a -> a -> a
ellers (Just x) _ = x
ellers Nothing e = e

{-
  **M.3.** Programmer `pluss1 :: Maybe Int -> Maybe Int` som legger 1 til
  tallet i boksen. En tom boks forblir tom. Husk at svaret også skal være
  en boks.

  ```haskell
  pluss1 (Just 4)  = Just 5
  pluss1 Nothing   = Nothing
  ```
-}

pluss1 :: Maybe Int -> Maybe Int
pluss1 (Just x) = Just (x + 1)
pluss1 Nothing = Nothing

{-
  **M.4.** Programmer `tryggDel :: Int -> Int -> Maybe Int` som deler det
  første tallet på det andre med `div`, men gir `Nothing` i stedet for å
  krasje når man deler på 0.

  ```haskell
  tryggDel 10 2  = Just 5
  tryggDel 7 0   = Nothing
  ```
-}

tryggDel :: Int -> Int -> Maybe Int
tryggDel _ 0 = Nothing
tryggDel x y = Just (x `div` y)


{-
  **M.5.** Programmer `foersteStore :: String -> Maybe Char` som gir den
  første store bokstaven i strengen. Bruk `case` på `filter isUpper s`,
  på samme måte som i eksempel 3 og B.6.

  ```haskell
  foersteStore "heiPaaDeg"  = Just 'P'
  foersteStore "abc"        = Nothing
  ```
-}

foersteStore :: String -> Maybe Char
foersteStore xs = case filter isUpper xs of
  [] -> Nothing
  (x:_) -> Just x


{-
  ## C  Sorter, grupper, tell

  Teknikken fra kortbunken: klipp opp, `sort`, `group`, og gjør så hver
  bunke om til det du trenger (`head` gir hva, `length` gir hvor mange).
  Husk `import Data.List` (står øverst) og typene til `sort` og `group`.
-}

{-
  **C.1.** Programmer `tegnTeller :: String -> [(Char,Int)]` som teller hvor
  mange ganger hvert tegn forekommer, sortert etter tegnet. En `String` er
  allerede en liste av tegn, så du trenger ikke klippe den opp.

  ```haskell
  tegnTeller "banana"  = [('a',3),('b',1),('n',2)]
  tegnTeller ""        = []
  ```
-}

tegnTeller :: String -> [(Char, Int)]
tegnTeller xs = [(head tegn, length tegn) | tegn <- list]
  where list = group (sort xs)


{-
  **C.2.** Programmer `ordLengder :: String -> [(Int,Int)]` som gir par
  `(lengde, antall)`: hvor mange ord det finnes av hver lengde, sortert
  etter lengden. Tips: gjør ordene om til lengder *før* du sorterer.

  ```haskell
  ordLengder "en to tre fire"  = [(2,2),(3,1),(4,1)]
  ```
-}

ordLengder :: String -> [(Int, Int)]
ordLengder xs = [(head o, length o)| o <- ord]
  where ord = group (sort (map length (words xs)))


{-
  **C.3.** Programmer `unikeOrd :: String -> [String]` som gir ordene som
  forekommer nøyaktig én gang, sortert alfabetisk. Tips: en betingelse i
  list comprehension.

  ```haskell
  unikeOrd "a b a c b d"  = ["c","d"]
  ```
-}

unikeOrd :: String -> [String]
unikeOrd xs = [head ord | ord <- liste, length ord == 1]
  where liste = group (sort (words xs))


{-
  **C.4.** Programmer `vanligste :: String -> String` som gir ordet som
  forekommer flest ganger. Du kan anta at det bare finnes ett slikt ord.

  Tips: `maximum` på en liste av par sammenligner først den første
  komponenten. Hvilken rekkefølge bør paret da ha?

  ```haskell
  vanligste "ost brod ost melk ost brod"  = "ost"
  ```
-}

vanligste :: String -> String
vanligste xs = head ord
  where liste = group (sort (words xs))
        forekomster = map length liste
        list = zip forekomster liste
        (_, ord) = maximum list


{-
  ## D  Siffer, baser og feilmeldinger

  Teknikken fra `dec`: ett siffer om gangen med rekursjon, og guards der
  **feilsjekkene kommer først** og `otherwise` gjør den vanlige utregningen.
  Husk: base `b` har sifrene 0 til `b - 1`.
-}

{-
  **D.1.** Programmer `sifferSum :: String -> Int` som legger sammen alle
  sifrene i strengen. Inneholder strengen noe som ikke er et siffer, skal
  den gi `error`.

  ```haskell
  sifferSum "123"  = 6
  sifferSum "909"  = 18
  sifferSum ""     = 0
  sifferSum "1a"   = error
  ```
-}




{-
  **D.2.** Programmer `bin :: String -> Int` som regner om et binærtall
  (base 2) til et vanlig tall. Andre tegn enn `'0'` og `'1'` gir `error`.

  ```haskell
  bin "101"  = 5      -- 1·2² + 0·2¹ + 1
  bin "110"  = 6
  bin "0"    = 0
  bin "121"  = error
  ```
-}




{-
  **D.3.** Programmer `fraSiffer :: Int -> [Int] -> Int` som gjør det samme
  som `dec`, men får sifrene som tall og ikke som tegn. Nå skal du bruke
  `foldl` og ikke potenser.

  Tips: les sifrene fra venstre. For hvert nytt siffer gjelder at
  "tallet så langt" blir `gammelt * b + siffer`. Prøv det for hånd på
  `[1,2,3]` i base 10: 0 → 1 → 12 → 123.

  ```haskell
  fraSiffer 10 [1,2,3]  = 123
  fraSiffer 2  [1,1,0]  = 6
  fraSiffer 4  [3,0,1]  = 49
  ```
-}




{-
  **D.4.** Programmer `tilBase :: Int -> Int -> String`, den motsatte veien
  av `dec`. `tilBase b n` skriver tallet `n` i base `b`. Gi `error` hvis
  basen ikke er mellom 2 og 10, eller hvis `n` er negativ.

  Tips: `n `mod` b` er det siste sifferet, og `n `div` b` er resten av tallet.
  Når `n < b` er det bare ett siffer igjen.

  ```haskell
  tilBase 2  6    = "110"
  tilBase 4  49   = "301"
  tilBase 10 123  = "123"
  tilBase 3  0    = "0"
  tilBase 11 5    = error
  ```
-}




{-
  ## E  Lister i flere lag

  Teknikken fra `antOrd`: ett verktøy per lag, lest innenfra og ut. Lag en
  funksjon for ÉN del, bruk den på hver del med `map`, og samle opp ytterst.
  `concat` fjerner ett lag (og tomme lister forsvinner).

  E.1–E.7 bruker et "regneark": et ark er en liste av tabeller, en tabell er
  en liste av rader, og en rad er en liste av tall. E.8–E.10 bruker `Bok`
  fra kont 2021.
-}

type Rad    = [Int]
type Tabell = [Rad]
type Ark    = [Tabell]

type EtOrd = String
type Linje = [EtOrd]
type Side  = [Linje]
type Bok   = [Side]

-- Testdata som du kan bruke i GHCi:
ark1 :: Ark
ark1 = [ [[1,2],[3]], [], [[4,5,6],[]] ]   -- 4 rader, 6 tall, sum 21

ark2 :: Ark
ark2 = [ [[1]], [[2,3,4],[5,6]] ]          -- 3 rader, 6 tall, sum 21

bok1 :: Bok
bok1 = [ [["hei","du"],[]], [[]], [["ha","det"]] ]


{-
  **E.1.** Bruk kun `map`, `(.)`, `sum` og `length` til å definere på én
  linje `antRader :: Ark -> Int`, som gir antall rader i arket.

  ```haskell
  antRader ark1  = 4
  antRader ark2  = 3
  ```
-}

antRader :: Ark -> Int
antRader = sum . map length


{-
  **E.2.** Samme regler: `antTall :: Ark -> Int`, som gir antall tall i
  arket.

  ```haskell
  antTall ark1  = 6
  antTall ark2  = 6
  ```
-}

antTall :: Ark -> Int
antTall = sum . map (sum . map length)


{-
  **E.3.** Bruk kun `map`, `(.)` og `sum`: `totalSum :: Ark -> Int`, som
  legger sammen alle tallene i arket.

  ```haskell
  totalSum ark1  = 21
  ```
-}

totalSum :: Ark -> Int
totalSum = sum . map (sum . map sum)


{-
  **E.4.** Én linje med `map`, `(.)`, `maximum` og `length`:
  `lengsteRad :: Tabell -> Int`, som gir lengden av den lengste raden.

  ```haskell
  lengsteRad [[1,2],[3],[4,5,6]]  = 3
  ```
-}

lengsteRad :: Tabell -> Int
lengsteRad = maximum . map length 


{-
  **E.5.** `alleTall :: Ark -> [Int]` skal gi alle tallene i arket i én
  liste, i rekkefølge. Bruk `concat` og `(.)`.

  ```haskell
  alleTall ark1  = [1,2,3,4,5,6]
  ```
-}

alleTall :: Ark -> [Int]
alleTall = concat . concat


{-
  **E.6.** `sammeTall :: Ark -> Ark -> Bool` gir `True` hvis begge arkene
  har de samme tallene i samme rekkefølge, uansett hvordan de er fordelt på
  tabeller og rader.

  ```haskell
  sammeTall ark1 ark2               = True
  sammeTall ark1 [[[1,2,3,4,5,6]]]  = True
  sammeTall ark1 [[[6,5,4,3,2,1]]]  = False
  ```
-}

sammeTall :: Ark -> Ark -> Bool
sammeTall xs ys = alleTall xs == alleTall ys


{-
  **E.7.** `sammeInnhold :: Ark -> Ark -> Bool` er som `sammeTall`, men nå
  spiller heller ikke **rekkefølgen** noen rolle.

  ```haskell
  sammeInnhold [[[3,1,2]]] [[[1],[2,3]]]  = True
  sammeInnhold [[[1,1]]]   [[[1]]]        = False
  ```
-}

sammeInnhold :: Ark -> Ark -> Bool
sammeInnhold xs ys = x == y
  where x = (sort . alleTall) xs
        y = (sort . alleTall) ys


{-
  **E.8.** Én linje med `map`, `(.)`, `sum` og `length`:
  `ordPerSide :: Bok -> [Int]`, som gir antall ord på hver side.

  ```haskell
  ordPerSide bok1  = [2,0,2]
  ```
-}

ordPerSide :: Bok -> [Int]
ordPerSide = map (sum . map length)


{-
  **E.9.** `fjernTomme :: Bok -> Bok` fjerner alle tomme linjer, og deretter
  alle tomme sider. En side som bare hadde tomme linjer blir tom, og skal da
  også bort. Bruk `map`, `filter`, `(.)`, `not` og `null`.

  Tenk over rekkefølgen: hva må skje først?

  ```haskell
  fjernTomme bok1  = [[["hei","du"]],[["ha","det"]]]
  ```
-}

fjernTomme :: Bok -> Bok 
fjernTomme = filter (not . null) . map (filter (not . null))


{-
  **E.10.** `bokTilTekst :: Bok -> String` lager én lang tekst av alle ordene
  i boka, med ett mellomrom mellom hvert ord. (`unwords :: [String] -> String`
  finnes i Prelude.)

  ```haskell
  bokTilTekst bok1  = "hei du ha det"
  ```
-}



{-
  ## T  Binære trær

  Samme type som i Eksamen_var_01 del 3:

  ```haskell
  data Tre a = Tom | Node (Tre a) a (Tre a)
  ```

  Et tre er enten tomt, eller en node med venstre tre, en verdi og høyre tre.

  **Oppskriften for alle tre-funksjoner:**

  1. Én linje for `Tom` og én for `Node v x h` (av og til en egen linje for
     bladet `Node Tom x Tom`).
  2. Tom-linja: hva er svaret for et tomt tre? (0, 1, [], True/False, Tom, Nothing)
  3. Node-linja: stol på rekursjonen. Tenk at `f v` og `f h` allerede gir
     riktig svar. Hvordan setter du sammen svaret fra venstre, `x` og svaret
     fra høyre?

  Svaret er et tall    → `f v ... x ... f h` med `+`, `*`, ...
  Svaret er en Bool    → `&&` eller `||`
  Svaret er en liste   → `++`
  Svaret er et tre     → `Node (f v) ... (f h)`
  Søketre              → sammenlign med `x` og gå bare ÉN vei

  Treene under brukes i eksemplene:

  ```
  t1 (et søketre):            t2 (ikke et søketre):

          5                           7
        /   \                        / \
       3     8                     -2   0
      / \     \                        /
     1   4     9                      6
  ```
-}

data Tre a = Tom | Node (Tre a) a (Tre a) deriving (Eq, Show)

t1 :: Tre Int
t1 = Node (Node (Node Tom 1 Tom) 3 (Node Tom 4 Tom)) 5 (Node Tom 8 (Node Tom 9 Tom))

t2 :: Tre Int
t2 = Node (Node Tom (-2) Tom) 7 (Node (Node Tom 6 Tom) 0 Tom)


{-
  **T.1.** (På papir, ikke kode.)

  (a) Tegn treet:

  ```haskell
  Node (Node Tom 'a' (Node Tom 'b' Tom)) 'c' (Node Tom 'd' Tom)
  ```

  (b) Skriv Haskell-uttrykket for dette treet:

  ```
        10
       /  \
      20   30
          /
         40
  ```

  Sjekk (b) ved å skrive uttrykket i GHCi med `:t`. Det skal ha typen `Tre Integer`
  (eller `Tre a` med `Num a`).
-}




{-
  **T.2.** `produkt :: Tre Int -> Int` ganger sammen alle tallene i treet.
  Tenk over hva det tomme treet må gi for at gangingen skal bli riktig.

  ```haskell
  produkt t1   = 4320
  produkt Tom  = 1
  ```
-}




{-
  **T.3.** `antallStorre :: Int -> Tre Int -> Int` teller hvor mange tall i
  treet som er større enn `n`.

  ```haskell
  antallStorre 4 t1  = 3      -- 5, 8 og 9
  antallStorre 0 t2  = 2      -- 7 og 6
  ```
-}




{-
  **T.4.** `allePositive :: Tre Int -> Bool` sjekker at alle tallene i treet
  er større enn 0.

  ```haskell
  allePositive t1   = True
  allePositive t2   = False
  allePositive Tom  = True
  ```
-}




{-
  **T.5.** `pluss :: Int -> Tre Int -> Tre Int` legger `n` til hvert tall.
  Treet skal ha samme form som før.

  ```haskell
  pluss 10 t2  = Node (Node Tom 8 Tom) 17 (Node (Node Tom 16 Tom) 10 Tom)
  ```
-}




{-
  **T.6.** `mapT :: (a -> b) -> Tre a -> Tre b` bruker en funksjon på hvert
  element, som `map` på lister. Skriv den, og definer så `pluss'` med ett
  enkelt kall til `mapT`.

  ```haskell
  mapT even t2               = Node (Node Tom True Tom) False (Node (Node Tom True Tom) True Tom)
  pluss' 10 t2 == pluss 10 t2  = True
  ```
-}




{-
  **T.7.** `blader :: Tre a -> [a]` gir verdiene i alle bladene (noder uten
  barn), fra venstre mot høyre. Du trenger en egen linje for bladet.

  ```haskell
  blader t1  = [1,4,9]
  blader t2  = [-2,6]
  ```
-}




{-
  **T.8.** `nivaa :: Int -> Tre a -> [a]` gir alle verdiene som ligger på
  dybde `n`, fra venstre mot høyre. Roten ligger på dybde 0, barna på dybde 1,
  og så videre. (Tips: hva er dybde `n` i hele treet, sett fra et barn?)

  ```haskell
  nivaa 0 t1  = [5]
  nivaa 1 t1  = [3,8]
  nivaa 2 t1  = [1,4,9]
  nivaa 3 t1  = []
  nivaa 2 t2  = [6]
  ```
-}




{-
  **T.9.** Fra nå av er treet et *søketre*: for hver node `Node v x h` er alt
  i `v` mindre enn `x`, og alt i `h` er større enn `x`.

  `finnes :: Ord a => a -> Tre a -> Bool` sjekker om `y` finnes i et søketre.
  Den skal gå bare ÉN vei ned i treet: sammenlign `y` med `x` og velg side.

  ```haskell
  finnes 4 t1  = True       -- 5 → venstre → 3 → høyre → 4
  finnes 7 t1  = False      -- 5 → høyre → 8 → venstre → Tom
  finnes 9 t1  = True
  ```
-}




{-
  **T.10.** `stiTil :: Ord a => a -> Tre a -> Maybe [a]` gir stien fra roten
  ned til `y` i et søketre, eller `Nothing` hvis `y` ikke finnes.
  (Tips: kall `stiTil` på riktig side og bruk `case` på svaret. Hvis du får
  `Just` en sti nedenfra, hva må du legge foran den?)

  ```haskell
  stiTil 4 t1  = Just [5,3,4]
  stiTil 9 t1  = Just [5,8,9]
  stiTil 5 t1  = Just [5]
  stiTil 7 t1  = Nothing
  ```
-}

-- egen oppgave med Johannes

data BinTree a = Leaf a | Branch (BinTree a) a (BinTree a)
  deriving (Show)

tavle :: BinTree Int
tavle = Branch (Branch (Leaf 1) 3 (Leaf 4)) 5 (Leaf 7) 

treeSum :: BinTree Int -> Int
treeSum (Leaf x)         = x
treeSum (Branch t1 x t2) = x + y + z
  where y = treeSum t1
        z = treeSum t2

treeNodes :: BinTree Int -> Int
treeNodes (Leaf _) = 1 
treeNodes (Branch t1 _ t2) = y + z + 1 
  where y = treeNodes t1 
        z = treeNodes t2 

foldBinTree :: (a -> b) -> (b -> a -> b -> b) -> BinTree a -> b
foldBinTree l b (Leaf x)       = l x
foldBinTree l b (Branch v x h) = b (foldBinTree l b v) x (foldBinTree l b h) 

idBinTree = foldBinTree Leaf Branch

treeSumF :: BinTree Int -> Int
treeSumF = foldBinTree (id) (\x y z -> x + y + z)

treeCountF :: BinTree a -> Int
treeCountF = foldBinTree (const 1) (\x _ y -> x + y + 1)


data BPlusTree a = Blad a | Gren [BPlusTree a]

tavle2 = Gren [
  Blad 1
  , Blad 2
  , Gren [Blad 5]
  , Blad 8]

bpTreeSum :: BPlusTree Int -> Int
bpTreeSum (Blad a) = a
bpTreeSum (Gren xs) = sum $ map bpTreeSum xs
-- bpTreeSum (Gren xs) = (sum . map bpTreeSum) xs

bpTreeCount :: BPlusTree Int -> Int
bpTreeCount (Blad a) = 1
bpTreeCount (Gren xs) = 1 + sum x 
  where x = map bpTreeCount xs

foldBPTree :: (a -> b) -> ([b] -> b) -> BPlusTree a -> b
foldBPTree l b (Blad x) = l x
foldBPTree l b (Gren xs) = b $ map (foldBPTree l b) xs

idBpTree = foldBPTree Blad Gren

bpTreeSumF :: BPlusTree Int -> Int
bpTreeSumF xs = foldBPTree (id) (sum) xs

bpTreeCountF :: BPlusTree a -> Int
bpTreeCountF = foldBPTree (const 1) ((+1) . sum)
