-- s1 calculate the sum of squares of a list of numbers using recursive functions

-- basic recursion
-- sumOfSquares :: Num a => [a] -> a
-- sumOfSquares []     = 0
-- sumOfSquares (x:xs) = (x * x) + sumOfSquares xs

-- TCO
sumOfSquares :: Num a => [a] -> a
sumOfSquares ls = go 0 ls
    where
        go acc []     = acc
        go acc (x:xs) = go (acc + x * x) xs