fun sum(a,b,f,succ) =
  if (a>b) then 0
  else f(a) + sum(succ(a),b,f,succ);

fun next(x) = x+1;

fun f(x) = x;

sum(1,10,f,next);

fun f(x) = x*x;
sum(1,10,f,next);

(*oper = operator = product or addition(keeping as operator to convert accumulator to different products or sums), iden = identity element for the operation we are using accumulator function acc for*)
fun acc(a,b,f,succ,oper,iden) =
  if (a>b) then iden
  else oper(f(a),acc(succ(a),b,f,succ,oper,iden));

fun f(x) = x;
(*op* means multiplication operator*)
fun fact(n) = acc(1,n,f,next,op*,1);
fact(6);

(*Oyler sum as Taylor series for pi/8*)
fun f(x) = 1.0/real(x*(x+2));
fun next(x) = x + 4;
fun pisum(n) = acc(1,n,f,next,op+,0.0)*8.0;
pisum(1000);
