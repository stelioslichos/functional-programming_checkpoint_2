-- s2 calculate a tribonacci sequence using recursive functions

-- TCO
trib :: Integer -> Integer
trib 0 = 0
trib 1 = 1
trib 2 = 1
trib n = goTrib n 0 1 1
    where
        goTrib 3 previous2 previous1 current = previous2 + previous1 + current
        goTrib n previous2 previous1 current =
            goTrib (n-1) previous1 current (previous2 + previous1 + current)

tribSeq :: Integer -> [Integer]
tribSeq n = go n 0 1 1 []
    where
        go i previous2 previous1 current acc
            | i <= 0    = reverse acc
            | otherwise = go (i - 1) previous1 current (previous2 + previous1 + current) (previous2 : acc)

-- non-TCO
-- trib' :: Integer -> Integer
-- trib' 0 = 0
-- trib' 1 = 1
-- trib' 2 = 1
-- trib' n = trib' (n-1) + trib' (n-2) + trib' (n-3)

-- tribSeq' :: Integer -> [Integer]
-- tribSeq' n = go 0
--     where
--         go i
--          | i >= n    = []
--          | otherwise = trib' i : go (i + 1)