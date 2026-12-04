-- 1(c).
isPalindrome :: Eq t => [t] -> Bool

isPalindrome [] = True
isPalindrome [x] = True
isPalindrome (x:xs) = (x == (last xs)) && (isPalindrome (init xs))


-- 2(b).
evalPoly :: Num t => t -> [t] -> t

evalPoly _ [] = 0
evalPoly x [a] = a
evalPoly x (p:ps) = (x * (p ^ (length ps))) + (evalPoly x ps)

-- 2(c).
shortest :: [[t]] -> [t]

shortest [] = []
shortest [x] = x
shortest (x:xs) | length x < length (head xs) = shortest (x:(tail xs))
                | otherwise = shortest xs
