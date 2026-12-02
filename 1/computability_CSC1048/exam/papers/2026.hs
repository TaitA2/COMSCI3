shortest :: Ord t => [[t]] -> [t]

shortest [[]] = []
shortest [a] = a
shortest (th:tt) | (length th) > (length tt) = shortest tt
                   | otherwise = shortest (th:(tail tt))


isPalindrome :: Eq t => [t] -> Bool

isPalindrome [] = True
isPalindrome [a] = True
isPalindrome (x: xs) = x == (last xs) && isPalindrome (init xs)
