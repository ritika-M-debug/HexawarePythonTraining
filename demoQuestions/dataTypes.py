# 1
empId=input("Enter EmpId : ")
name=input("Enter name : ")
age=input("Enter Age : ")
salary=input("enter salary : ")
emp_Status=input("Enter Status : ")

print(empId +" "+ name +" "+age+" "+salary+" "+emp_Status)

# 2
num1=int(input("Enter a Number1 : "))
num2=int(input("Enter a Number2 : "))

add=num1+num2
print(add)
print(num1+num2)

# 3
Name=input("Enter a Name : ")

print(Name.upper() , Name.lower() , len(Name))

# 4
str=input("Enter items : ").split()

list_str=list(str)

print(list_str[0] +" "+list_str[-1])

# 5
num=input("Enter values : ").split()

t=tuple(map(int,num))

print(len(t) , max(t) , min(t))


