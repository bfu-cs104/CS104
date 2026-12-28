---
description: >-
  Stacks, queues, trees and graphs grow while the program runs. The choice of structure determines how fast the program is.
layout:
  width: wide
---

# Dynamic Data Structures

## Learning Objectives

* Know the basic dynamic structures and their operations
* Implement them safely with nodes and smart pointers
* Choose a structure according to the problem

After this chapter, the reader:

* describes the LIFO and FIFO principles
* explains the terms root, leaf, depth, vertex and edge
* implements a stack and a queue with linked nodes
* traces the traversal of a tree and a graph
* compares the structures by the complexity of their operations
* models a real problem with a suitable structure

{% hint style="info" %}
**Prerequisites.** Lectures 6, 10 and 11 – recursion, pointers and classes.
{% endhint %}

## Introduction

### Why dynamic structures?

{% hint style="info" %}
**Definition.** A dynamic structure changes its size and shape at run time. Its elements are **nodes** connected by pointers.
{% endhint %}

* An array is fast for access by index, but inserting in the middle shifts elements
* The way of arranging determines which operations are fast

| Structure | Idea | Application |
| --- | --- | --- |
| Stack | last in, first out | the “Back” button, undoing an action |
| Queue | first in, first out | requests to a server, printing |
| Tree | hierarchy | folders, HTML, databases |
| Graph | arbitrary links | maps, social networks, the Internet |

## Stack

### Stack

{% columns %}
{% column width="50%" %}
{% hint style="info" %}
**Definition.** A stack is a linear structure in which elements are added and removed only at one end – the **top**. Principle: LIFO (Last In, First Out).
{% endhint %}

* `push` – adds an element at the top
* `pop` – removes the element at the top
* `top` – reads the top without removing it
* All three operations are **O(1)**

{% hint style="info" %}
**Example.** Function calls are kept in a stack: that is why the recursion from Lecture 6 “unwinds” in reverse order.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l12-04-1.png" alt="A stack with elements 112, 911 and 150; push and pop act on the top"><figcaption><p>A stack with elements 112, 911 and 150; push and pop act on the top</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### Implementing a stack

```cpp
class Stack
{
public:
    void push(int x)
    {
        top_ = make_unique<Node>(x, std::move(top_));
    }
    optional<int> pop()
    {
        if (!top_) return nullopt;
        int x = top_->value;
        top_ = std::move(top_->next);
        return x;
    }
    bool empty() const { return !top_; }
private:
    struct Node { int value; unique_ptr<Node> next; };
    unique_ptr<Node> top_;
};
```

```cpp
Stack s;
for (int x : {112, 911, 150}) s.push(x);
while (auto v = s.pop())
    cout << *v << " ";
```

**Output:**

```text
150 911 112
```

* The node is **separate** from the stack itself
* `optional<int>` expresses “there may be no value” when the stack is empty
* `unique_ptr` releases the memory automatically

### Application: checking brackets

```cpp
bool balanced(const string& s)
{
    stack<char> st;               // from <stack>
    const map<char, char> pair{{')','('},{']','['},{'}','{'}};
    for (char c : s)
    {
        if (c == '(' || c == '[' || c == '{')
            st.push(c);
        else if (pair.contains(c))
        {
            if (st.empty() || st.top() != pair.at(c))
                return false;
            st.pop();
        }
    }
    return st.empty();
}
```

| Input | Result | Reason |
| --- | --- | --- |
| `a[(b+c)*{2}]` | 1 | all are closed |
| `(]` | 0 | wrong kind of bracket |
| `((` | 0 | some remain unclosed |

* An opening bracket is put on the stack
* A closing one must match the top
* At the end the stack must be empty

{% hint style="info" %}
**Example.** This is exactly how the compiler detects a missing bracket.
{% endhint %}

## Queue

### Queue

{% hint style="info" %}
**Definition.** A queue is a linear structure in which elements are added at the **back** and removed from the **front**. Principle: FIFO (First In, First Out).
{% endhint %}

<figure><img src="../assets/l12-07-1.png" alt="Queue: dequeue takes from the front, enqueue adds at the back"><figcaption><p>Queue: dequeue takes from the front, enqueue adds at the back</p></figcaption></figure>

* `enqueue` – adds at the back
* `dequeue` – removes from the front
* Both operations are **O(1)** if we keep a pointer to both ends

| Operation | Stack | Queue |
| --- | :---: | :---: |
| In | 1, 2, 3 | 1, 2, 3 |
| Out | 3, 2, 1 | 1, 2, 3 |

{% hint style="info" %}
**Example.** Requests to a web server, print jobs, a video buffer, breadth-first traversal of a graph.
{% endhint %}

### Implementing a queue

```cpp
class Queue
{
public:
    void enqueue(int x)
    {
        auto n = make_unique<Node>(x, nullptr);
        Node* last = n.get();
        (last_ ? last_->next : first_) = std::move(n);
        last_ = last;
    }
    optional<int> dequeue()
    {
        if (!first_) return nullopt;
        int x = first_->value;
        first_ = std::move(first_->next);
        if (!first_) last_ = nullptr;
        return x;
    }
private:
    struct Node { int value; unique_ptr<Node> next; };
    unique_ptr<Node> first_;      // front, owner
    Node* last_ = nullptr;        // back, access only
};
```

```cpp
Queue q;
for (int x : {112, 911, 150})
    q.enqueue(x);
while (auto v = q.dequeue())
    cout << *v << " ";
```

**Output:**

```text
112 911 150
```

* When the queue becomes empty, `last_` must become `nullptr`

{% hint style="danger" %}
**Warning.** Omitting `last_ = nullptr` leaves a **dangling pointer** – an error that shows up only at the next insertion.
{% endhint %}

## Tree

### Tree

{% hint style="info" %}
**Definition.** A tree is a hierarchical structure of nodes. It has a single **root**, and every other node has exactly one **parent**.
{% endhint %}

* **Leaf** – a node without children
* **Edge** – a link between a parent and a child
* **Depth** – the number of edges from the root to the node; the root is at level 0
* **Height** – the greatest depth
* **Binary** tree: at most two children per node

<figure><img src="../assets/l12-09-1.png" alt="A binary tree with root 10 on three levels"><figcaption><p>A binary tree with root 10 on three levels</p></figcaption></figure>

### Binary search tree

<figure><img src="../assets/l12-10-1.png" alt="Searching for 11: 10, 15, 11"><figcaption><p>Searching for 11: 10, 15, 11</p></figcaption></figure>

* All values in the **left** subtree are smaller than the node, and in the **right** – larger
* The same holds for every subtree

* Searching takes one step per level
* With height h: at most h + 1 comparisons

| Number of nodes | Balanced | Degenerate |
| :---: | :---: | :---: |
| 7 | 3 | 7 |
| 1000 | 10 | 1000 |
| 1 000 000 | 20 | 1 000 000 |

{% hint style="danger" %}
**Warning.** When values that are already sorted are added, the tree **degenerates** into a list. Self-balancing trees (AVL, red-black) guarantee O(log n); such trees usually underlie `std::set` and `std::map`.
{% endhint %}

### Implementing a search tree

```cpp
class Tree
{
    struct Node { int key; unique_ptr<Node> left, right; };
    unique_ptr<Node> root_;

    static void add(unique_ptr<Node>& n, int x)
    {
        if (!n) n = make_unique<Node>(x);
        else if (x < n->key) add(n->left, x);
        else if (x > n->key) add(n->right, x);
    }
    static void print(const unique_ptr<Node>& n)
    {
        if (!n) return;
        print(n->left);  cout << n->key << " ";  print(n->right);
    }
    static int count(const unique_ptr<Node>& n)
    { return n ? 1 + count(n->left) + count(n->right) : 0; }
public:
    void add(int x) { add(root_, x); }
    void print() const { print(root_); }
    int  count() const { return count(root_); }
};
```

```cpp
Tree t;
for (int x : {10,6,15,3,8,11,18})
    t.add(x);
t.print();
cout << "\n" << t.count();
```

**Output:**

```text
3 6 8 10 11 15 18
7
```

* The recursion follows the structure of the tree
* Duplicate values are ignored

{% hint style="success" %}
**Good practice.** The client works only with the public methods and does not see the nodes.
{% endhint %}

### Searching and traversal

{% code title="Iterative search" %}
```cpp
bool Tree::contains(int x) const
{
    const Node* n = root_.get();
    while (n && n->key != x)
        n = (x < n->key ? n->left : n->right).get();
    return n != nullptr;
}
```
{% endcode %}

* A traversal visits every node exactly once: O(n)
* The order depends on when the **root** is processed

| Traversal | Order | Result | Use |
| --- | --- | --- | --- |
| Inorder | left, root, right | 3 6 8 10 11 15 18 | sorted output |
| Preorder | root, left, right | 10 6 3 8 15 11 18 | copying, saving |
| Postorder | left, right, root | 3 8 6 11 18 15 10 | releasing, size of a folder |

{% hint style="warning" %}
**Question.** Which traversal calculates the value of an arithmetic expression represented as a tree?
{% endhint %}

<details>

<summary>Answer</summary>

Postorder – first the two operands, then the operation.

</details>

## Graph

### Graph

{% columns %}
{% column width="50%" %}
{% hint style="info" %}
**Definition.** A graph G = (V, E) consists of a set of **vertices** V and a set of **edges** E that connect pairs of vertices.
{% endhint %}

* **Undirected**: the edge applies in both directions
* **Directed**: the edge has a direction
* **Weighted**: the edge has a value – distance, price, time
* A tree is a connected graph without cycles
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l12-13-1.png" alt="An undirected graph with 7 vertices and 8 edges"><figcaption><p>An undirected graph with 7 vertices and 8 edges</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

| Problem | Vertices | Edges |
| --- | --- | --- |
| Navigation | junctions | streets |
| Social network | people | friendships |
| Internet | routers | lines |

### How a graph is represented

{% code title="Adjacency list" %}
```cpp
vector<vector<int>> adj(8);   // vertices 1..7
auto addEdge = [&](int u, int v)
{
    adj[u].push_back(v);
    adj[v].push_back(u);
};
addEdge(1, 2);  addEdge(1, 3);
addEdge(2, 4);  addEdge(3, 4);
for (int v : adj[1]) cout << v << " ";
```
{% endcode %}

**Output:**

```text
2 3
```

|   | Matrix | Lists |
| --- | --- | --- |
| Memory | O(V²) | O(V + E) |
| Is there an edge u–v? | O(1) | O(degree of u) |
| All neighbours of u | O(V) | O(degree of u) |
| Suitable for | dense graphs | **sparse** graphs |

|   | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| 2 | 1 | 0 | 0 | 1 | 0 | 0 | 0 |
| 3 | 1 | 0 | 0 | 1 | 0 | 1 | 0 |
| 4 | 0 | 1 | 1 | 0 | 0 | 0 | 1 |
| 5 | 0 | 0 | 0 | 0 | 0 | 1 | 1 |
| 6 | 0 | 0 | 1 | 0 | 1 | 0 | 0 |
| 7 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |

{% hint style="info" %}
**Connection.** Adjacency matrix: 1 means an edge. For an undirected graph it is symmetric.
{% endhint %}

Most real graphs are sparse: a person has hundreds of friends, not billions.

### Breadth-first search (BFS)

```cpp
vector<int> bfs(const vector<vector<int>>& adj, int s)
{
    vector<int> dist(adj.size(), -1);   // -1: not visited
    queue<int> q;
    q.push(s);
    dist[s] = 0;
    while (!q.empty())
    {
        int v = q.front();
        q.pop();
        cout << v << " ";
        for (int w : adj[v])
            if (dist[w] == -1)
            {
                dist[w] = dist[v] + 1;
                q.push(w);
            }
    }
    return dist;
}
```

<figure><img src="../assets/l12-15-1.png" alt="A graph coloured by distance from vertex 1" width="560"><figcaption><p>A graph coloured by distance from vertex 1</p></figcaption></figure>

**Output:**

```text
1 2 3 4 6 7 5
```

* The queue ensures traversal “in waves”
* It gives the **shortest path** by number of edges
* Complexity O(V + E)

### Depth-first search (DFS)

```cpp
void dfs(const vector<vector<int>>& adj,
         int v, vector<bool>& seen)
{
    seen[v] = true;
    cout << v << " ";
    for (int w : adj[v])
        if (!seen[w]) dfs(adj, w, seen);
}
```

**Output:**

```text
1 2 4 3 6 5 7
```

* It goes forward as long as it can, then goes back
* It uses a stack – here, the recursion stack

|   | BFS | DFS |
| --- | --- | --- |
| Auxiliary structure | queue | stack / recursion |
| Order | by levels | by branches |
| Shortest path | yes (without weights) | no |
| Applications | navigation, “friend of a friend” recommendations | maze, cycles, ordering of tasks |

{% hint style="info" %}
**Further on.** For edges with non-negative weights the shortest path is found with Dijkstra's algorithm (1959) – a generalisation of BFS with a priority queue. Variants of this idea are behind navigation applications.
{% endhint %}

The order of traversal depends on the order of the neighbours in the lists.

## Choosing a Structure

### Complexity of the operations

| Structure | Access by index | Search | Insertion | Removal | In C++ |
| --- | --- | --- | --- | --- | --- |
| Array / vector | O(1) | O(n) | O(1)\* at the end | O(1) at the end | `vector` |
| Linked list | O(n) | O(n) | O(1) at a known position | O(1) at a known position | `list` |
| Stack | – | – | O(1) | O(1) | `stack` |
| Queue | – | – | O(1) | O(1) | `queue` |
| Balanced tree | – | O(log n) | O(log n) | O(log n) | `set, map` |
| Hash table | – | O(1) on average | O(1) on average | O(1) on average | `unordered_map` |

{% hint style="success" %}
**Good practice.** We write our own structures in order to understand the principle. In real programs the proven containers of the standard library are used (Lecture 13). \* Amortised: moving all the elements is rarely necessary.
{% endhint %}

### Case study: which structure?

| Situation | Solution | Why? |
| --- | --- | --- |
| The “Undo” button in a text editor | Stack | The last action is undone first |
| Patients in an emergency department | Priority queue | The order depends on the urgency |
| Files and folders | Tree | A hierarchy with a single parent |
| A route with the fewest changes | Graph + BFS | The smallest number of edges |
| The fastest route in minutes | Graph + Dijkstra | The edges have weights |

{% hint style="warning" %}
**Question.** Which of these situations can also be solved with a different structure? What is gained and what is lost?
{% endhint %}

## Exercises

### Extend earlier exercises

| No. | Exercise | What should you change? |
| :---: | --- | --- |
| 21 | The game “Click!” | Players in a queue: one who answers correctly goes to the back, one who makes a mistake drops out |
| 38 | Binary representation | Replace the recursion with your own stack: push the remainders, then pop them |
| 43 | Number of occurrences | Count the occurrences of a value in a binary tree |
| 45 | Sorting an array | Sort the numbers using a search tree and an inorder traversal |

{% hint style="warning" %}
**Question.** Why do duplicate values require an additional solution when sorting with a tree?
{% endhint %}

<details>

<summary>Answer</summary>

The implementation in the lecture ignores duplicates; the node must also keep a counter.

</details>

## Knowledge Check

### Review Questions

1. 1, 2, 3 are added to an empty stack and `pop` is called. Which element is at the top?
2. Why does a queue keep a pointer to both ends?
3. What does an inorder traversal of a search tree print?
4. When does searching in a binary tree become O(n)?
5. How many edges connect a tree with n nodes?
6. Which traversal finds the shortest path by number of edges?

<details>

<summary>Answers</summary>

1. 2.
2. So that insertion and removal are O(1).
3. The values in ascending order.
4. When it is degenerate, for example after adding sorted data.
5. n − 1.
6. BFS.

</details>

### Independent Work and Discussion

**Independent work**

* Evaluate an expression in reverse Polish notation, e.g. `3 4 + 2 *`, with the help of a stack.
* Add functions for height, minimum and maximum to the tree.
* Print the shortest path between two vertices, not just its length.
* Read a graph from a file and determine whether it is connected.

**Discussion questions**

* Why do social networks store links as a graph and not as a table?
* When is your own implementation of a structure justified?

## Summary

* **Stack and queue** – LIFO and FIFO; all operations are O(1).
* **Tree** – Ordered and balanced, it gives O(log n) search.
* **Graph** – Adjacency lists; BFS for the shortest path, DFS for exploration.
* **Memory** – The nodes have a clear owner; `unique_ptr` releases them.

{% hint style="info" %}
**Next.** Lecture 13 – the ready-made containers and algorithms of the standard library.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
3. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
4. Dijkstra, E. A note on two problems in connexion with graphs. Numerische Mathematik 1, 1959, 269–271. https://doi.org/10.1007/BF01386390
5. Stroustrup, B. The C++ Programming Language, 4th ed. Addison-Wesley, 2013.
6. Lippman, S., Lajoie, J., Moo, B. C++ Primer, 5th ed. Addison-Wesley, 2012.
