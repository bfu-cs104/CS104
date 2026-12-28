---
description: >-
  A function gives a name to a part of the program. We write it once and use it everywhere.
layout:
  width: wide
---

# Subprograms

## Learning Objectives

* Divide a program into small, testable parts
* Master the ways of passing parameters
* Understand and apply recursion

After this chapter, the reader:

* distinguishes between declaration, definition and call
* explains the difference between passing by value and passing by reference
* creates a function with suitable parameters and a return value
* traces a recursive call in the stack
* compares a recursive and an iterative solution
* divides a problem into functions with a single responsibility

{% hint style="info" %}
**Prerequisites.** Lecture 5 – loops and accumulation.
{% endhint %}

## Functions

### Why subprograms are needed

* A **function** is a named block of statements, a basic structural unit in programming
* It is defined once and **called** many times
* It receives data through **parameters** and gives back a **return value**
* A function that returns no value (`void`) is also called a **procedure**

* **Reuse** – The code is written once
* **Decomposition** – The big problem becomes several small ones
* **Testability** – Every part is tested separately
* **Readability** – The name says what is done

### Declaration and syntax

<figure><img src="../assets/l06-04-1.png" alt="Function header: result type, name, parameters"><figcaption><p>Function header: result type, name, parameters</p></figcaption></figure>

```cpp
int sum(int a, int b)       // function
{
    return a + b;
}
void print(int a)           // procedure
{
    cout << a << endl;
}
```

{% code title="Call" %}
```cpp
int c = sum(2, 3);
print(c);
print(42);
```
{% endcode %}

**Output:**

```text
5
42
```

* `return` gives back the result and **ends** the function
* The function must be known to the compiler before it is called

{% hint style="success" %}
**Good practice.** The name of a function is a verb or a question: `readData`, `findMax`, `isPrime`.
{% endhint %}

### Declaration and definition

```cpp
#include <iostream>
using namespace std;

bool isPrime(int n);        // declaration (prototype)

int main()
{
    for (int i = 1; i <= 20; i++)
        if (isPrime(i)) cout << i << " ";
}

bool isPrime(int n)         // definition
{
    if (n < 2) return false;
    for (int d = 2; d * d <= n; d++)
        if (n % d == 0) return false;
    return true;
}
```

**Output:**

```text
2 3 5 7 11 13 17 19
```

* The **declaration** announces the name, the parameters and the result type
* The **definition** contains the body
* This way `main` stays at the top and reads like a table of contents
* In large projects the declarations are in a `.h` file and the definitions in a `.cpp` file

{% hint style="success" %}
**Modern approach.** C++20 also has **modules** (`import`), which replace header files. Compiler support is still evolving.
{% endhint %}

### Function parameters

* **Formal parameters** – the variables in the function definition
* **Actual parameters** (arguments) – the expressions in the call
* The formal parameters are initialised with the **values** of the actual ones

```cpp
int sum(int a, int b);   // a, b: formal
int c = sum(x, 3);       // x, 3: actual
```

<figure><img src="../assets/l06-06-1.png" alt="Call stack: a frame for main and a frame for sum"><figcaption><p>Call stack: a frame for main and a frame for sum</p></figcaption></figure>

{% hint style="info" %}
**Call stack.** Every call creates a frame in the **stack** with the parameters and the local variables. On `return` the frame is released.
{% endhint %}

## Passing Parameters

### By value and by reference

{% columns %}
{% column width="50%" %}
```cpp
void incValue(int a) { a++; }
void incRef(int& a)  { a++; }
```

```cpp
int x = 5;
incValue(x);  cout << x << endl;
incRef(x);    cout << x << endl;
```

**Output:**

```text
5
6
```
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l06-07-1.png" alt="Comparison: by value a copy is made, by reference the same variable is used"><figcaption><p>Comparison: by value a copy is made, by reference the same variable is used</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

* The **reference** (`int&`) is not a new variable, but another name for an existing one
* Such parameters are called **input-output** parameters: they carry data in both directions

### Which way should we choose?

| Notation | Does it copy? | Can it change the argument? | When |
| --- | --- | --- | --- |
| `int a` | yes | no | Small types: `int`, `double`, `char`, `bool` |
| `int& a` | no | yes | The function must change the argument |
| `const string& s` | no | no | Large objects, read-only |
| `return value` | – | – | The preferred way to return a result |

{% code title="Swap: a classic example of parameters by reference (in the standard library: std::swap)" %}
```cpp
void swapInts(int& a, int& b)
{
    int temp = a;
    a = b;
    b = temp;
}
```
{% endcode %}

C++ Core Guidelines, F.15–F.21: prefer simple and conventional ways of passing information; for output values – returning them instead of output parameters.

### Returning several values

{% code title="Classic: output parameters" %}
```cpp
void minMax(int a, int b, int& mn, int& mx)
{
    mn = (a < b) ? a : b;
    mx = (a < b) ? b : a;
}
```
{% endcode %}

{% code title="Modern: returning a structure" %}
```cpp
struct Range { int min; int max; };

Range minMax(int a, int b)
{
    if (a < b) return {a, b};
    return {b, a};
}
```
{% endcode %}

{% code title="Calling the modern version" %}
```cpp
auto [lo, hi] = minMax(9, 4);      // structured binding, C++17
cout << lo << " " << hi << endl;
```
{% endcode %}

**Output:**

```text
4 9
```

### Default arguments and overloading

```cpp
int sum(int a = 2, int b = 3)
{
    return a + b;
}
```

| Call | Result |
| --- | --- |
| `sum(1, 2)` | `3` |
| `sum(1)` | `4` |
| `sum()` | `5` |

{% hint style="danger" %}
**Warning.** Default values are given **from right to left**: `f(int a = 1, int b)` is an error.
{% endhint %}

{% code title="Overloading: one name, different parameters" %}
```cpp
int    area(int a)           { return a * a; }
int    area(int a, int b)    { return a * b; }
double area(double r)
{
    return numbers::pi * r * r;
}
```
{% endcode %}

* The compiler chooses the function by the **number and types** of the arguments
* The result type plays no part in the choice

{% hint style="success" %}
**Good practice.** Overload only functions with the same meaning.
{% endhint %}

## Scope

### Local and global variables

```cpp
int global = 10;            // visible everywhere

void fun()
{
    int local = 5;          // visible only here
    global = global + local;
}

int main()
{
    fun();
    cout << global << endl;
    // cout << local;       // error: unknown
}
```

**Output:**

```text
15
```

* The **scope** is the part of the program in which a name is visible
* A **local** variable exists from its declaration to the end of its block
* Variables with the same name in different functions **have nothing to do** with each other

{% hint style="danger" %}
**Warning.** A global variable can be changed from anywhere. The program becomes hard to test and unsafe in concurrent work.
{% endhint %}

{% hint style="success" %}
**Good practice.** Only constants should be global: `constexpr double VAT = 0.20;`
{% endhint %}

### Blocks, shadowing and static variables

{% code title="The inner block has its own x" %}
```cpp
int x = 1;
{
    int x = 2;             // hides the outer x
    cout << x << " ";
}
cout << x << endl;
```
{% endcode %}

**Output:**

```text
2 1
```

{% code title="static keeps the value between calls" %}
```cpp
int nextId()
{
    static int id = 0;     // created once
    id++;
    return id;
}
```
{% endcode %}

| Kind | Lives | Visible | Initial value |
| --- | --- | --- | --- |
| Local | until the end of the block | in the block | indeterminate if not given |
| Local static | until the end of the program | in the block | 0 if not given |
| Global | until the end of the program | in the file after its declaration | 0 if not given |

## Recursion

### Recursion

{% hint style="info" %}
**Definition.** A recursive function is one that calls itself, directly or through another function.
{% endhint %}

* Every recursion has two parts:
  * **base case** – a case that is solved directly
  * **recursive step** – a reduction to a **smaller** problem of the same kind
* It is suitable for problems with a self-similar structure: trees, folders, expressions

{% code title="Factorial: n! = n · (n − 1)!" %}
```cpp
long long fact(int n)
{
    if (n < 2) return 1;          // base case
    return n * fact(n - 1);       // recursive step
}
```
{% endcode %}

{% hint style="danger" %}
**Warning.** Without a base case the recursion exhausts the stack and the program stops with a “stack overflow” error.
{% endhint %}

The idea of recursive functions in programming was introduced with the LISP language (McCarthy, 1960).

### How recursion works

<figure><img src="../assets/l06-14-1.png" alt="The calls of fact(5) unfold down to fact(1), after which the results are returned back"><figcaption><p>The calls of fact(5) unfold down to fact(1), after which the results are returned back</p></figcaption></figure>

{% hint style="info" %}
**How to read the diagram.** Blue: the calls pile up in the stack until the base case is reached. Green: the results are returned in reverse order. There are n frames in the stack at the same time.
{% endhint %}

### Power: from n to log n steps

{% code title="Direct definition: n multiplications" %}
```cpp
long long powSlow(int a, int n)
{
    if (n == 0) return 1;
    return a * powSlow(a, n - 1);
}
```
{% endcode %}

{% code title="Fast exponentiation: aⁿ = (aⁿᐟ²)²" %}
```cpp
long long powFast(int a, int n)
{
    if (n == 0) return 1;
    long long h = powFast(a, n / 2);
    if (n % 2 == 0) return h * h;
    return h * h * a;
}
```
{% endcode %}

| n | Direct recursion | Fast exponentiation |
| :---: | :---: | :---: |
| 10 | 10 calls | 4 calls |
| 62 | 62 calls | 6 calls |
| 1,000,000,000 | 10⁹: stack overflow | 30 calls |

### Recursion with an action after the call

{% code title="Binary representation (exercise 38)" %}
```cpp
void binary(int number)
{
    if (number <= 1)          // base case
    {
        cout << number;
        return;
    }
    binary(number >> 1);      // first the higher digits
    cout << number % 2;       // then the last one
}
int main()
{
    binary(13);
}
```
{% endcode %}

**Output:**

```text
1101
```

| Call | Remainder | Prints |
| --- | :---: | --- |
| `binary(13)` | 1 | fourth: 1 |
| `binary(6)` | 0 | third: 0 |
| `binary(3)` | 1 | second: 1 |
| `binary(1)` | base case | first: 1 |

* When dividing by 2, the remainders are obtained in **reverse** order
* The call stack “reverses” them and the digits come out correctly
* `number >> 1` shifts the bits to the right, i.e. divides by 2

{% hint style="warning" %}
**Question.** What will the output be if we swap the last two statements?
{% endhint %}

<details>

<summary>Answer</summary>

1011 – the digits in reverse order (for the base case, 1 is printed last). The program in exercise 38 prints the numbers from 1 to 1000.

</details>

### When recursion is unsuitable

<figure><img src="../assets/l06-17-1.png" alt="Call tree for F(5): F(3) and F(2) are calculated repeatedly"><figcaption><p>Call tree for F(5): F(3) and F(2) are calculated repeatedly</p></figcaption></figure>

* `F(3)` is calculated 2 times, `F(2)` – 3 times
* The calls grow exponentially: for F(40) there are more than 200 million

{% code title="Simple but slow" %}
```cpp
long long fibRec(int n)
{
    if (n <= 2) return 1;
    return fibRec(n-1) + fibRec(n-2);
}
```
{% endcode %}

{% code title="Iterative: n steps" %}
```cpp
long long fibIter(int n)
{
    long long a = 0, b = 1;
    for (int i = 0; i < n; i++)
    {
        long long next = a + b;
        a = b;
        b = next;
    }
    return a;
}
```
{% endcode %}

The number of calls for fibRec(n) with base cases F(1)=F(2)=1 is 2·F(n) − 1; F(40) = 102,334,155, i.e. about 204.7 million. An alternative: remembering the values already calculated (memoization).

## Modern Features

### Lambda functions

{% hint style="info" %}
**Definition.** A lambda is an unnamed function written at the place where it is needed (since C++11).
{% endhint %}

{% code title="Syntax" %}
```cpp
[capture](parameters) { body }
```
{% endcode %}

* The brackets `[ ]` determine which outer variables are visible
* `[limit]` copies the variable, `[&]` uses a reference
* They are used for sorting, searching and event handling

```cpp
auto square = [](int x) { return x * x; };
cout << square(7) << endl;

int limit = 50;
auto above = [limit](int x) { return x > limit; };
cout << above(49) << " " << above(51) << endl;
```

**Output:**

```text
49
0 1
```

{% hint style="info" %}
**Connection.** Lambda expressions are a basic tool with the containers and algorithms in Lecture 13.
{% endhint %}

### A good function: before and after

{% code title="Before" %}
```cpp
int f(int a, int b)
{
    cout << "Enter";
    cin >> a >> b;
    int c = a * b;
    cout << c;
    return 0;
}
```
{% endcode %}

{% code title="After" %}
```cpp
int readPositive()
{
    int x = 0;
    do { cin >> x; } while (cin && x <= 0);
    return x;
}
int area(int width, int height)
{
    return width * height;
}
```
{% endcode %}

* **Single responsibility** – The function either reads, or calculates, or prints
* **Clear name** – `area`, not `f`
* **No side effects** – The same arguments give the same result
* **Short** – It usually fits on one screen

The parameters a and b in the “Before” version serve no purpose – they are overwritten immediately.

## Exercises

### Exercises for This Lecture

| No. | Problem | File | What is practised? |
| --- | --- | --- | --- |
| [34](../exercises/08-subprograms.md#upr-34) | Recursive factorial | `34_fak.cpp` | base case and recursive step |
| [35](../exercises/08-subprograms.md#upr-35) | Combinations: 5:35, 6:42, 6:49 | `35_combinations.cpp` | a function called several times |
| [36](../exercises/08-subprograms.md#upr-36) | Power of two | `36_power.cpp` | recursion with one parameter |
| [37](../exercises/08-subprograms.md#upr-37) | Power of any number | `37_step.cpp` | recursion with two parameters |
| [38](../exercises/08-subprograms.md#upr-38) | Binary representation | `38_binary.cpp` | an action after the recursive call |

{% hint style="warning" %}
**Question.** What would happen in files 34–37 with n = 0 if the base case were only `n == 1`?
{% endhint %}

<details>

<summary>Answer</summary>

The values 0, −1, −2 and so on never reach 1 and the recursion overflows the stack. That is why the base case also covers n = 0.

</details>

## Knowledge Check

### Review Questions

1. What is the difference between a formal and an actual parameter?
2. If `void f(int a) { a = 7; }` is called with x = 1 and we then print x, what is printed?
3. When is `const string&` used?
4. What are the two mandatory parts of a recursion?
5. Why are global variables undesirable?
6. Can two functions differ only in their result type?

<details>

<summary>Answers</summary>

1. The formal parameter is a variable in the definition, the actual one is an expression in the call.
2. 1 – the parameter is passed by value.
3. For a large object that is only read – without copying.
4. A base case and a step towards a smaller problem.
5. They can be changed from anywhere and make testing harder.
6. No – the choice is made by the parameters.

</details>

### Independent Work and Discussion

**Independent work**

* A function `gcd(a, b)` using Euclid's algorithm: recursively and iteratively.
* A function `isPerfect(n)` for perfect numbers, printing all of them up to 10,000.
* The combinations 5:35, 6:42 and 6:49 (exercise 35) – without overflow.
* Divide one of your programs from Lecture 5 into at least three functions.

**Discussion questions**

* When is repeating code preferable to a shared function?
* Every recursion can be replaced by a loop. Why, then, is recursion useful?

## Summary

* **Function** – Name, parameters, body and return value; it does one thing.
* **Parameters** – By value for small types, `const&` for large ones, `&` for modification.
* **Visibility** – Local by default; only constants are global.
* **Recursion** – Base case + recursive step; watch the depth and repeated calculations.

{% hint style="info" %}
**Next.** Lecture 7 – arrays: many values under one name.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
3. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
4. McCarthy, J. Recursive functions of symbolic expressions and their computation by machine, Part I. Comm. ACM 3(4), 1960, 184–195. https://doi.org/10.1145/367177.367199
5. Lippman, S., Lajoie, J., Moo, B. C++ Primer, 5th ed. Addison-Wesley, 2012.
6. Deitel, P., Deitel, H. C++ How to Program, 10th ed. Pearson, 2017.
7. Python Tutor. Visualising the execution of C++ code. https://pythontutor.com/cpp.html
