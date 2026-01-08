fun closest3(A,L) =
let 
    val first_min = 1000000
    val second_min = 1000000
    val third_min = 1000000
    val first_elem = []
    val second_elem = []
    val third_elem = []

    fun sqrt(n) =
        if n = 0 then 0
        else
            let 
                val m = n div 4
                val i  = sqrt(m);
            in
                if (2*i+1)*(2*i+1) <= n then 2*i+1
                else 2*i
            end;
    fun dist(P,A) =
        let
            val (x,y) = P
            val (c,d) = A
        in
            sqrt((c-x)*(c-x)+(d-y)*(d-y))
        end;
    fun alter(x,ys) = 
        if dist(x,A) < first_min then 
            third_min = second_min
            second_min = first_min
            first_min = dist(x,A)
            third_elem = second_elem 
            second_elem = first_elem
            first_elem = x
        else if dist(x,A) < second_min then
            third_min = second_min
            second_min = dist(x,A)
            third_elem = second_elem
            second_elem = x
        else dist(x,A) < third_min then 
            third_min = dist(x,A)
            third_elem = x
        ys = [first_elem,second_elem,third_elem]
        (* returning altered ys *)
        ys;
    fun makelist(A,[],ys) = ys
        | makelist(A,x::xs,ys) = makelist(A,xs,alter(x,ys))
in
    makelist(A,L,[first_elem,second_elem,third_elem])
end;