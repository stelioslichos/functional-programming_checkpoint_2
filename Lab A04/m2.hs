-- m2 analyse a list of numbers using map, filter, fold

sumOfPositiveSquares :: [Int] -> Int
sumOfPositiveSquares ls = foldl (+) 0 (map (\x -> x * x) (filter (>0) ls))

-- point free
-- sumOfPositiveSquares :: [Int] -> Int
-- sumOfPositiveSquares = foldl (+) 0 . map (\x -> x * x) . filter (>0)