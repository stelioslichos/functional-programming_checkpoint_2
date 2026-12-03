module Main where

import Data.Char (isDigit)
-- m3 summing numbers from user input

isDigits :: String -> Bool
isDigits "" = False
isDigits ls = all isDigit ls

readAndProcess :: Int -> IO Int
readAndProcess n = do
                    putStr "Enter a number: "
                    userInput <- getLine
                    if isDigits userInput
                        then readAndProcess (n + read userInput)
                        else return n

main :: IO ()
main = do
    total <- readAndProcess 0
    putStrLn ("Sum: " ++ show total)