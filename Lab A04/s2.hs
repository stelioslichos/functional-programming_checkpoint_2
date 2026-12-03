-- s2 product of a list

productList :: [Int] -> Int
productList ls = foldl (*) 1 ls