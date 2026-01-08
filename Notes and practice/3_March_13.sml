fun sum(a,b,f,succ) =
  if (a>b) then 0
  else f(a) + sum(succ(a),b,f,succ);

fun next(x) = x+1;

fun f(x) = x;

sum(1,10,f,next);

fun f(x) = x*x;
sum(1,10,f,next);

(* oper = operator = product or addition(keeping as operator to convert accumulator to different products or sums), iden = identity element for the operation we are using accumulator function acc for *)
fun acc(a,b,f,succ,oper,iden) =
  if (a>b) then iden
  else oper(f(a),acc(succ(a),b,f,succ,oper,iden));

fun f(x) = x;
(* op* means multiplication operator *)
fun fact(n) = acc(1,n,f,next,op*,1);
fact(6);
fun sum_acc(a,b,succ) = acc(a,b,fn x=> x,succ,op+,0);

(* Oyler sum as Taylor series for pi/8 *)
fun f(x) = 1.0/real(x*(x+2));
fun next(x) = x + 4;
fun pisum(n) = acc(1,n,f,next,op+,0.0)*8.0;
pisum(1000);


(*Re-using functions*)
fun sum(a,b,f,succ) =
  if (a>b) then 0
  else f(a) + sum(succ(a),b,f,succ);

fun sum1ton(n) = sum(1,n,fn x => x, fn x => x+1);
fun sumofsquares(n) = sum(1,n, fn x => x*x, fn x => x+1);

(*Integral using accumulator function*)
(*Modifying accumulator function to remove integer type in function which is given by the comparison operator as cannot merge real and integer type*)
fun acc(a,b,f,succ,oper,iden,comp) =
  if comp(a,b) then iden
  else oper(f(a),acc(succ(a),b,f,succ,oper,iden,comp));

fun integrate(a,b,f,dx) = acc(a+dx/2.0,b,f,fn x => x+dx,op+,0.0,op>)*dx;
integrate(0.0,Math.pi/2.0,Math.sin,0.0001);
integrate(0.0,Math.pi,Math.sin,0.0001);

(*Outputing Functions [by default, if not given otherwise, the type is taken as int]*)
fn x => x*2;
it 5;
val double = (fn x => x*2);
double(7);
val mult = fn x => fn y=> x*y;  (*fn x => (fn y=> x*y);
##IMPORTANT: mult takes in a function f as input which returns a function which takes g as input which returns a function which takes x as input. 
Same as writing:  fun mult x y = x*y; -> if dont put bracket after fun then sml takes it as lambda function*)
(*mult 3 outputs a function fn: int -> int*)
mult 3;
mult 3 5;


(*Function Composition:*)
val compose = fn f => fn g => fn x => f(g(x));
(*Composing function n times*)
(*a'->a' function takes int as input which retrun a'->a' function as an output. (a'->a) -> (int -> (a'->a))*)

(*In the following function f is not defined yet(when calling it(22) x becomes 22. In the basis step 22 is returned by fn x => x, 
then  the composition is followed upwards as fn (22) => 22 + 1, and then fn (23) => 23 + 1, and so on... n times. 
Basically each outer f is taking the inner f as an input for its x*)
(* n defines the number of times to repeat the outer composition (fn x => x+1) after taking (fn x => x) as the initial input *)
fun repeat f n =
  (*for n=0 return the identity element*)
  if (n=0) then (fn x => x)  (*(fn x => x) returns the number given as input other than n*)
  else f o (repeat f (n-1));
repeat (fn x => x+1) 10;
it(22);

fun repeat (f,n) =
  (*for n=0 return the identity element*)
  if (n=0) then (fn x => x) 
  else f o (repeat(f,(n-1)));
repeat ((fn x => x+1),10);