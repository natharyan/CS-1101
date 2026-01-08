(*---March 15---*)
(*LISTS:*)
(* IT IS ONLY POSSIBLE TO ACCESS THE FRONT ELEMENT OF THE LIST, NOT THE MIDDLE OR THE LAST *)
(*List in a arbitrary sequence of a basic data type*)
(*Formal definition(recursive definition): 
1. the empty list [] is a alpha list
2. (alpha x alpha list) is a alpha list

It has functions defined on it:
1. empty: alpha list -> boolean (tells whether list is empty)
2. attach: alpha x alpha list -> alpha list (takes element and a list and attaches element to the front of the list)
3. head: alpha list+ -> alpha (alpha list+ means there should be atleast one element in the list)
4. tail: alpha list -> alpha list (returns list without the first element. Here it works on empty list also, empty list returns empty list, singleton list returns empty list)*)
(*Implicit way of using attach:*)
(*returns *)
val a = [];
fn n => n::a;
it(5);
3::a;
2::it;

(*PATTERN MATCHING*)
val (x::xs) = it; (*it = [2,3] at this instance*)
val (x::xs) = [5,6,7,8,9];

(*Test whether list is empty:
Note: Do pattern matching using |,
Note: if input is [] return true else return false*)
fun empty([]) = true
  | empty(x::xs) = false;
empty([]);

fun singleton([]) = false
  | singleton([x]) = true
  | singleton(x::xs) = false;

(*Function to return length of given list*)
(*Using Recursion:*)
fun length([]) = 0
  | length(x::xs) = length(xs) + 1;
(*Using iteration:*)
(*INVARIANT: Work done + work remaining counter: i + length of attached list = lenght of given list*)
fun len(ls) =
let
  fun iter([],i) = i
    | iter(x::xs,i) = iter(xs,i+1)
in
  iter(ls,0)
end;
xs;
len(xs);

fun append([],ys) = ys
  | append(x::xs,ys) = x::append(xs,ys);  (*Time Complexity = O(len(xs)) = O(n)*)
append([1,2,3],[4,5,6]);

fun reverse([]) = []
  | reverse(x::xs) = append(reverse(xs),[x]);  (*Time complexity = O(n^2)*)

fun rev(ls) =
let
  fun iter([],revlist) = revlist
    | iter(x::xs,revlist) = iter(xs,x::revlist)
in
  iter(ls,[])
end;

(*SORTING LIST:*)
(* INSERTION SORT *)
(*inserting x into required position for the list to be sorted*)
fun insert(x,[]) = [x]
  | insert(x,y::ys) = 
    if (x<=y) then x::y::ys
    else y::insert(x,ys);  (*can insert x into ys correctly using the induction hypothesis*)
fun insort([]) = []
  | insort([x]) = [x]
  | insort(x::xs) = insert(x,insort(xs));  (* insort(xs) is induction hypothesis, insert(x,insort(xs)) is induction step*)
(* insert x in insort(xs) takes c.n steps *)
(* Time Complexity: T(n) = T(n-1) + c.n = T(n-2) + c(n+(n-1)) = ... = T(0) + c(n+(n-1)+(n-2)+...+2+1) = 0 + c.n(n+1)/2 = O(n^2) *)

(* More efficient Sorting Algorithm *)
(* MERGE SORT *)
fun msort([]) = []
    | msort(x::[]) = x::[]
    | msort(ls) =
    let
        fun split(ls) =
        let
            fun splititer([],i,l1,l2) = (l1,l2)
              | splititer(x::ls,i,l1,l2) =
                  if (i mod 2 = 0) then
                        splititer(ls,i+1,x::l1,l2)
                  else
                        splititer(ls,i+1,l1,x::l2)
        in
          splititer(ls,1,[],[])
        end;
      fun merge([],l2) = l2
      | merge(l1,[]) = l1
      | merge(x::l1,y::l2) =
            if x <= y then x::merge(l1,y::l2) else y::merge(x::l1,l2);  (* if first list size is n and second list size is m then we are inducting on n+m *)
      val (l1,l2) = split(ls)
    in
      merge(msort(l1),msort(l2))
    end;
(* Time Complexity: T(n) = 2T(n/2) + O(n) = O(nlogn) *)