-- 1(c).
union :: Eq t => [t] -> [t] -> [t]

union a [] = a
union [] b = b
union a (b:bs) | elem b a = union a bs
               | otherwise = union (a ++ [b]) bs


difference :: Eq t => [t] -> [t] -> [t]

difference a [] = a
difference [] b = []
difference (a: as) b | elem a b = difference as b
                     | otherwise = (a:(difference as b))



-- 2(b)

data BinTree t = Empty | Root t (BinTree t) (BinTree t) deriving (Eq, Ord, Show)


-- 2(c)
addNode :: Ord t => t -> BinTree t -> BinTree t

addNode x Empty = Root x Empty Empty
addNode x (Root n l r) | x < n = Root n (addNode x l) r
                       | otherwise = Root n l (addNode x r)

makeTree :: Ord t => [t] -> BinTree t

makeTree [] = Empty
makeTree [x] = addNode x Empty
makeTree (x:xs) = addNode x (makeTree xs)

traverseTree :: Ord t => BinTree t -> [t]

traverseTree Empty = []
traverseTree (Root n Empty Empty) = [n]
traverseTree (Root n l r) = (traverseTree r) ++ [n] ++ (traverseTree l)


rmpSort :: Ord t => [t] -> [t]

rmpSort [] = []
rmpSort x = traverseTree (makeTree x)
