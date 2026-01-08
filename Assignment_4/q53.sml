fun applyr(L,f) =
let
  fun reverse(ls) =
    let
      fun iter([],revlist) = revlist
        | iter(x::xs,revlist) = iter(xs,x::revlist);
    in
      iter(ls,[])
    end;
  fun main([], f,i) = []
    | main(x::xs,f,i) = f(x,i)::main(xs,f,i+1);
in
  reverse(main(reverse(L),f,0))
end;