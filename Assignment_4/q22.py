"""
List: [Name, points, win_count]
"""
def main(L):
    def bubbleSort(L):
        i = 0
        # Time complexity of len(L) is O(1)
        n = len(L)
        while i<n:
            j = 0
            while j<n-i-1:
                if L[j][1] < L[j + 1][1]:
                    L[j], L[j+1] = L[j+1], L[j]
                elif L[j][1] == L[j + 1][1]:
                    if L[j][2] < L[j + 1][2]:
                        L[j], L[j+1] = L[j+1], L[j]
                j = j+1
            i = i+1
        return L
    array = bubbleSort(L)
    def destroy(L):
        i = 0
        # Time complexity of len(L) is O(1)
        n = len(L)
        key = None
        while i<n:
            if L[i][0] == "VER" or L[i][0] == "VERSTAPPEN":
                if i == n-1:
                    return key
                else:
                    key = i+1
                    return L[key][0]
            i = i+1
    return destroy(array)

#assign drivers variable for input
drivers = [["VER",199,4],["LEC",198,3],["HAM",417,12],["BOT",300,4],["VET",198,1],["ALB",108,0],["HUL",199,0],["PER",199,1]]
name = main(drivers)
print(name)