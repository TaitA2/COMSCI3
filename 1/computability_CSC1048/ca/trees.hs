-- Assignment: 2-3-4 Trees in Haskell
-- Module: CSC1048 Computability and Complexity
-- Student Name: Adam Tait
-- Student Number: 20303733



-- Explanation

-- 2-3-4 trees = self balancing trees
-- 3 types of nodes:
  -- 2 node: 1 data item and 2 subtrees
    -- left subtree is entirely less than or equal to data
    -- right subtree is entirely greater than the data
  -- 3 node: 2 data item and 3 subtrees
    -- left subtree is entirely leq to first data
    -- middle subtree is gt first data and leq second data
    -- right subtree is entirely gt second data
  -- 4 node: 3 data item and 4 subtrees
    -- first (left) subtree is entirely leq to first data
    -- second subtree is gt first data and leq second data
    -- third subtree is gt second data and leq third data
    -- right subtree is entirely gt third data



-- Instruction

-- functions to implement
  -- insertion
  -- search
  -- display
    -- marks for presentation




-- Rules for insertion

-- find lowest node it can be added to
-- this will modify the found node
  -- 2-node becomes 3-node
  -- 3-node becomes 4-node
  -- 4-node is different:
    -- take the middle data item and give it to the node's parent
    -- rules repeat as above

-- Type declaration for the two-three-four tree
data Tree t = Empty |
              Two t (Tree t) (Tree t) |
              Three t t (Tree t) (Tree t) (Tree t) |
              Four t t t (Tree t) (Tree t) (Tree t) (Tree t) deriving (Eq, Ord, Show) 


-- Insertion function
-- Definition
treeInsert :: Ord t => t -> Tree t -> Tree t

-- Empty
treeInsert t Empty = (Two t Empty Empty)

-- Two node
-- base case with no subtrees
treeInsert t (Two a Empty Empty) = if t > a
                                    then (Three a t Empty Empty Empty)
                                  else (Three t a Empty Empty Empty)

treeInsert t (Two a l r)
-- t should be inserted to right subtree
 -- right subtree is a 4-node
  | t > a = case r of (Four ra rb rc r1 r2 r3 r4)
                        -- r is split into two 2-nodes
                        -- t is inserted into right 2-node
                        | t > rb -> (Three a rb l (Two ra r1 r2) (treeInsert t (Two rc r3 r4)))
                        -- t is inserted into left 2-node
                        | otherwise -> (Three a rb l (treeInsert t (Two ra r1 r2)) (Two rc r3 r4))
                      -- right subtree is not a 4-node
                      _ -> (Two a l (treeInsert t r))
-- t should be inserted to left subtree
 -- left subtree is a 4-node
  | otherwise = case l of (Four la lb lc l1 l2 l3 l4)
                        -- l is split into two 2-nodes
                        -- t is inserted into right 2-node
                            | t > lb -> (Three lb a (Two la l1 l2) (treeInsert t (Two lc l3 l4)) r)
                        -- t is inserted into left 2-node
                            | otherwise -> (Three lb a (treeInsert t (Two la l1 l2)) (Two lc l3 l4) r)
                      -- left subtree is not a 4-node
                          _ -> (Two a (treeInsert t l) r)


-- Three node
treeInsert t (Three a b Empty Empty Empty) = if t > b
                                              then (Four a b t Empty Empty Empty Empty)
                                            else if t > a
                                              then (Four a t b Empty Empty Empty Empty)
                                            else (Four t a b Empty Empty Empty Empty )

treeInsert t (Three a b l m r) 
-- t should be inserted to right subtree
 -- right subtree is a 4-node
  | t > b = case r of (Four ra rb rc r1 r2 r3 r4)
                        -- r is split into two 2-nodes
                        -- t is inserted into right 2-node
                        | t > rb -> (Four a b rb l m (Two ra r1 r2) (treeInsert t (Two rc r3 r4)))
                        -- t is inserted into left 2-node
                        | otherwise -> (Four a b rb l m (treeInsert t (Two ra r1 r2)) (Two rc r3 r4))
                      -- right subtree is not a 4-node
                      _ -> (Three a b l m (treeInsert t r))
-- t should be inserted to middle subtree
 -- middle subtree is a 4-node
  | t > a = case m of (Four ma mb mc m1 m2 m3 m4)
                        -- m is split into two 2-nodes
                        -- t is inserted into right 2-node
                        | t > mb -> (Four a mb b l (Two ma m1 m2) (treeInsert t (Two mc m3 m4)) r)
                        -- t is inserted into left 2-node
                        | otherwise -> (Four a mb b l (treeInsert t (Two ma m1 m2)) (Two mc m3 m4) r)
                      -- middle subtree is not a 4-node
                      _ -> (Three a b l (treeInsert t m) r)
-- t should be inserted to left subtree
 -- left subtree is a 4-node
  | otherwise = case l of (Four la lb lc l1 l2 l3 l4)
                        -- l is split into two 2-nodes
                        -- t is inserted into right 2-node
                            | t > lb -> (Four lb a b (Two la l1 l2) (treeInsert t (Two lc l3 l4)) m r)
                        -- t is inserted into left 2-node
                            | otherwise -> (Four lb a b (treeInsert t (Two la l1 l2)) (Two lc l3 l4) m r)
                      -- left subtree is not a 4-node
                          _ -> (Three a b (treeInsert t l) m r)

-- four node
-- middle data item becomes new 2-node
-- the four subtrees become grouped into two 2-nodes
treeInsert t (Four a b c l m n r) = if t > b
                                    -- t is inserted into new right 2-node
                                    then (Two b (Two a l m) (treeInsert t (Two c n r)))
                                    -- t is inserted into new left 2-node
                                    else (Two b (treeInsert t (Two a l m)) (Two c n r))
                                    
-- convert a list into a 2-3-4 tree
makeTree :: Ord t => [t] -> Tree t

makeTree [t] = (Two t Empty Empty)
makeTree (th:tt) = (treeInsert th (makeTree tt))


-- search function
-- returns true if given element is found as a data item in any node of the 2-3-4 tree
searchTree :: Ord t => t -> Tree t -> Bool

-- basecase: empty tree is always false
searchTree _ Empty = False

-- searching a 2-node 
searchTree t (Two a l r)
  | t == a = True -- t is the data item
  | t > a = searchTree t r -- search right tree since t is greater than the data item
  | otherwise = searchTree t l -- search left tree since t is less than the data item

-- searching a 3-node 
searchTree t (Three a b l m r)
  | t == a = True -- t is the first data item
  | t == b = True -- t is the second data item
  | t > b = searchTree t r -- search right tree since t is greater than the second data item
  | t > a = searchTree t m -- search middle tree since t is greater than the first data item
  | otherwise = searchTree t l -- search left tree since t is less than the data item

-- searching a 4-node 
searchTree t (Four a b c l m n r)
  | t == a = True -- t is the first data item
  | t == b = True -- t is the second data item
  | t == c = True -- t is the third data item
  | t > c = searchTree t r -- search fourth (right) tree since t is greater than the third data item
  | t > b = searchTree t n -- search third tree since t is greater than the second data item
  | t > a = searchTree t m -- search second tree since t is greater than the first data item
  | otherwise = searchTree t l -- search left tree since t is less than the data item


-- helper function to combine the lists of data items
combineLists :: Ord t => [[[t]]] -> [[[t]]] -> [[[t]]]

combineLists [a] [b] = [a ++ b]
combineLists [a] [] = [a]
combineLists [] [b] = [b]
combineLists (ah:at) (bh:bt) = ((ah ++ bh): (combineLists at bt))



-- display function
-- use level order traversal to make a list of lists of nodes in order of their depth
levelTree :: Ord t => Tree t -> [[[t]]]

levelTree Empty = []
levelTree (Two a Empty Empty) = [[[a]]]
levelTree (Three a b Empty Empty Empty) = [[[a, b]]]
levelTree (Four a b c Empty Empty Empty Empty) = [[[a, b, c]]]

levelTree (Two a l r) = ([[a]]: (combineLists (levelTree l) (levelTree r)))
levelTree (Three a b l m r) = ([[a, b]]: (combineLists (levelTree l) (combineLists (levelTree m) (levelTree r))))
levelTree (Four a b c l m n r) = ([[a, b, c]]: (combineLists (levelTree l) (combineLists (levelTree m) (combineLists (levelTree n) (levelTree r)))))


-- print each level of the tree with decreasing amount of indentation
showLines :: Show t => [[[t]]] -> IO()
showLines [[[]]] = return ()
showLines [[t]] = putStrLn (show t)

showLines (th:tt) = do putStrLn ((replicate ((length tt) * 3) ' ') ++ (show th)); showLines tt
showLines _ = return ()

-- combine above helper functions to display the tree 
display :: Show t => Ord t => Tree t -> IO()
display t = showLines (levelTree t)
