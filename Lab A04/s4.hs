-- s4 sum of evens

sumOfEvens :: [Int] -> Int
sumOfEvens = sum . filter even

sumOfEvenSquares :: [Int] -> Int
sumOfEvenSquares = sum . map (\x -> x * x) . filter even