-- s3 traffic light state machine

data TrafficLight = Red
                  | Yellow
                  | Green
            deriving (Show, Eq)

nextLight :: TrafficLight -> TrafficLight
nextLight tL
           | tL == Red   = Green
           | tL == Green = Yellow
           | otherwise   = Red

shouldStop :: TrafficLight -> Bool
shouldStop tL
            | tL == Red = True
            | otherwise = False