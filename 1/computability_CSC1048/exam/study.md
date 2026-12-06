# Study Topics

# Section A: Haskell

## Haskell Questions

### Function Types in Haskell

- Function types determine what variables a function will take as arguments and return
  - `contains :: Eq t => [t] -> t -> Bool`
  - The implication is that each '->' denotes a smaller function, so the function takes `[t]` as input and returns a function with the type `t -> Bool`, which in turn takes `t` as input and returns `Bool`

### Class Constraints

- Class constraints determine what behaviours the variables will need to be capable of
  - `contains :: Eq t => [t] -> t -> Bool`
  - `Eq t` means the variables of type 't' must be capable of checking equivalence.

### Guards in Haskell

- Guards in Haskell operate by using boolean expressions to determine what code should execute.
  - `signOf x | x < 0 = "Negative"
      | x > 0 = "Positive"
      | otherwise = "Zero"`
  - The pipe '|' shows the start of the boolean condition which, if true, the equal '=' indicates what code to execute.
  - The conditions are checked in order and only the code of the first True condition is executed.
  - The 'otherwise' keyword acts as a base case when no boolean conditions are met.

### Lazy Evaluation in Haskell

- 2(a). Lazy evaluation in Haskell means only performing an evaluation step when necessary.
  - in the example: `if x == 0 then 1 else y*y`, the value of y will never be checked if x is 0

## Haskell Functions

### EvalPoly Function

- `evalPoly :: Num t => t -> [t] -> t
evalPoly _ [] = 0
evalPoly x [a] = a
evalPoly x (a:as) = x * (a ^ (length as)) + (evalPoly x as)`

### Shortest List

- `shortest :: [[t]] -> [t]
shortest [] = []
shortest [x] = x
shortest (x:xs) | (length x) < (length (head xs)) = shortest (x:(tail xs))
                | otherwise = shortest xs`

### Palindrome

- `isPalindrome :: (Eq t) => [t] -> Bool
isPalindrome [] = True
isPalindrome [x] = True
isPalindrome (x:xs) = (x == (last xs)) && isPalindrome (init xs)`

### Haskell Difference of Averages

- `countNeg :: (Num t, Ord t) => [t] -> t
countNeg [] = 0
countNeg (x:xs) | x < 0 = 1 + (countNeg xs)
                | otherwise = countNeg xs`

- `countPos :: (Num t, Ord t) => [t] -> t
countPos [] = 0
countPos (x:xs) | x >= 0 = 1 + (countPos xs)
                | otherwise = countPos xs`

- `sumPos :: (Num t, Ord t) => [t] -> t
sumPos [] = 0
sumPos (x:xs) | x >= 0 = x + (sumPos xs)
              | otherwise = sumPos xs`

- `sumNeg :: (Num t, Ord t) => [t] -> t
sumNeg [] = 0
sumNeg (x:xs) | x < 0 = x + (sumNeg xs)
              | otherwise = sumNeg xs`

- `averages :: (Fractional t, Ord t) => [t] -> t`
- `averages x = let pd = (countPos x) in let nd = (countNeg x) in if nd == 0 && pd == 0 then 0
                                                        else if nd == 0 then ((sumPos x) / pd)
                                                        else if pd == 0 then 0 - ((sumNeg x) / nd)
                                                        else ((sumPos x) / (countPos x)) - ((sumNeg x) / (countNeg x))`

## Haskell Sets

### Union

- `union :: Eq t => [t] -> [t] -> [t]
union a [] = a
union [] b = b
union a (b:bs) | elem b a = union a bs
               | otherwise = union (a ++ [b]) bs`

### Intersection

- `intersection :: Ord t => [t] -> [t] -> [t]
intersection a [] = []
intersection [] b = []
intersection (a:as) b | elem a b = (a:(intersection as b))
                      | otherwise = intersection as b`

### Difference

- `difference :: Eq t => [t] -> [t] -> [t]
difference a [] = a
difference [] b = []
difference (a: as) b | elem a b = difference as b
                     | otherwise = (a:(difference as b))`

## Haskell Binary Tree

### Data Type

- `data BinTree t = Empty | Root t (BinTree t) (BinTree t) deriving (Eq, Ord, Show)`

### Inserting a Node

- `addNode :: Ord t => t -> BinTree t -> BinTree t
addNode x Empty = Root x Empty Empty
addNode x (Root n l r) | x < n = Root n (addNode x l) r
                       | otherwise = Root n l (addNode x r)`

### Depth

- `depth :: (Num t, Ord t, Eq t) => BinTree t -> t
depth Empty = 0
depth (Root n l r) = let ld = (1 + (depth l)) in let rd = (1 + (depth r)) in if ld < rd then ld else rd`

### Make Tree

- `makeTree :: Ord t => [t] -> BinTree t
makeTree [] = Empty
makeTree [x] = addNode x Empty
makeTree (x:xs) = addNode x (makeTree xs)`

### Traverse Tree

- `traverseTree :: Ord t => BinTree t -> [t]
traverseTree Empty = []
traverseTree (Root n Empty Empty) = [n]
traverseTree (Root n l r) = (traverseTree r) ++ [n] ++ (traverseTree l)`

### Reverse Monkey Puzzle Sort (RMP)

- `rmpSort :: Ord t => [t] -> [t]
rmpSort [] = []
rmpSort x = traverseTree (makeTree x)`

# Section B

## Regular Expressions
### Definition
* Regular expressions are blueprints for detecting patterns and describe a language. A regular expression contains special characters which describe the pattern in a general way.
  * For example, they can be used to select phone numbers as 9 consecutive numbers with the pattern `\d{9}` where \d means any digit and {9} means there are exactly nine consecutive.
### The Machine That Recognises Regular Expressions
* The machine that recognises regular languages is a deterministic finite automaton, formally a 5-tuple
  * M=(Q,Σ,δ,q0,​F)
    * Q is a finite set of states;
    * Σ is the input alphabet;
    * δ:Q×Σ→Q is the transition function;
    * q0∈Q is the start state;
    * F⊆Q is the set of accepting states.
### The Pumping Lemma
* If the language L is regular, then there exists an integer p ≥ 1 such that every string w \in L with |w| ≥ p can be written as w = xyz, satisfying:
  * |y| ≥ 1
  * |xy| ≤ p
  * xyⁱz \in L for all i ≥ 0
* Significance: The Pumping Lemma is used to prove that a language is not regular by assuming it is, applying the pumping lemma, and show it fails.

## Languages
* Languages are used to formalise the concept of a "problem"

## Grammar
* A grammar (GFG) is a tuple G = (V, T, P, S) where
  * V = the finite set of variables (representing languages)
  * T = the finite set of terminals (symbols that form strings in the language)
  * P = a set of production rules, representing the recursive definition of the language
  * S = the start symbol, representing the language being defined
* A context-free grammar is when every production of the grammar is in the form of:
  * G -> (V \cup T)*, where G \in V

### Computability Vs Complexity
* Computability: whether or not a problem can be solved by a computer.
* Complexity: The polynomial time a solution to a problem would take to be computed.
### Universal Turing Machine UTM
* A universal Turing machine is a theoretical machine that can simulate the behaviour of other machines.
  * It is used as a framework for investigating the limits of computation.

## Turing Machine Definition
* A Turing machine is a 7-tuple in the form:
  * TM = (Q, Σ, Γ, δ, q₀, B, F)
    * Q = finite set of states
    * Σ = input alphabet, without the blank symbol
    * Γ = the tape alphabet, where Σ ⊆ Γ and B ∈ Γ.
    * δ = the transition function
    * q₀ = the initial state
    * B = the blank symbol
    * F = the set of accepting states

## Big-O Notation

- Big-O Notation is a method of describing the asymptotic upper bound of a program's running time.
  1. O(1) - constant time, always the same time to complete
  2. O(log n) - logarithmic time
  3. O(n) - time is determined by the length of input
  4. O(n log n) - logarithmic time for each element of input
  5. O(n^2) - time is O(n) for every input, the square of the length of the input

## NP-Completeness
### Definition
* A problem L is NP-complete if L is in NP and every  problem in NP can be reduced to L in polynomial time. Every NP problem can be solved in polynomial time if any NP-complete problem can.
### Cook-Levin Theorem
* SAT is in NP: Given a boolean formula, determine if there is an assignment of truth values that makes the entire formula true.
  * SAT is in NP because a proposed satisfying assignment can be checked in polynomial time
  * The time complexity is determined by the length of the formula, so it is linear and in NP.
* Every NP problem reduces to SAT:
  * For any NP problem L and input x:
  * Simulate a nondeterministic Turing machine M that decides L
  * Convert M's computation on x into a Boolean formula phi
  * Phi is satisfiable <=> M accepts x
* SAT is in NP and every problem in NP reduces to SAT, so SAT is NP-complete.

## An Undecidable Problem

- An undecidable problem is a decision problem for which it is proven to be impossible to construct an algorithm which always leads to a correct yes-or-no answer.

## The Halting Problem

- Proof by Contradiction:
  - Assume a program H(P, x) which always correctly determines if a program P will halt when given an input x.
  - Now assume another program D which takes a program P as input where:
    - D(P) = if H(P, P) halts, D loops forever.
    - D(P) = if H(P, P) does not halt, D halts.
  - Give D as input to itself, D(D)
    - D(D) = if H(D, D) halts, D loops forever.
    - D(D) = if H(D, D) does not halt, D halts.
  - Since both of these outcomes contradict the correctness of H, the halting problem is undecidable.

## Reducability for Undecidability

- If a problem P can be reduced to another problem Q, and P is proven to be undecidable, then Q is also undecidable.

## Q Is Countable

- Arrange pairs of positive integers (m, n) in a grid and enumerate the pairs diagonally
  - (1,1), (1,2), (2,1), (1,3), (2,2), (3,1)
  - This gives an enumeration of all pairs of positive integers.
  - Mapping each pair to the rational number m/n covers every positive rational.
  - Every positive rational has at least one such representation
  - So this enumeration lists every element of Q+, possible with repetitions.
  - Removing repetitions gives an enumeration of Q+
  - Hence, Q+ is countable

## Example Undecidable Problems

1. Post correspondence Problem

- Given a finite set of pairs of strings, determine whether some nonempty sequence of pairs gives the same concatenated string on both sides.

2. TM equivalence

- Given two Turing machines, determine whether they accept exactly the same language.

3. Hilbert's Tenth Problem

- Given a polynomial with integer coefficients, determine whether it has an integer solution.
