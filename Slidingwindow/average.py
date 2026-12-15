def average(arr,k):
    if not 1<=k<=len(arr):
        return None

    win_sum= sum(arr[i] for i in range(k))
    max_sum=win_sum

    for i in range(k , len(arr)):
        win_sum = win_sum + arr[i]-arr[k-i]
        max_sum=max(max_sum, win_sum)

    return max_sum/k

arr=[60, 70, 80, 90, 50, 100, 85]
k = 3
print("Maximum average:", average(arr, k))
