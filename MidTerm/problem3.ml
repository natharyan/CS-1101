fun sort(L,comp) = 
let 
    fun insert(x,[]) = [x]
        | insert(x,y::ys) = 
        if (comp(x,y) == x<y) then x::y::ys
        else y::insert(x,ys);
    fun insort([]) = []
        | insort([x]) = [x]
        | insort(x::xs) = insert(x,insort(xs));
in
    insort(L);
end;