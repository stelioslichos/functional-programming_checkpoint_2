-- s4 check whether a list contains an element

contains :: Eq a => a -> [a] -> Bool
contains _ [] = False
contains y (x:xs)
            | y == x = True
            | otherwise = contains y xs