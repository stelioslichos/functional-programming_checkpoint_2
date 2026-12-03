-- m2 user database management

data User = User
    { uId :: Integer
    , name :: String
    } deriving (Show, Eq)

lookupUser :: Int -> [User] -> Maybe String
lookupUser _ [] = Nothing
lookupUser userId (User uid uname : xs)
                | uid == fromIntegral userId = Just uname
                | otherwise = lookupUser userId xs

users :: [User]
users =
    [ User 101 "Alice"
    , User 102 "Bob"
    , User 103 "Charlie"
    ]

main :: IO()
main = do
    print $ lookupUser 101 users
    print $ lookupUser 102 users
    print $ lookupUser 103 users
    print $ lookupUser 104 users
    print $ lookupUser 101 []