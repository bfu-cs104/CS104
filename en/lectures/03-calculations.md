---
description: >-
  A program reads numbers, calculates with them and prints the result. The data type determines how precise it is.
layout:
  width: wide
---

# Calculations

## Learning Objectives

* Know the basic numeric types and their limitations
* Evaluate expressions and read and print data
* Compose linear algorithms

After this chapter, the reader:

* chooses a suitable numeric type for the problem
* explains the difference between integer and floating-point division
* extracts the digits of a number with `/` and `%`
* uses the functions from `<cmath>`
* detects overflow and rounding errors
* composes a program following the scheme input – processing – output

{% hint style="info" %}
**Prerequisites.** Lecture 2 – variables, constants, first program.
{% endhint %}

## Data Types

### Integers and floating-point numbers

| Type | Bytes\* | Approximate range | Use |
| --- | :---: | --- | --- |
| `int` | 4 | −2,147,483,648 … 2,147,483,647 | Integers by default |
| `long long` | 8 | ±9.2 · 10¹⁸ | Large integers, factorials |
| `unsigned int` | 4 | 0 … 4,294,967,295 | Bitwise operations |
| `float` | 4 | 1.2·10⁻³⁸ … 3.4·10³⁸, about 7 digits | Graphics, neural networks |
| `double` | 8 | 2.2·10⁻³⁰⁸ … 1.8·10³⁰⁸, about 15 digits | Real numbers by default |
| `char` | 1 | one byte, for example `'A'` | Characters |
| `bool` | 1 | `true` / `false` | Logical values |

{% hint style="info" %}
**\* The size depends on the platform.** The standard guarantees only minimum sizes. The values are for the usual 64-bit systems. `long` is 4 bytes on Windows and 8 on Linux; that is why we use `long long`.
{% endhint %}

### Checking sizes and limits

```cpp
#include <iostream>
#include <limits>
#include <cstdint>
using namespace std;
int main()
{
    cout << sizeof(int) << " "
         << sizeof(long long) << " "
         << sizeof(double) << endl;
    cout << numeric_limits<int>::max() << endl;
    cout << numeric_limits<double>::digits10 << endl;
    int32_t a = 5;     // always exactly 32 bits
    cout << sizeof(a) << endl;
}
```

**Output:**

```text
4 8 8
2147483647
15
4
```

* `sizeof` returns the size in bytes
* `numeric_limits` gives the limits of the type
* `int32_t`, `int64_t` from `<cstdint>` have an exact fixed size

{% hint style="success" %}
**Good practice.** When the size matters – a file format, a network protocol, hardware – use the fixed-size types.
{% endhint %}

### Overflow

* If the result does not fit in the type, an **overflow** occurs
* For `int` the behaviour is **undefined**: the program may produce any result
* For `unsigned` the result is taken modulo 2ⁿ

<figure><img src="../assets/l03-05-1.png" alt="Overflow after the maximum value of int"><figcaption><p>Overflow after the maximum value of int</p></figcaption></figure>

{% code title="1LL converts the expression to long long before the multiplication" %}
```cpp
int a = 50000;
long long product = 1LL * a * a;   // correct
cout << product << endl;

unsigned int u = 0;
u = u - 1;                 // it "wraps around"
cout << u << endl;
```
{% endcode %}

**Output:**

```text
2500000000
4294967295
```

{% hint style="info" %}
**A real case.** During the first flight of Ariane 5 (1996), an overflow when converting a number to a 16-bit type led to the loss of the rocket.
{% endhint %}

a \* a without 1LL would overflow int, even if the result is stored in a long long, because the expression is evaluated as int. Ariane 5 Flight 501: report of the inquiry board, 1996.

### Why 0.1 + 0.2 is not exactly 0.3

```cpp
double x = 0.1 + 0.2;
cout << (x == 0.3) << endl;
cout << setprecision(17) << x << endl;
// correct comparison: with a tolerance
cout << (fabs(x - 0.3) < 1e-9) << endl;
```

**Output:**

```text
0
0.30000000000000004
1
```

* Numbers are stored in **binary** form according to the IEEE 754 standard
* 0.1 has no finite binary representation, just as 1/3 has no finite decimal one
* Every operation introduces a small rounding error

{% hint style="success" %}
**Good practice.** Do not compare `double` with `==`. Keep amounts of money as **whole cents**.
{% endhint %}

Goldberg (1991) is the classic source on the topic. setprecision is from \<iomanip>.

## Input and Output

### Console input and output

* `<iostream>` contains the input and output streams
* `cout <<` sends data to the screen, from left to right
* `cin >>` reads data from the keyboard and skips whitespace
* `endl` moves to a new line and flushes the buffer; `'\n'` only moves to a new line

<figure><img src="../assets/l03-07-1.png" alt="Order of output and input with cout and cin"><figcaption><p>Order of output and input with cout and cin</p></figcaption></figure>

{% code title="With input 2 3" %}
```cpp
int a = 0, b = 0;
cin >> a >> b;
cout << "a+b=" << a + b << endl;
```
{% endcode %}

**Output:**

```text
a+b=5
```

### Formatting the output

{% code title="Classic: manipulators" %}
```cpp
#include <iostream>
#include <iomanip>
using namespace std;
int main()
{
    double p = 12.5;
    cout << fixed << setprecision(2);
    cout << p << endl;
    cout << setw(8) << p << endl;
}
```
{% endcode %}

**Output:**

```text
12.50
   12.50
```

{% code title="Modern: std::println (C++23)" %}
```cpp
#include <print>
using namespace std;
int main()
{
    double p = 12.5;
    println("{:.2f}", p);
    println("{:8.2f}", p);
    println("{} + {} = {}", 2, 3, 2 + 3);
}
```
{% endcode %}

**Output:**

```text
12.50
   12.50
2 + 3 = 5
```

{% hint style="success" %}
**Modern approach.** `std::println` checks the format already at compile time and supports Unicode. It requires GCC 14+, Clang with libc++ 18+ or Visual Studio 2022 17.7+. For older versions: `std::format` from C++20.
{% endhint %}

The minimum versions are taken from the support tables in cppreference.

## Operations

### Mathematical operations

| Operation | Description | With A = 7, B = 2 |
| --- | --- | --- |
| `A + B` | Addition | `9` |
| `A - B` | Subtraction | `5` |
| `A * B` | Multiplication | `14` |
| `A / B` | Division | `3` |
| `A % B` | Remainder of integer division | `1` |

**Operator precedence:**

* First the parentheses `( )`
* Then `*` `/` `%`
* Finally `+` `-`
* With equal precedence – from left to right

{% hint style="success" %}
**Good practice.** When in doubt, use parentheses: `(a + b) / 2` is not the same as `a + b / 2`.
{% endhint %}

### Integer division

```cpp
cout << 7 / 2 << endl;       // integer part
cout << 7 % 2 << endl;       // remainder
cout << 7.0 / 2 << endl;     // floating-point division
int a = 7, b = 2;
cout << static_cast<double>(a) / b << endl;
cout << -7 / 2 << " " << -7 % 2 << endl;
```

**Output:**

```text
3
1
3.5
3.5
-3 -1
```

* If **both** operands are integers, the result is an integer: the fractional part is cut off
* If at least one is a floating-point number, the division is floating-point
* `static_cast<double>(a)` converts explicitly
* `%` works only with integers

{% hint style="danger" %}
**Warning.** Dividing an integer by zero crashes the program. Check the divisor in advance.
{% endhint %}

In C++ (since C++11) division rounds towards zero and the sign of the remainder follows the dividend: (a/b)\*b + a%b == a.

### Extracting the digits of a number

<figure><img src="../assets/l03-11-1.png" alt="The number 123 is split into the digits 1, 2 and 3"><figcaption><p>The number 123 is split into the digits 1, 2 and 3</p></figcaption></figure>

* `% 10` gives the last digit
* `/ 10` removes the last digit

```cpp
int A = 123;
int a1 = A / 100 % 10;    // 1
int a2 = A / 10 % 10;     // 2
int a3 = A % 10;          // 3

cout << a1 + a2 + a3 << endl;         // sum
cout << a1 * a2 * a3 << endl;         // product
cout << a3 * 100 + a2 * 10 + a1;      // reversed
```

**Output:**

```text
6
6
321
```

The same technique is used in exercises 06–09 and in Test 1, problem A.

### Increment and decrement

| Increment | Decrement |
| :---: | :---: |
| `x = x + 1` | `y = y - 1` |
| `x += 1` | `y -= 1` |
| `x++` | `y--` |
| `++x` | `--y` |

* The compound assignment operators are `+=` `-=` `*=` `/=` `%=`

{% code title="Postfix and prefix notation" %}
```cpp
int x = 5;
int a = x++;   // first takes 5, then increments
int b = ++x;   // first increments, then takes 7
cout << a << " " << b << " " << x << endl;
```
{% endcode %}

**Output:**

```text
5 7 7
```

{% hint style="danger" %}
**Warning.** Do not change the same variable twice in one expression: `i = i++ + ++i` is unreadable and hides undefined behaviour in older standards.
{% endhint %}

### Mathematical functions

| Function | Explanation | Example |
| --- | --- | --- |
| `sqrt(x)` | Square root | `sqrt(16) → 4` |
| `pow(x, n)` | x to the power of n; the result is a floating-point number | `pow(2, 10) → 1024` |
| `abs(x)` | Absolute value; `std::abs` also works for floating-point numbers | `abs(-3.5) → 3.5` |
| `round, floor, ceil` | Rounding; down; up | `floor(2.7) → 2` |
| `sin(x), cos(x), tan(x)` | Trigonometry; the angle is in **radians** | `cos(0) → 1` |
| `exp(x), log(x), log10(x)` | eˣ, natural and decimal logarithm | `log10(1000) → 3` |
| `hypot(x, y)` | √(x² + y²) without unnecessary overflow | `hypot(3, 4) → 5` |

```cpp
#include <cmath>
#include <numbers>                          // C++20
double rad = 30 * std::numbers::pi / 180;   // degrees to radians
```

fabs is the C variant for floating-point numbers; in C++ std::abs is overloaded for all numeric types. Full list: cppreference.com, section Numerics.

## Linear Algorithms

### Linear algorithm

{% columns %}
{% column width="50%" %}
{% hint style="info" %}
**Definition.** In a linear algorithm the sequence of actions is the same for all input data. Every step has only one predecessor and one successor.
{% endhint %}

* Most linear programs follow the same scheme: **input → processing → output**
* The order matters: a value must be calculated before it is used

{% hint style="warning" %}
**Question.** Problem: print a given time in minutes as hours and minutes. Which operations are needed?
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l03-14-1.png" alt="Flowchart for converting minutes to hours"><figcaption><p>Flowchart for converting minutes to hours</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### Example: circumference and area of a circle

{% code title="With input 3" %}
```cpp
#include <iostream>
#include <iomanip>
#include <numbers>
using namespace std;

int main()
{
    double r = 0;
    cin >> r;
    double c = 2 * numbers::pi * r;
    double s = numbers::pi * r * r;
    cout << fixed << setprecision(2)
         << "C = " << c << endl
         << "S = " << s << endl;
}
```
{% endcode %}

**Output:**

```text
C = 18.85
S = 28.27
```

* The **circumference** is C = 2πr
* The **area** of the circle is S = πr²
* `numbers::pi` is more precise than 3.14 and does not have to be memorised

{% hint style="success" %}
**Good practice.** Check the result with a rough estimate: 3 · 9 ≈ 27, so 28.27 is plausible.
{% endhint %}

### Case study: a cash register giving change

* A cash register must give change with the **smallest number** of euro coins and banknotes
* The amount is entered in euro cents, so that there is no rounding error
* Idea: how many times the largest denomination fits in the amount (`/`) and what remains (`%`)

{% hint style="warning" %}
**Question.** How would the answer change if the amount were a `double`?
{% endhint %}

{% code title="With input 573" %}
```cpp
int cents = 0;
cin >> cents;
int e2 = cents / 200;  cents %= 200;
int e1 = cents / 100;  cents %= 100;
int c50 = cents / 50;  cents %= 50;
int c20 = cents / 20;  cents %= 20;
cout << e2 << " x 2 EUR, "
     << e1 << " x 1 EUR, "
     << c50 << " x 50 c, "
     << c20 << " x 20 c, ostatak "
     << cents << " c" << endl;
```
{% endcode %}

**Output:**

```text
2 x 2 EUR, 1 x 1 EUR, 1 x 50 c, 1 x 20 c, ostatak 3 c
```

The greedy algorithm is optimal for euro coins (ostatak means “remainder” in Bulgarian). Since 1 January 2026 Bulgaria has used the euro – the amount in exercise 05 “Pocket money” is also in euros.

## Exercises

### Exercises for This Lecture

| No. | Problem | File | What is practised? |
| --- | --- | --- | --- |
| [04](../exercises/03-calculations.md#upr-04) | Circumference, area of a circle and volume of a sphere | `04_circle.cpp` | floating-point numbers, formulas |
| [05](../exercises/03-calculations.md#upr-05) | Pocket money | `05_pocket_money.cpp` | weighted sum, `float` |
| [06](../exercises/03-calculations.md#upr-06) | The digits of a three-digit number | `06_reverse_number.cpp` | `/` and `%` |
| [07](../exercises/03-calculations.md#upr-07) | Sum and product of four digits | `07_sumpro.cpp` | `/` and `%` |
| [08](../exercises/03-calculations.md#upr-08) | Sum of the digits in odd positions | `08_oddsum.cpp` | numbering positions |
| [09](../exercises/03-calculations.md#upr-09) | Product of the digits in even positions | `09_evenpro.cpp` | numbering positions |
| [10](../exercises/03-calculations.md#upr-10) | Quadratic equation | `10_sqeq.cpp` | `<cmath>`: `pow`, `sqrt` |

{% hint style="warning" %}
**Question.** Why does the volume of the sphere in file 04 start with `4.0 / 3` and not with `4 / 3`? What is the amount in file 05 with one coin of each kind?
{% endhint %}

<details>

<summary>Answer</summary>

4 / 3 is integer division and gives 1, so the volume would be smaller. The if check in file 10 is covered in Lecture 4. In file 05 one coin of each kind gives 3.88 euros (8 coins).

</details>

## Knowledge Check

### Review Questions

1. What is `7 / 2` and what is `7 / 2.0`?
2. How do you obtain the second-to-last digit of `n`?
3. Why is `int` unsuitable for 20! ?
4. What does `int x = 5; cout << x++ << x;` print according to the standard from C++17 onwards?
5. Why is `0.1 + 0.2 == 0.3` false?
6. In what units does `sin` expect the angle?

<details>

<summary>Answers</summary>

1. 3 and 3.5.
2. n / 10 % 10.
3. 20! is about 2.4·10¹⁸ – it does not fit in 32 bits, but it fits in long long.
4. 56 – since C++17 the order with \<\< is defined from left to right.
5. 0.1 and 0.2 have no exact binary representation.
6. Radians.

</details>

### Independent Work and Discussion

**Independent work**

* Read a four-digit number and print the sum and the product of its digits (exercise 07).
* Read the three sides of a triangle and calculate its area using Heron's formula.
* Convert seconds to days, hours, minutes and seconds.
* Calculate compound interest over n years using `pow`. Compare the result with `float` and `double`.

**Discussion questions**

* Why does banking software avoid `double` for amounts?
* When is it justified to use `float`, given that `double` is more precise?

## Summary

* **Types** – `int` and `double` by default, `long long` for large values.
* **Pitfalls** – Integer division, overflow, comparing floating-point numbers with `==`.
* **Tools** – `/` and `%` for digits and unit conversion; `<cmath>` and `<numbers>`.
* **Scheme** – Input → processing → output is the basis of every linear algorithm.

{% hint style="info" %}
**Next.** Lecture 4 – the program makes decisions with conditional statements.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. IEEE Std 754-2019. IEEE Standard for Floating-Point Arithmetic. https://doi.org/10.1109/IEEESTD.2019.8766229
3. Goldberg, D. What every computer scientist should know about floating-point arithmetic. ACM Computing Surveys 23(1), 1991, 5–48. https://doi.org/10.1145/103162.103163
4. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
5. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
6. Deitel, P., Deitel, H. C++ How to Program, 10th ed. Pearson, 2017.
