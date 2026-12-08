-- l1 red-black trees

data Colour = Red
            | Black
    deriving(Show, Eq)

data RBTree a = Empty
              | Node Colour (RBTree a) a (RBTree a)
    deriving (Show, Eq)

balance :: Ord a => RBTree a -> RBTree a
balance (Node Black                          -- Left-Left
            (Node Red x@(Node Red _ _ _) pValue pRight)
            gValue
            (Node Red uLeft uValue uRight)) =
        Node Red                                           -- Re-colour
            (Node Black x pValue pRight)
            gValue
            (Node Black uLeft uValue uRight) -- Left-Left
balance (Node Black                          -- Left-Right
            (Node Red pLeft pValue x@(Node Red _ _ _))
            gValue
            (Node Red uLeft uValue uRight)) =
        Node Red                                           -- Re-colour
            (Node Black pLeft pValue x)
            gValue
            (Node Black uLeft uValue uRight) -- Left-Right
balance (Node Black                          -- Right-Left
            (Node Red uLeft uValue uRight)
            gValue
            (Node Red x@(Node Red _ _ _) pValue pRight)) =
        Node Red                                           -- Re-colour
            (Node Black uLeft uValue uRight)
            gValue
            (Node Black x pValue pRight)     -- Right-Left
balance (Node Black                          -- Right-Right
            (Node Red uLeft uValue uRight)                
            gValue                                        
            (Node Red pLeft pValue x@(Node Red _ _ _))) = 
        Node Red                                           -- Re-colour     
            (Node Black uLeft uValue uRight)              
            gValue                                        
            (Node Black pLeft pValue x)      -- Right-Right
------------------------------------------------------------------------------------------------
balance (Node Black                          -- Right-Right
            gLeft
            gValue
            (Node Red pLeft pValue x@(Node Red _ _ _))) =
        Node Black                                         -- Rotation
            (Node Red gLeft gValue pLeft)
            pValue
            x                                -- Right-Right
balance (Node Black                          -- Left-Left
            (Node Red x@(Node Red _ _ _) pValue pRight)
            gValue
            gRight) =
        Node Black                                         -- Rotation
            x
            pValue
            (Node Red pRight gValue gRight) -- Left-Left
balance (Node Black                         -- Left-Right
            (Node Red pLeft pValue (Node Red xLeft xValue xRight))
            gValue
            gRight) =
        Node Black                                         -- Rotation
            (Node Red pLeft pValue xLeft)
            xValue
            (Node Red xRight gValue gRight) -- Left-Right
balance (Node Black                         -- Right-Left
            gLeft
            gValue
            (Node Red (Node Red xLeft xValue xRight) pValue pRight)) =
        Node Black                                         -- Rotation
            (Node Red gLeft gValue xLeft)
            xValue
            (Node Red xRight pValue pRight) -- Right-Left
balance tree = tree

makeRootBlack :: Ord a => RBTree a -> RBTree a
makeRootBlack Empty = Empty
makeRootBlack (Node _ left value right) = Node Black left value right

insert :: Ord a => a -> RBTree a -> RBTree a
insert x Empty = Node Red Empty x Empty
insert x (Node colour left value right)
                                | x < value = balance (Node colour (insert x left) value right)
                                | x > value = balance (Node colour left value (insert x right))
                                | otherwise = Node colour left value right

insertIntoTree :: Ord a => a -> RBTree a -> RBTree a
insertIntoTree x tree = makeRootBlack(insert x tree)

createRBTreeFromList :: Ord a => [a] -> RBTree a
createRBTreeFromList = foldr insertIntoTree Empty

preOrder :: RBTree a -> [a]
preOrder Empty = []
preOrder (Node _ left value right) = value : preOrder left ++ preOrder right

