module Main where
-- s2 safe head

safeHead :: [a] -> Maybe a
safeHead []    = Nothing
safeHead (x:_) = Just x

isHeadValid :: Maybe a -> Bool
isHeadValid Nothing  = False
isHeadValid (Just _) = True

main :: IO ()
main = do
    print $ safeHead ([] :: [Int])
    print $ safeHead [1, 2, 3]
    print $ isHeadValid (safeHead ([] :: [Int]))
    print $ isHeadValid (safeHead [1,2,3])