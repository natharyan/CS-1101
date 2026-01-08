def gcd(a,b):
    if(a == 0):
      return b
    elif(b == 0):
      return a
    while (a != b):
        if (a > b):
            a = a - b
        else:
            b = b - a
    return a
        
def tripleGcd(a,b,c):
    return gcd(gcd(a,b),c)
    
def checkDiagInt(x,y):
    def intSqrt(x):
        if x == 0:
            return 0
        else:
            i = intSqrt(x // 4)
            k = 2*i + 1
            if k*k <=x:
                return k
            else:
                return k-1
    #check if square of integeral square root is equal to the sum of squares.
    SumofSquares = x*x + y*y
    intsqrt = intSqrt(SumofSquares)
    if intsqrt*intsqrt == SumofSquares:
        return True
    else:
        return False
x = 700
i = 1
while i<x:
    j = 1
    print(i)
    while j<x:
        if gcd(i,j) == 1: #check if relatively prime
            k = 1
            while k<x:
                if tripleGcd(i,j,k) == 1 and checkDiagInt(i,j) and checkDiagInt(j,k) and checkDiagInt(i,k):
                        print((i,j,k))
                k = k + 1
        j = j + 1
    i = i + 1


#assert: l contains the list of all good boids