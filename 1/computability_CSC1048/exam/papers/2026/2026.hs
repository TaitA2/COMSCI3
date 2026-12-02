-- 1(b).
evalPoly :: Num t => [t] -> t -> t

evalPoly [] _ = 0
evalPoly (p:ps) x = let n = (length ps) in (p * (x ^ n)) + (evalPoly ps x)

-- 1(c). 
shortest :: Ord t => [[t]] -> [t]

shortest [[]] = []
shortest [a] = a
shortest ([]:_) = []
shortest (th:tt) | (length th) >= (length tt) = shortest tt
                 | otherwise = shortest (th:(tail tt))

-- 2(b).
countNeg :: Num t => Ord t => [t] -> t
countNeg [] = 0
countNeg (x:xs) | x < 0 = 1 + (countNeg xs)
                | otherwise = countNeg xs

countPos :: Num t => Ord t => [t] -> t
countPos [] = 0
countPos (x:xs) | x >= 0 = 1 + (countPos xs)
                | otherwise = countPos xs

sumPos :: Num t => Ord t => [t] -> t
sumPos [] = 0
sumPos (x:xs) | x >= 0 = x + (sumPos xs)
              | otherwise = sumPos xs

sumNeg :: Num t => Ord t => [t] -> t
sumNeg [] = 0
sumNeg (x:xs) | x < 0 = x + (sumNeg xs)
              | otherwise = sumNeg xs

averages :: Num t => Ord t => Fractional t => [t] -> t

averages x = ((sumPos x) / (countPos x)) + ((sumNeg x) / (countNeg x))


-- 2(c).
isPalindrome :: Eq t => [t] -> Bool

isPalindrome [] = True
isPalindrome [a] = True
isPalindrome (x: xs) = x == (last xs) && isPalindrome (init xs)
