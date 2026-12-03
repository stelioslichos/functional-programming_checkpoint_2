-- l1 calculate weighted scores with zipWith

weightedScoresLambda :: [Double] -> [Double] -> [Double]
weightedScoresLambda = zipWith (\x y -> 0.4 * x + 0.6 * y)

weightedScoresMap :: [Double] -> [Double] -> [Double]
weightedScoresMap coursework examination = zipWith (+) (map (* 0.4) coursework) (map (* 0.6) examination)

scaleByFactor :: Double -> [Double] -> [Double]
scaleByFactor factor = zipWith (*) (repeat factor)

weightedScoresRepeat :: [Double] -> [Double] -> [Double]
weightedScoresRepeat coursework examination = zipWith (+) (scaleByFactor 0.4 coursework) (scaleByFactor 0.6 examination)