-- s3 recursive reverse

myReverse :: [a] -> [a]
myReverse []     = []
myReverse (x:xs) = myReverse xs ++ [x]

-- TCO faster solution using : cons instead of ++ concat

-- myReverse :: [a] -> [a]
-- myReverse ls = go [] ls
--     where
--         go acc []     = acc
--         go acc (x:xs) = go (x:acc) xs