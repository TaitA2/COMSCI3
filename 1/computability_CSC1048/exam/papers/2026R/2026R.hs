-- 1(b)
triangleType :: (Num t, Eq t) => (t, t, t) -> String

triangleType (a,b,c) | ((a*a) + (b*b) == (c*c)) = "Square"
                     | ((a == b) && (b == c)) = "Equilateral"
                     | (a == b || a == c || b == c) = "Isosceles"
                     | otherwise = "Scalene"

-- 1(c)
intersection :: Ord t => [t] -> [t] -> [t]

intersection a [] = []
intersection [] b = []
intersection (a:as) b | elem a b = (a:(intersection as b))
                      | otherwise = intersection as b

union :: Ord t => [t] -> [t] -> [t]

union a [] = a
union [] b = b
union a (b:bs) | elem b a = union a bs
               | otherwise = (union a bs) ++ [b]

-- 2(a)
data BinTree t = Empty | Root t (BinTree t) (BinTree t) deriving (Ord, Eq, Show)

-- 2(b)
addNode :: (Ord t, Eq t) => t -> BinTree t -> BinTree t

addNode a Empty = Root a Empty Empty
addNode a (Root n l r) | a < n = Root n (addNode a l) r
                       | otherwise = Root n l (addNode a r)

-- 2(c)
depth :: (Num t, Ord t, Eq t) => BinTree t -> t

depth Empty = 0
depth (Root n l r) = let ld = (1 + (depth l)) in let rd = (1 + (depth r)) in if ld < rd then ld else rd
