def main(n,x):
    low = 0
    high = n
    # assert: n = original number of pages, x = required bookmark page
    def tunnel(high,low):
    # assert: n = number of pages
        x = (high-low)//5*2-1
        return x
    
    l = tunnel(high,low)
    while l>0 and l<=n:
        if l == x:
            print("Found the page")
            break
        elif l>x:
            high = l
            l = tunnel(high,low)
        else:
            low = l
            l = tunnel(high,low)