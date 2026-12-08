-- s5 merge sort

mergeSort :: [Int] -> [Int]
mergeSort []  = []
mergeSort [x] = [x]
mergeSort ls  = merge (mergeSort left) (mergeSort right)
    where
        (left, right) = splitAt (length ls `div` 2) ls -- tuple unpacking?

merge :: [Int] -> [Int] -> [Int]
merge [] ys = ys
merge xs [] = xs
merge (x:xs) (y:ys)
            | x <= y    = x : merge xs (y:ys)
            | otherwise = y : merge (x:xs) ys