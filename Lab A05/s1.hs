-- s1 item

data Item = Item 
    { name :: String
    , price :: Double
    , quantity :: Int
    } deriving (Show, Eq)

myItem :: Item
myItem = Item { name = "banana", price = 0.78, quantity = 100 }