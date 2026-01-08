(* LIST FUNCTIONS *)
(* 1. MAP Function: *)
fun map f [] = []
  | map f (x::xs) = f(x)::(map f xs);
map (fn n => n+1) [1,2,3,4,5];

(* 2. Filter Function: *)
fun filter pred [] = []
  | filter pred (x::xs) =
  if pred(x) then x::(filter pred xs)
  else (filter pred xs);


(* SECR Function (used commonly but not inbuilt)*)
fun secr f x y = f(y,x);

(* QUICK SORT *)
(*  !! for quick sort pure randomness is ordering is the best case. 
    !! if there is some ordering of elements or some elements are likely to occuur more than others then Quick Sort will be less efficient 
    !! the Time Complexity of Quick Sort is also O(nlogn) (same as that of Merge Sort) but on average it requires lesser computations than Merge Sort *)


fun secr f x y = f(y,x);

fun qsort([]) = []
  | qsort([x]) = [x]
  | qsort(x::xs) = 
  qsort(filter (secr op<= x) xs)@x::qsort(filter (secr op> x) xs)  (* @ is an inbuilt functions that appends two lists *)


(* HOMEWORK:
1) Addition
2) Prove multiplication of (m digits) x (n digits) 
Multiplication: 123 x 12 = 246 + 1230  --> Time Complexity = O(n^2) [multiplication of n digits separately with n other digits] 
3) Division: O(n^2) *)
