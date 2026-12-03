module Main where
-- s4 shape

data Shape = Circle Double
           | Rectangle Double Double
        deriving (Show, Eq)

area :: Shape -> Double
area (Circle r)      = pi * r * r
area (Rectangle w h) = w * h

main :: IO()
main = do
    print $ area (Circle 2) -- 12.566370614359172
    print $ area (Rectangle 4 5) -- 20.0
    print $ area (Rectangle 3 3) -- 9.0