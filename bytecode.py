import dis

def add(a,b):
    return a+b

dis.dis(add)
print(add(10,20))