fun fact(n) =
if n = 1 then 1
else n*fact(n-1);

fun fact2(1) = 1
    | fact2(n) = n*fact(n-1);

fun pop_head([]) = []
    | pop_head([x]) = []
    | pop_head(x::rest_list) = rest_list;

fun pop_tail([]) = []
    | pop_tail([x]) = []
    | pop_tail(x::rest) = x::pop_tail(rest);  (* assume that pop_tail(rest) using the induction hypothesis *)