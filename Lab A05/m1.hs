-- m1 book

data Book = Book
    { title :: String
    , author :: String
    , pages :: Int
    } deriving (Show, Eq)

getTitle :: Book -> String
getTitle (Book t _ _) = t

isLongBook :: Book -> Bool
isLongBook (Book _ _ p) = p > 300

countLongBooks :: [Book] -> Int
countLongBooks = length . filter isLongBook

main :: IO ()
main = do
    let book1 = Book "Haskell Basics" "Alice" 250
    let book2 = Book "Functional Programming" "Bob" 400
    let book3 = Book "Programming Concepts" "Charlie" 350

    print $ getTitle book1

    print $ isLongBook book1

    print $ isLongBook book2

    print $ countLongBooks [book1, book2, book3]