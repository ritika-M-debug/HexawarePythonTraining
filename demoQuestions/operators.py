# 6
num1=int(input("Enter a Number1 : "))
num2=int(input("Enter a Number2 : "))

print(num1+num2)
print(num1-num2)
print(num1*num2)
print(num1/num2)
print(num1%num2)


# 7
length=int(input("Enter length of rectangle : "))
width=int(input("Enter a Width of rectangle : "))

perimeter = 2*(length + width)
area=length*width

print(area , perimeter)


# 8
product=input("Enter product : ")
price=int(input("Enter price : "))
quantity=int(input("Enter number of quantity"))

print("Total bill : " + price * quantity)


# 9
str=input("Enter items : ").split()

list_str=list(str)

name=input("Enter a fruit : ")

if name in list_str :
    print(True)
else:
    print(False)


# 10
n1=int(input("Enter a Number1 : "))
n2=int(input("Enter a Number2 : "))

print("AND : " + n1&n2)
print("OR : " +n1|n2)
print("XOR : " +n1^n2)
print("Left Shift : " + n1<<n2)
print("Right Shift : " + n2>>n2)