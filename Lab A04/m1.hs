-- m1 reverse a list using fold

reverseList :: [a] -> [a]
reverseList = foldl (\acc x -> x : acc) []