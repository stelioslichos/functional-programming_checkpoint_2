-- m4 factorial using non-tail and tail recursions

-- task 1 non-tail recursion
factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

-- task 2 direct tail recursion
factorialTail :: Integer -> Integer -> Integer
factorialTail 0 acc = acc
factorialTail n acc = factorialTail (n - 1) (n * acc)

-- task 3 tail recursion with a helper loop function
factorialTailWithHelper :: Integer -> Integer
factorialTailWithHelper n = go n 1
                        where
                            go 0 acc = acc
                            go n acc = go (n - 1) (n * acc)

-- task 4 compare the implementations

-- -- Which implementation is tail-recursive?
-- both 2 and 3 because the recursive call is the very last thing executed.

-- What information must be retained while the non-tail-recursive version waits for its recursive call to return?
-- each call must keep its current value of n, the pending multiplication and the return address on the call stack
-- until the inner call returns a value to multiply.

-- How does the accumulator change the computation?
-- instead of postponing every multiplication until the base case is reached and working back up the stack,
-- the accumulator carries the running product forward into each recursive call. By the time n hits 0, the
-- entire product is already built inside acc and can be returned immediately

-- Can tail call optimisation reduce the stack usage of the tail-recursive version? Does writing a tail-recursive function guarantee that the compiler will optimise it?
-- yes, when tail-call optimisation applies, the runtime reuses the same stack frame instead of allocating a new one for
-- each recursive call, reducing stack usage from growing linearly with n to constant space O(1) 
-- no, optimisation depends on the compiler and its settings. In Haskell specifically, lazy evaluation adds another catch:
-- (n*acc) is not automatically computed before the next call, so it can build up a chain of unevaluated expressions in memory
-- unless strictness is enforced or the compiler's strictness analyser optimises it away

-- Why should the input be restricted to non-negative integers?
-- mathematically: factorial is only defined for non-negative integers
-- programmatically: because base case is 0 and each step subtracts 1, passing negative numbers moves
-- away from 0 causing infinite recursion