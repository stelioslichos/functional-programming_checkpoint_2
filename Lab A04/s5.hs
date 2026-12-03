-- s5 partially applied scaling

scaleAll :: [Double] -> [Double]
scaleAll = map (* 2.5)

scaleAllBy :: Double -> [Double] -> [Double]
scaleAllBy x = map (* x)