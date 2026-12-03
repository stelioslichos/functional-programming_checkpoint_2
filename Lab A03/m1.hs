module Main where

-- m1 the collatz conjecture

collatz :: Integral a => a -> [a]
collatz 1 = [1]
collatz n
    | even n    = n : collatz (n `div` 2)
    | otherwise = n : collatz (3 * n + 1)

main :: IO ()
main = do
    print (collatz 6)