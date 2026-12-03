-- s3 count positive numbers

countPositive :: [Int] -> Int
countPositive = foldl (\acc x -> if x > 0 then acc + 1 else acc) 0