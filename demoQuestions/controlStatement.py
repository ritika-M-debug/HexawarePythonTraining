# 11
num=input("Enter number : ")

if num>0:
    print("Positive")
elif num==0:
    print("Zero")
else :
    print("Negative")

# 12
n=input("Enter number : ")

if n%2==0:
    print("Even")
else :
    print("Odd")


# 13
a=input("Enter number : ")
b=input("Enter number : ")
c=input("Enter number : ")

if a>b and a>c:
    print("a is largest")
elif b>a and b>c:
    print("b is largest")
else :
    print("c is largest")


# 14

age=input("Enter your Age : ")

if age >= 18:
    print("eligible to vote")
else:
    print("Not eligible to vote")


# 15
mark=input("Enter mark : ")

if mark<=100 and mark>=90 :
    print("Grade A")
elif mark<=89 and mark>=75 :
    print("Grade B")
elif mark<=74 and mark>=60 :
    print("Grade C")
elif mark<=59 and mark>=40 :
    print("Grade D")
else :
    print("Fail")


# 16

user=input("Enter usernmae : ")
password=input("Enter password : ")

if len(user)<8:
    print("UserName is invalid")
elif len(password) < 8:
    print("Password is invalid")
else:
    print("Username and Password are valid")