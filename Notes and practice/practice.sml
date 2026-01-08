fun max(x,y) =
    if x>y then x
    else y;
fun max_three(x,y,z) =
    if x>y andalso x>z then x
    else if y>x andalso y>z then y
    else z;
fun fact(n) = 
    if n = 0 then 1
    else n*fact(n-1);
fun sum_fun(a,b,f) =
    if a>b then 0
    else f(a) + sum_fun(a+1,b,f);
fun acc(a,b,f,succ,oper,iden) =
    if a>b then iden
    else oper(f(a),acc(succ(a),b,f,succ,oper,iden));
fun sum_fun_acc(a,b,f) = acc(a,b,f,fn x => x+1,op+,0);
fun fact_acc(n) = acc(1,n,fn x=> x,fn x=> x+1,op*,1);
fun pisum(n) = acc(1,n,fn x => 1.0/real(x*(x+2)),fn x => x+4,op+,0.0)*8.0;
fun acc(a,b,f,succ,oper,iden,comp) =
  if comp(a,b) then iden
  else oper(f(a),acc(succ(a),b,f,succ,oper,iden,comp));
fun integrate(a,b,f,dx) = acc(a+dx/2.0,b,f,fn x => x+dx,op+,0.0,op>)*dx;

val mult = fn x => fn y => x*y;
fun also_mult x y = x*y;
val compose = fn f => fn g => fn x => f(g(x));
val cubeofsquare = compose (fn x=> x*x*x) (fn x => x*x);
fun repeat f n =
    if (n = 0) then (fn x => x)
    else f o (repeat f (n-1));
val square = repeat (fn x => x*x) 1;

fun empty([]) = true
  | empty(ls) = false;

fun append([],ys) = ys
  | append(x::xs,ys) = x::append(xs,ys);

fun reverse([]) = []
  | reverse(x::xs) = append(reverse(xs),[x]);

fun singleton([]) = false
  | singleton([x]) = true
  | singleton(x::xs) = false;

val compose = fn f => fn g => fn x => f(g(x));
val square = fn f => fn x:real => op*(f(x),f(x)):real;
val square_sin = square Math.sin;
val square_cos = square Math.cos;
val square_sin_cos = compose square_sin square_cos Math.pi;

val sum_square = fn f => fn g => fn x:real => (f(x)*f(x)) + (g(x)*g(x)):real;
val sin_cos_square_sum = sum_square Math.sin Math.cos (Math.pi/2.0);

fun merge([],rs) = rs
  | merge(ls,[]) = ls
  | merge(x::xs,y::ys) = if x<=y then x::merge(xs,y::ys) else y::merge(x::xs,ys);