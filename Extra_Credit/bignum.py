# list of functions to implement algebraic operations on big integers

def head(L):
    return L[0]

def tail(L):
    return L[1:]

def empty(L):
    return (len(L) == 0)

# Time Complexity: O(n) [n = digits in larger operand]
def sum(a:list,b:list):
    sum = []
    carry = 0
    while not empty(a) or not empty(b):
        x = head(a) if not empty(a) else 0
        a = tail(a) if not empty(a) else []
        y = head(b) if not empty(b) else 0
        b = tail(b) if not empty(b) else []
        sum_temp = x + y + carry
        if sum_temp>=10:
            carry = sum_temp//10
            sum_temp = sum_temp%10
            sum = sum + [sum_temp]
        else:
            carry = 0
            sum = sum + [sum_temp]
    if carry != 0:
        sum = sum + [carry]
        
    return sum