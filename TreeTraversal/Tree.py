class Tree:
    def __init__(self , data):
        self.data=data
        self.left=self.right=None

def insert(root ,data):
    if root is None:
        return Tree(data)
    elif data <root.data :
        root.left=insert(root.left,data)
    else:
        root.right=insert(root.right,data)
    return root

def inorder(root):
    if root:
        inorder(root.left)
        print(root.data ,end=" ")
        inorder(root.right)

def preorder(root):
    if root:
        print(root.data ,end=" ")
        preorder(root.left)
        preorder(root.right)

def postorder(root):
    if root:
        postorder(root.left)
        postorder(root.right)
        print(root.data ,end=" ")

def search(root, data):
    if root is None:
        return False
    if root.data == data:
        return True
    elif data<root.data:
        return search(root.left,data)
    else:
        return search(root.right,data)

root=None
for data in [50, 30, 70, 20, 40, 60, 80]:
     root=insert(root,data)

print("Inorder : ")
inorder(root)
print("\nPreorder : ")
preorder(root)
print("\nPostorder : ")
postorder(root)
print("\nSearch : " , search(root,20))
print("Search : " , search(root,100))



















                