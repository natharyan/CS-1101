fun apply(L,f) =
let
  fun main([], f,i) = []
    | main(x::xs,f,i) = f(x,i)::main(xs,f,i+1); 
in
  main(L,f,0)
end;