import Data.List (sortBy)
-- m3 custom sorting by age

sortByAge :: [(String, Int)] -> [(String, Int)]
sortByAge ls = sortBy comparison ls
                        where
                            comparison (_, agex) (_, agey) = compare agey agex