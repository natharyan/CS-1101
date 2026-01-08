# sml: val twice => fn f => fn x => f (f x);
def twice(f):
    def inner(x):
        return f(f(x))
    return inner
addone = lambda x: x+1
square = lambda x: x*x

print(addone(5),square(5))

addtwo = twice(addone)
powerfour = twice(square)

print(addtwo(5), powerfour(5))