-- s1 even squares

sumOfEvenSquares :: [Int] -> Int
sumOfEvenSquares ls = foldr (+) 0 (map (\x -> x * x) (filter even ls))