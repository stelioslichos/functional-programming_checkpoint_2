-- m2 tower of hanoi

hanoi :: Int -> Int -> Int -> [(Int, Int, Int)]
hanoi 1 from to = [(1, from, to)]
hanoi n from to = hanoi (n - 1) from aux ++ hanoi 1 from to ++ hanoi (n - 1) aux to
    where
        aux = 6 - from - to