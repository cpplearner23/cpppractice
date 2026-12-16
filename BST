implement a Binary Search Tree (BST )  


 class Node:
    def __init__(self, data):
        self.data = data
        self.left = None
        self.right = None


class BST:
    def __init__(self):
        self.root = None

    # Insert a node
    def insert(self, root, data):
        if root is None:
            return Node(data)

        if data < root.data:
            root.left = self.insert(root.left, data)
        elif data > root.data:
            root.right = self.insert(root.right, data)
        else:
            print("Duplicate value not allowed.")

        return root

    # Search for a value
    def search(self, root, key):
        if root is None:
            return False

        if root.data == key:
            return True
        elif key < root.data:
            return self.search(root.left, key)
        else:
            return self.search(root.right, key)

    # Find minimum value node
    def min_value_node(self, root):
        current = root

        while current.left is not None:
            current = current.left

        return current

    # Delete a node
    def delete(self, root, key):
        if root is None:
            return root

        if key < root.data:
            root.left = self.delete(root.left, key)

        elif key > root.data:
            root.right = self.delete(root.right, key)

        else:
            if root.left is None:
                return root.right

            elif root.right is None:
                return root.left

            temp = self.min_value_node(root.right)
            root.data = temp.data
            root.right = self.delete(root.right, temp.data)

        return root

    # Inorder traversal
    def display(self, root):
        if root is not None:
            self.display(root.left)
            print(root.data, end=" ")
            self.display(root.right)


# Main program
tree = BST()

while True:
    print("\n\n1. Insert")
    print("2. Delete")
    print("3. Search")
    print("4. Display")
    print("5. Exit")

    choice = input("Enter your choice: ")

    if choice == '1':
        data = int(input("Enter value to insert: "))
        tree.root = tree.insert(tree.root, data)

    elif choice == '2':
        key = int(input("Enter value to delete: "))

        if tree.search(tree.root, key):
            tree.root = tree.delete(tree.root, key)
            print("Node deleted successfully.")
        else:
            print("Value not found.")

    elif choice == '3':
        key = int(input("Enter value to search: "))

        if tree.search(tree.root, key):
            print("Value found.")
        else:
            print("Value not found.")

    elif choice == '4':
        print("Inorder Traversal:", end=" ")
        tree.display(tree.root)

    elif choice == '5':
        print("Program terminated.")
        break

    else:
        print("Invalid choice.")
       ## 1. Insert
1. Insert
2. Delete
3. Search
4. Display
5. Exit

##Enter your choice: 1
##Enter value to insert: 50

1. Insert
2. Delete
3. Search
4. Display
5. Exit

##Enter your choice: 1
##Enter value to insert: 30

1. Insert
2. Delete
3. Search
4. Display
5. Exit

##Enter your choice: 1
##Enter value to insert: 70

1. Insert
2. Delete
3. Search
4. Display
5. Exit

##Enter your choice: 1
#Enter value to insert: 20

1. Insert
2. Delete
3. Search
4. Display
5. Exit

#Enter your choice: 1
#Enter value to insert: 20
#Duplicate value not allowed.

1. Insert
2. Delete
3. Search
4. Display
5. Exit

##Enter your choice: 1
#Enter value to insert: 40

1. Insert
2. Delete
3. Search
4. Display
5. Exit

#Enter your choice: 4
#Inorder Traversal: 20 30 40 50 70

1. Insert
2. Delete
3. Search
4. Display
5. Exit

#Enter your choice: 3
#Enter value to search: 40
#Value found.

1. Insert
2. Delete
3. Search
4. Display
5. Exit

#Enter your choice: 2
#Enter value to delete: 30
#Node deleted successfully.

1. Insert
2. Delete
3. Search
4. Display
5. Exit

#Enter your choice: 4
#Inorder Traversal: 20 40 50 70

1. Insert
2. Delete
3. Search
4. Display
5. Exit

#Enter your choice: 5
#Program terminated.
