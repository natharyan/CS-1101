(*1*)
val zero = fn f => fn x => x;
val succ = fn n => fn f => fn x => f ((n f) x);
(*Working of the functions:
In Church numerals, numerals are defined as the number of times the function f is applied t x
1) zero: in the definition zero, f is applied to x zero times, hence in Church numerals it represents the numeral zero.
2) succ: succ first applies the function f to x n times to create the n numeral and then applies f to x one more time to create the numeral n+1. *)

(*2*)
val one = fn f => fn x =>  f x;
val two = fn f => fn x => f (f x);

(*3*)
(* The evaluation is done from left to right, so writing m (f(n f x)) and (m f)((n f) x) is the same thing *)
val plus = fn m => fn n => fn f => fn x => (m f)((n f) x);

val two_add = two (fn x => x+1);