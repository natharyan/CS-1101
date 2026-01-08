(* Return columns in which queens in each row can be placed such that no queen attacks the other in one step *)

fun depthfirst found next x =
	let
			fun dfs [] = []
				| dfs (x::xs) =
					if found(x) then x::(dfs xs)
					else dfs(next(x) @ xs)
	in
			dfs [x]
	end;

fun map f [] = []
	| map f (x::xs) = f(x)::(map f xs);

fun filter pred [] = []
	| filter pred(x::xs) =
			if pred x then x::(filter pred xs)
			else (filter pred xs);
fun secr f y x = f(x,y);

(* n queens 
pos in {1,2,...,n} is column number of a queen 
soln = pos list = [q1,...,q2,q1] qj is pos of the queen in the jth row 
stack = soln list *)

fun isfull n soln = (length(soln) = n);

fun list(m,n) =
		if (m>n) then []
		else m::list(m+1,n)

fun member(newq,[]) = false
	| member(newq,x::xs) = (x=newq) orelse (member(newq,xs));

fun nodiag(newq,soln) =
	let
		fun iter(newq,[],i) = true
			| iter(newq,x::xs,i) =
					not(abs(x-newq) = i) andalso iter(newq,xs,i+1); 
	in
			iter(newq,soln,1)
	end;

fun safe soln newq =
		not(member(newq,soln)) andalso nodiag(newq,soln);

fun nextqueen n soln =
		map (secr op:: soln) (filter (safe soln) (list(1,n)));

fun queens n = depthfirst (isfull n) (nextqueen n) [];