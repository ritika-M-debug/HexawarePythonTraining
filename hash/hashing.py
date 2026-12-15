class hashing:
    def __init__(self , size):
        self.size=size
        self.table=[[] for _ in range(size)]

    def hash_func(self ,k):
        return k%self.size
    
    def insert(self,k,val):
        idx=self.hash_func(k)
        for i, (id,name) in enumerate(self.table[idx]):
            if id==k:
                self.table[idx][i]=(k,val)
                return
        self.table[idx].append((k,val))

    def search(self,k):
        idx=self.hash_func(k)
        for id,name in self.table[idx]:
            if id==k:
                return name
        return None

    def display(self):
        for i , bucket in enumerate(self.table):
            print(i ,":" ,bucket)


data = {
    101: "Rahul",
    106: "Priya",
    102: "Kiran",
    111: "Anjali",
    103: "Arjun"
}

students = hashing(5)

for key, value in data.items():
    students.insert(key, value)

students.display()

print("Search 106:", students.search(106))
print("Search 110:", students.search(110))
       