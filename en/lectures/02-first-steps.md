---
description: >-
  A program is an algorithm written in a language the computer understands. The first C++ program is only a few lines long.
layout:
  width: wide
---

# First Steps

## Learning Objectives

* Introduce the concept of an algorithm and the ways of describing it
* Trace the path from the text of a program to its execution
* Write the first C++ program

After this chapter, the reader:

* describes the properties of an algorithm and the symbols of a flowchart
* explains the role of the compiler and the linker
* compiles and runs a program in a chosen environment
* declares and initialises variables and constants
* distinguishes between syntax, logic and run-time errors
* draws a flowchart of a linear and a branching algorithm

{% hint style="info" %}
**Prerequisites.** Lecture 1 – a repository in which you will keep your programs.
{% endhint %}

## Algorithms

### Algorithm

{% hint style="info" %}
**Definition.** An algorithm is a finite sequence of precisely defined instructions for solving a given problem, usually related to computation or data processing.
{% endhint %}

* The word comes from the name of the scholar Al-Khwarizmi (9th century)
* An algorithm does not depend on the programming language: the same algorithm can be written in C++, in Python or in words

* **Finiteness** – It ends after a finite number of steps
* **Definiteness** – Every step is unambiguous
* **Input and output** – It takes data and gives a result
* **Effectiveness** – Every step can actually be carried out
* **Generality** – It solves a whole class of problems, not just one
* **Correctness** – The result is right for every valid input

### Flowchart

{% columns %}
{% column width="50%" %}
* A **flowchart** describes an algorithm with geometric shapes called blocks
* The sequence of actions is given by arrows connecting the blocks
* This makes the logical links between the actions visible

{% hint style="info" %}
**Theoretical basis.** It has been proved that any algorithm can be expressed with only three structures: sequence, selection and repetition (Böhm, Jacopini, 1966). They are the topics of Lectures 3, 4 and 5.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l02-04-1.png" alt="Flowchart symbols: oval, parallelogram, rectangle, diamond and arrow"><figcaption><p>Flowchart symbols: oval, parallelogram, rectangle, diamond and arrow</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### Example: perimeter of a rectangle

{% columns %}
{% column width="50%" %}
* Read the length a and the width b of the rectangle
* Calculate the perimeter using the formula P = 2·(a + b)
* Print P

{% hint style="info" %}
**Linear algorithm.** An algorithm in which all the steps are carried out one after another is called **linear**.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l02-05-1.png" alt="Flowchart for the perimeter of a rectangle"><figcaption><p>Flowchart for the perimeter of a rectangle</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### Example: the equation a·x = b

{% columns %}
{% column width="50%" %}
* Read the coefficients a and b
* The obvious answer x = b / a is correct **only when a ≠ 0**
* When a = 0 and b = 0, every number is a solution
* When a = 0 and b ≠ 0, there is no solution

{% hint style="danger" %}
**Warning.** An algorithm that omits the case a = 0 is not correct: division by zero is undefined. Checking the boundary cases is part of the solution.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l02-06-1.png" alt="Flowchart of the equation a·x = b with checks for a = 0 and b = 0"><figcaption><p>Flowchart of the equation a·x = b with checks for a = 0 and b = 0</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### Example: the largest of three numbers

* Read a, b and c
* The auxiliary variable m takes the value of a
* If b > m, m takes the value of b
* If c > m, m takes the value of c
* Print m

| Step | a | b | c | m |
| --- | :---: | :---: | :---: | :---: |
| m = a | 4 | 9 | 7 | 4 |
| b > m: yes | 4 | 9 | 7 | 9 |
| c > m: no | 4 | 9 | 7 | 9 |

<figure><img src="../assets/l02-07-1.png" alt="Flowchart for the largest of three numbers" width="480"><figcaption><p>Flowchart for the largest of three numbers</p></figcaption></figure>

## The C++ Language

### What is programming?

* **Programming** is turning the solution of a problem into commands that a computer can execute
* A computer program is a sequence of such commands written in a **programming language**: C++, C#, Python, Java, Rust
* Programming also includes analysis, testing, correction and maintenance, not just writing code

* **1. Understanding** – What is the input, what is the output?
* **2. Algorithm** – Steps, flowchart, special cases
* **3. Code** – Writing it in C++
* **4. Checking** – Testing with a known result

The four steps are elements of computational thinking (Wing, 2006): decomposition, abstraction, algorithm, evaluation.

### Core concepts

| Concept | Meaning |
| --- | --- |
| Text editor | A program for entering the source code |
| Translator | A general name for programs that translate source code |
| Compiler | Translates the whole program into machine code **before** execution (C++, Rust) |
| Interpreter | Analyses and executes the program **while** it is running (Python, command shell) |
| Linker | Combines the machine code and the libraries into an executable file |
| Debugger | Helps to **find** errors: step-by-step execution, inspecting variables |
| Development environment | IDE – editor, compiler, debugger and project tools in one place |

{% hint style="info" %}
**A modern clarification.** Java and C# are compiled to intermediate code, which is then translated to machine code during execution (JIT). Today the “compiler – interpreter” boundary is a property of the implementation, not of the language.
{% endhint %}

### History of the language

<figure><img src="../assets/l02-10-1.png" alt="Timeline: C, C with Classes, C++, ISO standards"><figcaption><p>Timeline: C, C with Classes, C++, ISO standards</p></figcaption></figure>

* **C** was created by Dennis Ritchie at Bell Labs together with the UNIX operating system; it was standardised in 1989
* **C++** was created by Bjarne Stroustrup, also at Bell Labs, as an extension of C with classes and stricter type checking
* Today C++ is used to write browsers, game engines, databases, embedded systems and the cores of artificial intelligence libraries such as PyTorch and TensorFlow

### The C++ standards

| Standard | ISO/IEC 14882 edition | What matters for this course |
| --- | --- | --- |
| C++98 / C++03 | :1998 / :2003 | The classic C++ on which many textbooks are based |
| C++11 / C++14 | :2011 / :2014 | `auto`, range-based loop, `nullptr`, smart pointers |
| C++17 | :2017 | `std::optional`, `std::filesystem`, structured bindings |
| C++20 | :2020 | ranges, concepts, `std::format`, `std::span` |
| C++23 | :2024 | `std::print`, `std::expected` – **the published standard in force** |
| C++26 | not yet published | reflection, contracts – partial and experimental support |

{% hint style="info" %}
**Status as of December 2026.** The technical work on C++26 was completed in 2026, but the international ballot in October did not approve it and the text was revised in November. In this course we use C++20/23.
{% endhint %}

### Alphabet of the language

| Group | Elements | Note |
| --- | --- | --- |
| Letters and digits | `A..Z a..z 0..9 _` | C++ is case-sensitive: `sum` and `Sum` are different names |
| Special symbols | `+ - * / % = < > ! & \| ^ ~ ? : ; , . ( ) [ ] { } #` | They combine into operators: `<=` `==` `!=` `+=` `&&` |
| Reserved words | `int double if else for while return const` | They cannot be used as variable names |
| Separators | space, tab, new line | They separate the elements from one another |

{% hint style="info" %}
**Identifier.** A name chosen by the programmer: it starts with a letter or `_`, followed by letters, digits or `_`. Valid: `sum`, `price2`. Invalid: `2price`, `my-sum`, `for`.
{% endhint %}

## From Code to Execution

### The first program

{% code title="hello.cpp" %}
```cpp
#include <iostream>            // input and output library
using namespace std;           // allows cout instead of std::cout

int main()                     // execution starts here
{
    cout << "Hello World" << endl;
    return 0;                  // 0 = successful end
}
```
{% endcode %}

**Output:**

```text
Hello World
```

* Every program has exactly one `main` function
* Statements end with a semicolon `;`
* Blocks are enclosed in `{` and `}`

{% hint style="success" %}
**Good practice.** In the teaching examples we use `using namespace std;` for brevity. In large projects one writes `std::cout` to avoid name clashes.
{% endhint %}

### How text becomes a program

<figure><img src="../assets/l02-14-1.png" alt="Stages: source code, preprocessor, compiler, object file, linker, executable file"><figcaption><p>Stages: source code, preprocessor, compiler, object file, linker, executable file</p></figcaption></figure>

| Kind of error | When it is detected | Example |
| --- | --- | --- |
| Syntax | During compilation | Missing `;` or bracket |
| Linking | By the linker | A function is declared but not written |
| Run-time | While the program is running | Division by zero, missing file |
| Logic | Only by testing | `P = 2 * a + b` instead of `2 * (a + b)` |

{% hint style="success" %}
**Good practice.** Read and fix the **first** error message – the following ones are often just a consequence of it.
{% endhint %}

### Development environment

| Environment | Suitable for | Features |
| --- | --- | --- |
| Visual Studio | Windows | A full IDE with the MSVC compiler and an excellent debugger |
| VS Code | Windows, Linux, macOS | A lightweight editor; needs the C/C++ extension and a separate compiler |
| Code::Blocks | Beginners | A simple IDE used in the course so far; `F9` = Build and Run |
| CLion | Windows, Linux, macOS | An IDE by JetBrains, works with CMake |
| Compiler Explorer | Browser | https://godbolt.org – compares compilers and shows the machine code |

{% code title="Compiling from the command line – the same in every environment" %}
```sh
$ g++ -std=c++23 -Wall -Wextra hello.cpp -o hello
$ ./hello
Hello World
```
{% endcode %}

-Wall and -Wextra enable the warnings. For MSVC: cl /std:c++latest /W4 /EHsc /utf-8 hello.cpp

### Comments

* A **comment** is text for the reader, ignored by the compiler
* Single-line: from `//` to the end of the line
* Multi-line: between `/*` and `*/`; it cannot be nested

{% hint style="success" %}
**Good practice.** The code shows **what** is done; the comment explains **why**. A superfluous comment becomes outdated and misleading.
{% endhint %}

{% code title="Syntax and style" %}
```cpp
// Single-line comment

/*
   Multi-line
   comment
*/

int age = 20;    // superfluous: age becomes 20
int limit = 90;  // maximum speed, km/h
```
{% endcode %}

## Variables and Constants

### Variable

{% hint style="info" %}
**Definition.** A variable is a named place in main memory that stores a value of a particular type.
{% endhint %}

* Think of it as a **box with a label**: only one kind of thing can be put in it
* Creating the box is called **declaration**, and the label is the **identifier**
* Putting in the first value is called **initialisation**
* Every subsequent change is an **assignment**

<figure><img src="../assets/l02-17-1.png" alt="Three variables a, b and c with values 2, 3 and 5"><figcaption><p>Three variables a, b and c with values 2, 3 and 5</p></figcaption></figure>

```cpp
int a = 2, b = 3;  // declaration + initialisation
int c = a + b;
cout << "a+b=" << c << endl;
```

**Output:**

```text
a+b=5
```

### Ways of initialising

{% code title="Options in modern C++" %}
```cpp
int a;           // no value: dangerous!
int b = 5;       // classic notation
int c(5);        // notation with parentheses
int d{5};        // C++11: no loss of data
int e{};         // value 0
auto f = 2.5;    // the compiler chooses double
cout << b + c + d + e << " " << f;
```
{% endcode %}

**Output:**

```text
15 2.5
```

{% hint style="danger" %}
**Warning.** Reading an uninitialised local variable gives an unpredictable result. Always provide an initial value.
{% endhint %}

| Code | Result |
| --- | --- |
| `int x = 3.9;` | x becomes 3, data is silently lost |
| `int x{3.9};` | compilation error |

{% hint style="success" %}
**Modern approach.** `auto` saves typing, but the type is still fixed at compile time.
{% endhint %}

### Constants and variables

* A **variable** can take different values during execution
* A **constant** cannot be changed after it has been initialised
* `const` – does not change after it is created
* `constexpr` – is known already at compile time
* Names of constants make the code understandable: `VAT` instead of `0.2`

```cpp
const int daysInWeek = 7;
constexpr double VAT = 0.20;
double price = 50;
price = 60;            // allowed
double total = price * (1 + VAT);
cout << total << endl;
```

**Output:**

```text
72
```

{% code title="An attempt to change a constant" %}
```cpp
const int days = 7;
days = 8;     // compilation error
```
{% endcode %}

### Example: sum of two entered numbers

```cpp
#include <iostream>
using namespace std;

int main()
{
    int a = 0, b = 0;
    cout << "a = ";
    cin >> a;
    cout << "b = ";
    cin >> b;
    int sum = a + b;
    cout << "sum = " << sum << endl;
    return 0;
}
```

* `cout <<` prints, `cin >>` reads
* The program follows the scheme **input → processing → output**
* Test it with values for which you know the result

{% hint style="warning" %}
**Question.** What will happen if the user enters a word instead of a number? The answer is in Lecture 4.
{% endhint %}

### AI assistants as a helper

| Appropriate use | Inappropriate use |
| --- | --- |
| Explaining an error message | Submitting generated code as your own |
| A second example on the same topic | Copying without being able to explain every line |
| Questions for self-testing | Not trying yourself before asking |
| Reviewing a solution you have already written | Trusting without compiling and testing |

{% hint style="danger" %}
**Warning.** Language models generate plausible text and can be convincingly wrong. Checking is your responsibility.
{% endhint %}

* 48% of the developers surveyed trust AI when they can easily verify the result (Stack Overflow, 2026)
* Defending the course project requires understanding your own code

## Exercises

### Exercises for This Lecture

| No. | Problem | File | What is practised? |
| --- | --- | --- | --- |
| [01](../exercises/02-first-steps.md#upr-01) | Hello, world! | `01_hello.cpp` | program structure, compilation |
| [02](../exercises/02-first-steps.md#upr-02) | Sum of two integers | `02_sum.cpp` | variables, input and output |
| [03](../exercises/02-first-steps.md#upr-03) | Perimeter and area of a rectangle | `03_rectangle.cpp` | the scheme input → processing → output |

* First try on your own, then compare with the solution
* Read the comments and explain every line in your own words
* Modify the program: add a third number in exercise 02

## Knowledge Check

### Review Questions

1. What properties must an algorithm have?
2. Why is x = b / a not a complete solution of a·x = b?
3. What is the difference between a compiler and a linker?
4. What is the value of `int x;` inside `main`?
5. How do `int x = 3.9;` and `int x{3.9};` differ?
6. When would you choose `constexpr`?

<details>

<summary>Answers</summary>

1. Finiteness, definiteness, input/output, effectiveness, generality, correctness.
2. The case a = 0 is missing.
3. The compiler translates each file into machine code; the linker combines the object files and the libraries.
4. Indeterminate – the variable is not initialised.
5. The first truncates to 3, the second does not compile.
6. For a value known at compile time, such as a rate or a size.

</details>

### Independent Work and Discussion

**Independent work**

* Install an environment and run `hello.cpp`. Remove one semicolon and examine the error message.
* Draw a flowchart for the smallest of four numbers and trace it with input of your choice.
* Write a program for the area and perimeter of a rectangle (exercise 03).
* Save the programs in the repository from Lecture 1 with a separate commit for each one.

**Discussion questions**

* Why does the C++ language change every three years, while old programs still compile?
* Which is harder: finding an algorithm or writing it in C++?

## Summary

* **Algorithm** – A finite, unambiguous sequence of steps that is correct for every valid input.
* **Flowchart** – Oval, parallelogram, rectangle, diamond and arrows.
* **Program** – Code → preprocessor → compiler → linker → executable file.
* **Variables** – Declared with a type and initialised immediately; constants are protected with `const` and `constexpr`.

{% hint style="info" %}
**Next.** Lecture 3 – data types, calculations and linear algorithms.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. Stroustrup, B. Thriving in a crowded and changing world: C++ 2006–2020. Proc. ACM Program. Lang. 4 (HOPL), 2020. https://doi.org/10.1145/3386320
3. Stroustrup, B. A history of C++: 1979–1991. History of Programming Languages II, ACM, 1996, 699–769. https://doi.org/10.1145/234286.1057836
4. Ritchie, D. The development of the C language. ACM SIGPLAN Notices 28(3), 1993, 201–208. https://doi.org/10.1145/155360.155580
5. Böhm, C., Jacopini, G. Flow diagrams, Turing machines and languages with only two formation rules. Comm. ACM 9(5), 1966, 366–371. https://doi.org/10.1145/355592.365646
6. Wing, J. Computational thinking. Comm. ACM 49(3), 2006, 33–35. https://doi.org/10.1145/1118178.1118215
7. GNU Project. GCC 16 Release Series: Changes, New Features, and Fixes. https://gcc.gnu.org/gcc-16/changes.html
8. Microsoft. C/C++ for Visual Studio Code. https://code.visualstudio.com/docs/languages/cpp
9. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
10. Stack Overflow. 2026 Developer Survey: AI. https://survey.stackoverflow.co/2026/ai
