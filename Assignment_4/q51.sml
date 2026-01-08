fun level(L) =
let
	fun append([],ls) = ls
	  | append(x::xs,ls) = x::append(xs,ls);
	fun main([]) = []
	  | main(x::xs) = append(x,main(xs));
in	
	main(L)
end;