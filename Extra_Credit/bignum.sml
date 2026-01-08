exception emptylist;
fun empty([]) = true
       | empty(x::ls) = false;
fun attach(x,ls) = x::ls;
fun head([]) = raise emptylist
 | head(x::ls) = x;
fun tail([]) = raise emptylist
 | tail(x::ls) = ls;

(* Time Complexity: O(n) *)
fun add(a,b)=
let
  fun append([],l2) = l2
    | append(x::ls,l2) = x::append(ls,l2)
  (* chip(rev([0,0,0],[])) -> [0]
  chip(rev([0,0,1,0],[])) -> [0,0,1] *)
  fun chip([],l2) = l2
      | chip(x::xs,l2) =
        if not(x = 0) then chip(xs,x::l2)
        else if empty(l2) andalso (x = 0) andalso not(empty(xs)) then chip(xs,l2)
        else if not(empty(l2)) andalso (x = 0) then chip(xs,x::l2)
        else if empty(xs) andalso (x = 0) then chip(xs,x::l2)
        else chip(xs,x::l2)
  val a_chip = chip(a,[])
  val b_chip = chip(b,[])
  
  fun add_iter([],[],0,sum) = sum
    | add_iter([],[],carry,sum) = add_iter([],[],carry div 10, append(sum,[carry mod 10]))
    | add_iter([],y::ys,carry,sum) = add_iter([],ys,(y+carry) div 10, append(sum,[(y + carry) mod 10]))
    | add_iter(x::xs,[],carry,sum) = add_iter(xs,[],(x+carry) div 10,append(sum,[(x + carry) mod 10]))
    | add_iter(x::xs,y::ys,carry,sum) = add_iter(xs,ys,(x + y + carry) div 10, append(sum,[(x + y + carry) mod 10]))
in
  add_iter(a_chip,b_chip,0,[])
end;
fun sub(a,b) =
let
  fun append([],l2) = l2
    | append(x::ls,l2) = x::append(ls,l2)
  fun rev([]) = []
    | rev(x::xs) = append(rev(xs),[x])
  (* chip(rev([0,0,0],[])) -> [0]
  chip(rev([0,0,1,0],[])) -> [0,0,1] *)
  fun chip([],l2) = l2
      | chip(x::xs,l2) =
        if not(x = 0) then chip(xs,x::l2)
        else if empty(l2) andalso (x = 0) andalso not(empty(xs)) then chip(xs,l2)
        else if not(empty(l2)) andalso (x = 0) then chip(xs,x::l2)
        else if empty(xs) andalso (x = 0) then chip(xs,x::l2)
        else chip(xs,x::l2)
  
  fun subtract([],[],0,dif) = chip(rev(dif),[])
    | subtract(x::xs,[],borrow,dif) = subtract(xs,[],0,append(dif,[(x-borrow)]))
    | subtract(x::xs,y::ys,borrow,dif) = 
    if ((x-borrow)-y)<0 then subtract(xs,ys,1,append(dif,[10+(x-borrow)-y]))
    else subtract(xs,ys,0,append(dif,[(x-borrow)-y]))
in
  subtract(a,b,0,[])
end;
sub([1,1,2,3,4,0,0,0],[1,1,2,3,4,0,0]);

(* Time Complexity: O(n) *)
fun eq(a,b) =
let
  (*re-defining inbuilt length function*)
  fun length([],c) = c
    | length(x::xs,c) = length(xs,c+1)
  fun append([],l2) = l2
    | append(x::ls,l2) = x::append(ls,l2)
  fun rev([]) = []
    | rev(x::xs) = append(rev(xs),[x])
  (* chip(rev([0,0,0],[])) -> [0]
  chip(rev([0,0,1,0],[])) -> [0,0,1] *)
  fun chip([],l2) = l2
    | chip(x::xs,l2) =
      if not(x = 0) then chip(xs,x::l2)
      else if empty(l2) andalso (x = 0) andalso not(empty(xs)) then chip(xs,l2)
      else if not(empty(l2)) andalso (x = 0) then chip(xs,x::l2)
      else if empty(xs) andalso (x = 0) then chip(xs,x::l2)
      else chip(xs,x::l2)
  val b_chip = chip(rev(b),[])
  val a_chip = chip(rev(a),[])
  
  fun compare([],[]) = true
    | compare(x::xs,y::ys) = 
      if not (x = y) then false
      else compare(xs,ys)
in
  if not (length(a_chip,0) = length(b_chip,0)) then false
  else compare(a_chip,b_chip)
end;

(* Time Complexity: O(n) *)
fun leq(a,b) =
let
  fun append([],l2) = l2
    | append(x::ls,l2) = x::append(ls,l2)
  fun rev([]) = []
    | rev(x::xs) = append(rev(xs),[x])
  (* chip(rev([0,0,0],[])) -> [0]
  chip(rev([0,0,1,0],[])) -> [0,0,1] *)
  fun chip([],l2) = l2
    | chip(x::xs,l2) =
      if not(x = 0) then chip(xs,x::l2)
      else if empty(l2) andalso (x = 0) andalso not(empty(xs)) then chip(xs,l2)
      else if not(empty(l2)) andalso (x = 0) then chip(xs,x::l2)
      else if empty(xs) andalso (x = 0) then chip(xs,x::l2)
      else chip(xs,x::l2)
  fun length([],c) = c
    | length(x::xs,c) = length(xs,c+1)
  val b_chip = chip(rev(b),[])
  val a_chip = chip(rev(a),[])
  
  fun check([],[]) = true
    | check(x::xs,y::ys) =
      if x < y then true
      else if x > y then false
      else check(xs,ys)
in
  if length(b_chip,0)<length(a_chip,0) then false
  else if length(b_chip,0)>length(a_chip,0) then true
  else check(rev(a_chip),rev(b_chip))
end;

fun divide(a,b) =
let
  exception ZeroDivision
  fun main(a,b,quot) =
  if leq(sub(a,b),b) andalso not(eq(sub(a,b),b)) then add([1],quot)
  else if eq(sub(a,b),b) then add([2],quot)
  else main(sub(a,b),b,add([1],quot))
in
  if eq(b,[0]) then raise ZeroDivision
  else if leq(a,b) andalso not(eq(a,b)) then a
  else main(a,b,[])
end;
divide([2,1],[4]);
