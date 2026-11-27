module Ovelse_01 where
import Data.Char

{-
  # Øvingssett 1: listefunksjoner, halerekursjon, enkel fold og enkel IO

  Skrevet i stilen til del 1 og 2 i eksamenssettene. Dette er ikke en ekte
  eksamen. Samme regler som på eksamen:

  - Programmer og angi typen til alle hjelpefunksjoner som du selv innfører.
  - Løsninger av delproblemer som du ikke har besvart kan antas gitt dersom de
    trenges i andre delproblemer.
-}

{-
  ## A  Programmer følgende funksjoner

  (A.1–A.3 bygger på hverandre, slik som i 2024konte del 1.)
-}

{-
  **A.1.** `fjernLike :: Eq a => a -> [a] -> [a]` fjerner alle forekomster av
  et gitt element fra en liste, f.eks.:

  ```haskell
  fjernLike 'a' "banana"   = "bnn"
  fjernLike 3 [3,1,3,2]    = [1,2]
  ```
-}

fjernLike :: Eq a => a -> [a] -> [a]
fjernLike _ [] = []
fjernLike n (x:xs)
  | x == n = fjernLike n xs
  | otherwise = x : fjernLike n xs


{-
  **A.2.** `unike :: Eq a => [a] -> [a]` beholder bare den første forekomsten
  av hvert element, f.eks.:

  ```haskell
  unike "banana"       = "ban"
  unike [3,1,3,2,1]    = [3,1,2]
  ```
-}

unike :: Eq a => [a] -> [a]
unike [] = []
unike (x:xs) = x : unike (fjernLike x xs)


{-
  **A.3.** `forekomster :: Eq a => [a] -> [(a,Int)]` teller hvor mange ganger
  hvert element forekommer i hele listen (ikke bare sammenhengende, slik som
  `lkode`). Elementene kommer i rekkefølgen de først dukker opp, f.eks.:

  ```haskell
  forekomster "banana"       = [('b',1),('a',3),('n',2)]
  forekomster [3,1,3,2,1]    = [(3,2),(1,2),(2,1)]
  ```
-}

forekomster :: Eq a => [a] -> [(a, Int)]
forekomster [] = []
forekomster xs = [(x, length (filter (== x) xs)) | x <- unike xs]

antallStore :: String -> Int
antallStore xs = length (filter isUpper xs)

{-
  **A.4.** `splittPaa :: Eq a => a -> [a] -> [[a]]` deler en liste opp i
  biter ved hver forekomst av et skilletegn. Skilletegnet selv blir borte, og
  to skilletegn etter hverandre gir en tom bit, f.eks.:

  ```haskell
  splittPaa ',' "ab,c,,d"      = ["ab","c","","d"]
  splittPaa ' ' "hei på deg"   = ["hei","på","deg"]
  splittPaa ',' ""             = [""]
  ```
-}

splittPaa :: Eq a => a -> [a] -> [[a]]
splittPaa _ [] = [[]]
splittPaa s (x:xs)
  | x == s = [] : (first : rest)
  | otherwise = (x : first) : rest
  where (first:rest) = splittPaa s xs


{-
  ## B  Halerekursjon

  For hver funksjon: er definisjonen halerekursiv? Begrunn svaret. Hvis den
  ikke er det, gi en halerekursiv definisjon.
-}

{-
  **B.1.**

  ```haskell
  lengde []     = 0
  lengde (_:xs) = 1 + lengde xs
  ```
-}

-- Den er ikke halerekursiv, fordi 1 + settes i kø mens det venter på rekursjonen til å bli fullført

lengde :: [a] -> Int
lengde [] = 0
lengde (_:xs) = lengde' 1 xs

lengde' :: Int -> [a] -> Int
lengde' acc [] = acc
lengde' acc (_:xs) = lengde' (acc + 1) xs


{-
  **B.2.** For heltall `b` og ikke-negativ `n`:

  ```haskell
  potens b 0 = 1
  potens b n = b * potens b (n-1)
  ```
-}

-- Den er ikke halerekursiv, fordi det ytterste uttrykket b * venter på resultatet til potens kallet

potens :: Int -> Int -> Int
potens b n = potens' b n 1

potens' :: Int -> Int -> Int -> Int
potens' _ 0 acc = acc
potens' b n acc = potens' b (n - 1) (acc * b) 


{-
  **B.3.** For en ikke-tom liste:

  ```haskell
  siste [x]    = x
  siste (_:xs) = siste xs
  ```
-}

-- Ja denne er halerekursiv, siden det eneste og siste kallet er rekursjonen


{-
  ## C  Enkel fold

  Bruk `foldr` eller `foldl` som angitt. Ingen eksplisitt rekursjon.
-}

{-
  **C.1.** Definer `produkt :: [Int] -> Int` med `foldr`, f.eks.:

  ```haskell
  produkt [2,3,4]   = 24
  produkt []        = 1
  ```
-}

produkt :: [Int] -> Int
produkt = foldr (*) 1


{-
  **C.2.** Definer `antall :: (a -> Bool) -> [a] -> Int` med `foldr`. Den
  teller hvor mange elementer som oppfyller predikatet, f.eks.:

  ```haskell
  antall even [1,2,3,4,6]      = 3
  antall (== 'a') "banana"     = 3
  ```
-}

antall :: (a -> Bool) -> [a] -> Int
antall p xs = foldr (\x acc -> if p x then acc + 1 else acc) 0 xs


{-
  **C.3.** Definer `snu :: [a] -> [a]` med `foldl`, f.eks.:

  ```haskell
  snu [1,2,3]   = [3,2,1]
  snu "hei"     = "ieh"
  ```
-}

snu :: [a] -> [a] 
snu xs = foldl (\acc x -> x : acc) [] xs


{-
  **C.4.** Definer `alle :: (a -> Bool) -> [a] -> Bool` med `foldr`. Den gir
  `True` hvis alle elementene oppfyller predikatet, f.eks.:

  ```haskell
  alle even [2,4,6]   = True
  alle even [2,3,6]   = False
  alle even []        = True
  ```
-}

alle :: (a -> Bool) -> [a] -> Bool
alle f xs = foldr (\x acc -> if f x then acc else False) True xs


{-
  **C.5.** Velg riktige svar (uten GHCi først):

  `foldr (\x acc -> x - acc) 0 [1,2,3]` gir:
  (a) `-6`   (b) `0`   (c) `2`   (d) `6`

  `foldl (-) 0 [1,2,3]` gir:
  (a) `-6`   (b) `0`   (c) `2`   (d) `6`

  Skriv utregningen med parenteser for begge.
-}

-- 1. 3 - 0 = 3, 2 - 3 = -1, 1 -(-1) = 2 -> Svar = 2 (c)
-- 2. 0 - 1 = -1, -1 - 2 = -3, -3 - 3 = -6 -> Svar = -6 (a)

{-
  ## D  Enkel IO

  Oppgavene starter veldig enkelt og blir litt vanskeligere for hver.
  D.9 og D.10 er trening til 2024konte 5.2.

  Slik tester du en aksjon: `:l Ovelse_01.hs` i GHCi, og så skriver du bare
  navnet, f.eks. `hei`. Når en aksjon venter på input, skriver du i GHCi og
  trykker Enter.
-}

{-
  **D.1.** `hei :: IO ()` skriver ut én linje:

  ```
  ghci> hei
  Hei, verden!
  ```
-}

hei :: IO()
hei = 
  putStrLn "Hei, verden!"


{-
  **D.2.** `toLinjer :: IO ()` skriver ut to linjer, i denne rekkefølgen
  (bruk `do`):

  ```
  ghci> toLinjer
  God morgen
  God natt
  ```
-}

toLinjer :: IO()
toLinjer = do
  putStrLn "God morgen"
  putStrLn "God natt"


{-
  **D.3.** `skrivTall :: Int -> IO ()` skriver ut tallet i en setning:

  ```
  ghci> skrivTall 5
  Tallet er 5
  ghci> skrivTall 42
  Tallet er 42
  ```
-}

skrivTall :: Int -> IO()
skrivTall x = 
  putStrLn streng
  where streng = "Tallet er " ++ show x


{-
  **D.4.** Først en *vanlig* funksjon, uten IO:
  `stjerner :: Int -> String` gir n stjerner med mellomrom mellom, f.eks.:

  ```haskell
  stjerner 3 = "* * *"
  stjerner 1 = "*"
  stjerner 0 = ""
  ```

  Så aksjonen `visStjerner :: Int -> IO ()` som skriver resultatet ut:

  ```
  ghci> visStjerner 4
  * * * *
  ```
-}

stjerner :: Int -> String
stjerner n = unwords (replicate n "*")

visStjerner :: Int -> IO()
visStjerner n = 
  putStrLn (stjerner n)

{-
  **D.5.** `skrivAlle :: [String] -> IO ()` skriver hver streng på sin egen
  linje:

  ```
  ghci> skrivAlle ["eple", "pære", "banan"]
  eple
  pære
  banan
  ```
-}

skrivAlle :: [String] -> IO()
skrivAlle xs = 
  mapM_ putStrLn xs

  -- eller:
  -- putStr (unlines xs)


{-
  **D.6.** `nummerert :: [String] -> IO ()` skriver hver streng med et
  nummer foran:

  ```
  ghci> nummerert ["eple", "pære", "banan"]
  1. eple
  2. pære
  3. banan
  ```
-}

nummerert :: [String] -> IO()
nummerert xs = 
  mapM_ putStrLn [settSammen (show x) y | (x, y) <- list]
  where list = zip [1..] xs
        settSammen x y = x ++ ". " ++ y


{-
  **D.7.** `trekant :: Int -> IO ()` skriver en trekant med n rader. Rad r
  har r stjerner (du kan bruke `stjerner` fra D.4):

  ```
  ghci> trekant 3
  *
  * *
  * * *
  ```
-}

trekant :: Int -> IO()
trekant n = 
  mapM_ putStrLn [stjerner r | r <- [1..n]]


{-
  **D.8.** Nå leser vi fra brukeren. `ekko :: IO ()` leser én linje og
  skriver den ut igjen:

  ```
  ghci> ekko
  hallo          <- brukeren skriver dette og trykker Enter
  Du skrev: hallo
  ```
-}

ekko :: IO()
ekko = do
  linje <- getLine
  putStrLn ("Du skrev: " ++ linje)


{-
  **D.9.** `ekkoLokke :: IO ()` gjør det samme som `ekko`, men om og om
  igjen, helt til brukeren skriver `q`. Da avslutter den uten å skrive noe:

  ```
  ghci> ekkoLokke
  hei
  Du skrev: hei
  test
  Du skrev: test
  q
  ghci>
  ```

  (Hint: en løkke i IO er en aksjon som kaller seg selv. `return ()` er
  aksjonen som ikke gjør noe.)
-}

ekkoLokke :: IO()
ekkoLokke = do
  linje <- getLine
  if linje == "q" 
    then return ()
    else do 
      putStrLn ("Du skrev: " ++ linje) 
      ekkoLokke


{-
  **D.10.** `teller :: Int -> IO ()` skriver ut et tall og venter på
  brukeren:

  - tom linje (bare Enter): vis neste tall
  - `q`: avslutt

  ```
  ghci> teller 1
  1
                 <- brukeren trykker bare Enter
  2
                 <- Enter
  3
  q
  ghci>
  ```

  (Tenk på hva som skal skje med tallet når aksjonen kaller seg selv.)
-}

teller :: Int -> IO()
teller n = do
  putStrLn (show n)
  linje <- getLine
  if linje == ""
    then teller (n + 1)
    else if linje == "q"
      then return()
    else
      teller (read linje)


{-
  ## E  Komposisjon: `$` og `(.)`

  Hver funksjon under er skrevet med vanlige parenteser. Skriv den om to
  ganger, slik at den gjør nøyaktig det samme:

  - `navn'`  med `$`
  - `navn''` med `(.)`

  Eksempel:

  ```haskell
  sumOfLengths   xs = sum (map length xs)        -- original
  sumOfLengths'  xs = sum $ map length xs        -- med $
  sumOfLengths'' xs = (sum . map length) xs      -- med (.)
  ```

  Huskeregler:

  - `f $ g x`   =  `f (g x)`   ($ = "regn ut alt til høyre først")
  - `(f . g) x` =  `f (g x)`   (. limer funksjoner; argumentet står utenfor)

  Sjekk i GHCi at originalen og dine to versjoner gir samme svar.

  **Bonus:** når `(.)`-versjonen har argumentet helt sist på begge sider av
  `=`, kan du stryke det: `antallOrd = length . words`.
-}

{-
  **E.1.** Antall positive tall.

  ```haskell
  antallPositive [3,-1,0,5]  = 2
  ```
-}

antallPositive :: [Int] -> Int
antallPositive xs = length (filter (>0) xs)

antallPositive' :: [Int] -> Int
antallPositive' xs = length $ filter (>0) xs

antallPositive'' :: [Int] -> Int
antallPositive'' xs = (length . (filter (>0))) xs


{-
  **E.2.** Antall ord i en tekst.

  ```haskell
  antallOrd "en to tre"  = 3
  ```
-}

antallOrd :: String -> Int
antallOrd s = length (words s)

antallOrd' :: String -> Int
antallOrd' s = length $ words s

antallOrd'' :: String -> Int
antallOrd'' s = (length . words) s

{-
  **E.3.** Største tall etter at alle er doblet.

  ```haskell
  storsteDobbel [3,7,2]  = 14
  ```
-}

storsteDobbel :: [Int] -> Int
storsteDobbel xs = maximum (map (*2) xs)

storsteDobbel' :: [Int] -> Int
storsteDobbel' xs = maximum $ map (*2) xs

storsteDobbel'' :: [Int] -> Int
storsteDobbel'' xs = (maximum . (map (*2))) xs

{-
  **E.4.** Første ord i en tekst.

  ```haskell
  forsteOrd "hei på deg"  = "hei"
  ```
-}

forsteOrd :: String -> String
forsteOrd s = head (words s)

forsteOrd' :: String -> String
forsteOrd' s = head $ words s

forsteOrd'' :: String -> String
forsteOrd'' s = (head . words) s

{-
  **E.5.** Snu rekkefølgen på ordene. (Tre funksjoner!)

  ```haskell
  baklengsOrd "en to tre"  = "tre to en"
  ```
-}

baklengsOrd :: String -> String
baklengsOrd s = unwords (reverse (words s))

baklengsOrd' :: String -> String
baklengsOrd' s = unwords $ reverse (words s)

baklengsOrd'' :: String -> String
baklengsOrd'' s = (unwords . reverse) (words s)

{-
  **E.6.** Summen av kvadratene av partallene. (Tre funksjoner!)

  ```haskell
  sumKvadrater [1,2,3,4]  = 20      -- 2^2 + 4^2 = 4 + 16
  ```
-}

sumKvadrater :: [Int] -> Int
sumKvadrater xs = sum (map (^2) (filter even xs))

sumKvadrater' :: [Int] -> Int
sumKvadrater' xs = sum $ map (^2) (filter even xs)

sumKvadrater'' :: [Int] -> Int
sumKvadrater'' xs = (sum . (map (^2))) (filter even xs)