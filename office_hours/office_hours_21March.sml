fun summiter(a,b,f,s) = if a>b then s else summiter(a+1,b,f,s + f(a));
val even = fn x => if x mod 2 = 0 then x else 0;
fun even2(x) = if x mod 2 = 0 then x else 0;
summiter(10,20,fn x => if x mod 2 = 0 then x else 0,0);