---
description: >-
  A pointer holds an address in memory. With it, a program takes as much memory as it needs and then releases it.
layout:
  width: wide
---

# Pointers and Dynamic Memory

## Learning Objectives

* Build an accurate model of a program's memory
* Work safely with pointers and dynamic memory
* Prepare the ground for OOP and dynamic structures

After this chapter, the reader:

* explains the concepts of address, pointer and reference
* reads and changes a value through a pointer
* distinguishes between the stack and dynamic memory
* detects a memory leak and a dangling pointer
* chooses between a reference, a pointer and a smart pointer
* creates a linked structure with `std::unique_ptr`

{% hint style="info" %}
**Prerequisites.** Lectures 6 and 7 – parameters by reference and arrays.
{% endhint %}

## Addresses and Pointers

### Memory as numbered cells

* Main memory is a sequence of bytes, each with its own **address**
* A variable occupies one or more adjacent bytes
* The operator `&x` gives the address of the variable x

{% hint style="info" %}
**Definition.** A pointer is a variable whose value is the **address** of another variable. Its type shows what is at that address: `int*` points to an `int`.
{% endhint %}

<figure><img src="../assets/l10-03-1.png" alt="Variables x, y and a pointer p that contains the address of x"><figcaption><p>Variables x, y and a pointer p that contains the address of x</p></figcaption></figure>

{% hint style="info" %}
**Note.** The addresses are examples. The operating system may change them on every run (ASLR), which makes attacks harder.
{% endhint %}

On a 64-bit system a pointer takes 8 bytes; the addresses in the diagram are shortened.

### Declaration and use

```cpp
int x = 42;
int* p = &x;          // p contains the address of x

cout << *p << endl;   // the value at that address
*p = 50;              // changes x through p
cout << x << endl;

int y = 7;
p = &y;               // now points to y
cout << *p + x << endl;
```

**Output:**

```text
42
50
57
```

| Notation | Reads as |
| --- | --- |
| `int* p` | p is a pointer to int |
| `&x` | the address of x |
| `*p` | the object p points to |
| `p->f` | field f of the object p points to |

{% hint style="danger" %}
**Warning.** The `*` sign has two roles: in a declaration it means “pointer”, and in an expression – “take the object at this address”.
{% endhint %}

{% hint style="success" %}
**Good practice.** Write `int* p;` with one pointer per line: in `int* a, b;` only a is a pointer.
{% endhint %}

### Null pointer

* The value `nullptr` means “points nowhere”
* A pointer without an initial value contains a random address
* Before access it is checked: `if (p != nullptr)` or, in short, `if (p)`

{% hint style="danger" %}
**Warning.** Access through `nullptr` or a random address is undefined behaviour, most often a program crash.
{% endhint %}

{% hint style="info" %}
**Classic and modern notation.** `NULL` and `0` are outdated notations from C. Since C++11, `nullptr` is used.
{% endhint %}

{% code title="nullptr as “no result”" %}
```cpp
const int* findFirst(const vector<int>& v, int x)
{
    for (const int& e : v)
        if (e == x) return &e;
    return nullptr;          // no such element
}
int main()
{
    vector<int> v = {4, 8, 15};
    const int* p = findFirst(v, 8);
    if (p) cout << "found " << *p << endl;
    if (!findFirst(v, 9)) cout << "missing" << endl;
}
```
{% endcode %}

**Output:**

```text
found 8
missing
```

### Pointer and reference

|   | Reference int& | Pointer int\* |
| --- | --- | --- |
| Nature | another name for an object | a variable holding an address |
| Can it be null | no | yes, `nullptr` |
| Can it be redirected | no | yes |
| Access | `r = 5` | `*p = 5` |
| When | a parameter that always exists | an object that may be missing or may change |

```cpp
void addRef(int& r) { r += 10; }
void addPtr(int* p) { if (p) *p += 10; }
```

```cpp
int x = 1;
addRef(x);
addPtr(&x);
addPtr(nullptr);     // safe
cout << x << endl;
```

**Output:**

```text
21
```

{% hint style="success" %}
**Good practice.** Prefer a reference. Use a pointer when “no object” is a valid case.
{% endhint %}

### Pointers and arrays

```cpp
int a[4] = {10, 20, 30, 40};
int* p = a;                 // = &a[0]
cout << *p << " " << *(p + 2) << endl;
p++;                        // the next element
cout << *p << " " << p[1] << endl;

for (int* q = a; q != a + 4; ++q)
    cout << *q << " ";
```

**Output:**

```text
10 30
20 30
10 20 30 40
```

<figure><img src="../assets/l10-07-1.png" alt="An array with a pointer p to the second element"><figcaption><p>An array with a pointer p to the second element</p></figcaption></figure>

* The name of an array turns into the address of its first element
* `p + i` moves by i **elements**, not by i bytes
* `a[i]` means exactly `*(a + i)`

{% hint style="info" %}
**Connection.** The iterators in the standard library are a generalisation of this idea (Lecture 13).
{% endhint %}

## Dynamic Memory

### Stack and dynamic memory

* **Stack**: local variables; fast, small, automatic
* **Dynamic memory**: size and lifetime are determined at run time
* It is accessible only through a pointer

|   | Stack | Dynamic memory |
| --- | --- | --- |
| Size | usually 1–8 MB | limited by RAM |
| Allocation | automatic | `new` / container |
| Release | end of the block | `delete` / owner |

<figure><img src="../assets/l10-08-1.png" alt="Local variables are in the stack; the pointer p points to an array in dynamic memory"><figcaption><p>Local variables are in the stack; the pointer p points to an array in dynamic memory</p></figcaption></figure>

1 MB is the default stack of the main thread on Windows, 8 MB – the usual limit on Linux.

### The new and delete operators

{% code title="Input 10" %}
```cpp
int n = 0;
cin >> n;
int* a = new int[n];        // allocation

for (int i = 0; i < n; i++)
    a[i] = i * i;
cout << a[n - 1] << endl;

delete[] a;                 // release
a = nullptr;

double* d = new double(2.5);
cout << *d << endl;
delete d;
```
{% endcode %}

**Output:**

```text
81
2.5
```

| Allocation | Release |
| --- | --- |
| `new T` | `delete p` |
| `new T[n]` | `delete[] p` |

* Every `new` requires exactly one matching `delete`
* Much of the existing code works this way, and one must be able to read it

{% hint style="success" %}
**Modern approach.** In new code `new` and `delete` are hardly ever written by hand. Use `std::vector`, `std::string` or smart pointers (C++ Core Guidelines, R.11).
{% endhint %}

### Typical memory errors

| Error | What it looks like | Consequence |
| --- | --- | --- |
| Leak | `new` without `delete` | The program takes up more and more memory |
| Dangling pointer | access after `delete p` | Random values, crash, vulnerability (CWE-416) |
| Double free | `delete p; delete p;` | Memory corruption |
| Wrong form | `delete` instead of `delete[]` | Undefined behaviour |
| Out of bounds | `a[n]` with n elements | Overwriting somebody else's data (CWE-122, CWE-787) |
| Address of a local variable | `int* f() { int x; return &x; }` | A pointer to an object that no longer exists |

{% hint style="info" %}
**Cybersecurity.** CWE-416 (use after free) is in 9th place in the CWE Top 25 for 2026. NSA and CISA recommend memory-safe languages (Rust, C#, Java, Go, Python) for new software where possible. In C++ the risk is reduced with containers, smart pointers and analysis tools.
{% endhint %}

### Finding errors with AddressSanitizer

{% code title="bug.cpp – compiles without an error" %}
```cpp
#include <iostream>
int main()
{
    int* p = new int[3]{1, 2, 3};
    delete[] p;
    std::cout << p[0];   // after delete[]!
}
```
{% endcode %}

{% code title="Shortened report" %}
```sh
$ g++ -g -fsanitize=address bug.cpp -o bug
$ ./bug
ERROR: AddressSanitizer: heap-use-after-free
READ of size 4 at 0x...
    #0 0x... in main bug.cpp:6
```
{% endcode %}

* It shows the kind of error and the **exact line**
* Available in GCC, Clang and Visual Studio (`/fsanitize=address`)
* The program runs more slowly, so it is used only during development

## Smart Pointers

### RAII and std::unique\_ptr

{% hint style="info" %}
**Definition.** RAII: a resource belongs to an object whose destructor releases it automatically.
{% endhint %}

* `unique_ptr` is the **sole owner** of the object
* The memory is released when the owner goes out of scope, even if an exception occurs
* It cannot be copied, only **moved** with `std::move`

```cpp
#include <iostream>
#include <memory>
using namespace std;
struct Res
{
    Res()  { cout << "acquired" << endl; }
    ~Res() { cout << "released" << endl; }
};
int main()
{
    {
        auto p = make_unique<Res>();
        cout << "working" << endl;
    }                      // released here
    cout << "end" << endl;
}
```

**Output:**

```text
acquired
working
released
end
```

### Shared ownership: std::shared\_ptr

{% code title="Owner counter" %}
```cpp
auto a = make_shared<string>("data");
cout << a.use_count() << endl;
{
    auto b = a;            // a second owner
    cout << a.use_count() << " " << *b << endl;
}
cout << a.use_count() << endl;
```
{% endcode %}

**Output:**

```text
1
2 data
1
```

| Type | Ownership | When |
| --- | --- | --- |
| `unique_ptr` | one owner | **by default** |
| `shared_ptr` | several owners | when the lifetime is genuinely shared |
| `weak_ptr` | observer | for breaking cycles |
| `T* or T&` | no ownership | only for access to somebody else's object |

{% hint style="danger" %}
**Warning.** Two objects that point to each other with `shared_ptr` are never released. One of the links must be a `weak_ptr`.
{% endhint %}

### The first dynamic structure: a linked list

<figure><img src="../assets/l10-14-1.png" alt="A linked list with three nodes 3, 7, 9"><figcaption><p>A linked list with three nodes 3, 7, 9</p></figcaption></figure>

* Every **node** keeps a value and a pointer to the next one
* Adding at the beginning is O(1), without moving elements
* Access to an element by number is O(n), unlike an array

{% hint style="info" %}
**Connection.** The stack, the queue, the tree and the graph in Lecture 12 are built from the same nodes.
{% endhint %}

```cpp
struct Node
{
    int value;
    unique_ptr<Node> next;
};
int main()
{
    unique_ptr<Node> head;
    for (int v : {9, 7, 3})
        head = make_unique<Node>(v, std::move(head));

    for (Node* p = head.get(); p; p = p->next.get())
        cout << p->value << " ";
}                    // all the nodes are released
```

**Output:**

```text
3 7 9
```

make\_unique\<Node>(v, ...) with an aggregate requires C++20. The release is recursive; with millions of elements the depth may overflow the stack – that is why std::list or std::forward\_list is used in practice.

### Case study: the same code, three generations

{% code title="Classic C++" %}
```cpp
int* load(int n)
{
    int* a = new int[n];
    // ...
    return a;
}
// who calls delete[] ?
```
{% endcode %}

{% code title="Smart pointer" %}
```cpp
unique_ptr<int[]>
load(int n)
{
    auto a = make_unique<int[]>(n);
    // ...
    return a;
}
```
{% endcode %}

{% code title="Container: recommended" %}
```cpp
vector<int> load(int n)
{
    vector<int> a(n);
    // ...
    return a;
}
```
{% endcode %}

| Criterion | new / delete | unique\_ptr\<int[]> | vector |
| --- | --- | --- | --- |
| Who releases the memory? | unclear from the signature | the owner, automatically | the vector, automatically |
| Does it know its size? | no | no | yes, `size()` |
| Safe if an exception occurs? | no | yes | yes |

## Exercises

### Extend earlier exercises

| No. | Exercise | What should you change? |
| :---: | --- | --- |
| 14 | Minimum and maximum | A function that returns both results through pointers |
| 42 | Minimum and maximum value | A function that returns a pointer to the largest element |
| 45 | Sorting an array | Replace `int a[100]` with `vector<int>` so that there is no limit on n |
| 46 | Sorting a matrix | Traverse the matrix as a one-dimensional array of 9 elements |

{% hint style="warning" %}
**Question.** Why does file 45 check whether n is between 1 and 100? What would happen without the check?
{% endhint %}

<details>

<summary>Answer</summary>

With n = 150 there will be a write outside the bounds of the array a[100] – undefined behaviour. AddressSanitizer detects it immediately.

</details>

## Knowledge Check

### Review Questions

1. What does `p` contain after `int x = 5; int* p = &x;`?
2. What is the difference between `p = &y;` and `*p = y;`?
3. When is a pointer preferable to a reference?
4. What is a memory leak?
5. Why can't a `unique_ptr` be copied?
6. How is `a[i]` written using a pointer?

<details>

<summary>Answers</summary>

1. The address of x.
2. The first redirects the pointer, the second changes the object it points to.
3. When the object may be missing or may change.
4. Allocated memory to which there is no pointer and which is not released.
5. There would be two owners and a double free.
6. \*(a + i).

</details>

### Independent Work and Discussion

**Independent work**

* A function that swaps two numbers through pointers; compare it with the version by reference.
* Find and fix the errors in a program with `new` and `delete` using AddressSanitizer.
* Add functions to the linked list for searching, number of elements and deleting by value.
* Draw the stack and the dynamic memory for the linked list program after each iteration.

**Discussion questions**

* Why does C++ continue to be used despite the risks of working with memory?
* Can a tool replace an understanding of ownership?

## Summary

* **Pointer** – Contains an address; `&` takes the address, `*` reaches the object.
* **Memory** – The stack is automatic, dynamic memory has an owner.
* **Errors** – Leak, dangling pointer, double free – detected with a sanitizer.
* **Practice** – `vector` → `unique_ptr` → `shared_ptr`; `new` and `delete` only in old code.

{% hint style="info" %}
**Next.** Lecture 11 – classes, constructors and destructors, which make RAII possible.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
3. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
4. MITRE. 2026 CWE Top 25 Most Dangerous Software Weaknesses. https://cwe.mitre.org/top25/
5. NSA, CISA. Memory Safe Languages: Reducing Vulnerabilities in Modern Software Development, 24 June 2025. https://www.cisa.gov/resources-tools/resources/memory-safe-languages-reducing-vulnerabilities-modern-software-development
6. LLVM Project. AddressSanitizer. https://clang.llvm.org/docs/AddressSanitizer.html
7. Stroustrup, B. The C++ Programming Language, 4th ed. Addison-Wesley, 2013.
8. Lippman, S., Lajoie, J., Moo, B. C++ Primer, 5th ed. Addison-Wesley, 2012.
