def score(arr, target):
    left=0
    right=len(arr)-1

    while(left<=right):
        sum=arr[left]+arr[right]
        if sum==target:
            return arr[left] , arr[right]
        elif sum > target :
            right -=1
        else:
            left +=1

    return -1

arr=[10,20,30,40,50,60,70,80,90]
target=120
res= score(arr,target)
print(res)
