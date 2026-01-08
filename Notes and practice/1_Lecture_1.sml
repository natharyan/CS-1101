5;
3.438;
"hello";
true;
~2;
val x = 5;
x;
val z = "a string";
z;
8+5;
val y = 8+5;
5.0/6.0;
5.0+5.0;
fun square(x) = x*x;
square(5);
fun sum_square(x,y) = square(x) + square(y);
sum_square(293,375);

fun f(x,y) =
let 
  val a = (1+x*y);
  val b = (1-y);
in
  x*square(a) + y*b + a*b
end;

square;
f;

fun max(x,y) =
if x>y then x
else y;
max(5,6);

fun max_three(x,y,z) = 
if x>y andalso x>z then x
else if y>x andalso y>z then y
else z;

fun fact(n) = if n=0 then 1
else n*fact(n-1);

fun gcd(a,b) = if a=b then a
else if a>b then gcd(a-b,b)
else gcd(a,b-a);
gcd(6,216);

(*HIGHER ORDER FUNCTION: a function that can take a function as input and can return a function as output*)
fun sum_fun(f,a,b) = if a>b then 0
else f(a) + sum_fun(f,a+1,b);
fun f(n) = n;
sum_fun(fn x => x*x, 5, 10);