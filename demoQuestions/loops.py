# 18
for i in range(1 , 100):
    print(i)


# 19
num=100
while(num>0):
    print(num)
    num=num-1


# 20
for i in range(1 , 50):
    if i%2==0 :
        print(i)


# 21
number=input("Enter number : ")
for i in range(1 , 10):
    print(i +" * "+ number +" = " + i*number)


# 22
num=input("Enter number : ")
for i in range(num):
    add=add+i

print(add)


# 23
for i in range(1 , 20):
    if i%3==0:
        continue
    elif i==15:
        break
    else:
        print(i)


# 24

emp=input("Enter Employee id : ").split()

l=list(map(int,emp))

empid=input("Enter empId : ")

for i in range(0,len(l),1):
    if i==empid:
        print("Employee Id : " + i)

# 25