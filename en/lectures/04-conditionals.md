---
description: >-
  A conditional lets the program choose. Depending on a condition, it performs one action or another.
layout:
  width: wide
---

# Conditionals

## Learning Objectives

* Compose algorithms whose course depends on a condition
* Formulate precise logical expressions

After this chapter, the reader:

* lists the comparison operators and the logical operators
* explains the order of execution with `if`, `if–else` and `switch`
* writes an interval and a compound condition in C++
* detects errors such as `=` instead of `==` and a missed case
* chooses between `if–else`, `switch` and the conditional operator
* composes a program that validates its input

{% hint style="info" %}
**Prerequisites.** Lecture 3 – expressions, input and output.
{% endhint %}

## The Conditional Statement

### Branching algorithms

* A program often has to choose between several options
* The choice depends on a **condition** that is either true (`true`) or false (`false`)
* A branching algorithm contains commands that determine which action is carried out next
* Such conditions are called **logical**

* **Cash machine** – Is the balance sufficient?
* **Thermostat** – Is it below the set temperature?
* **System login** – Does the password match?
* **Grade** – Have at least 100 points been collected?

### The if statement

{% columns %}
{% column width="50%" %}
{% hint style="info" %}
**Syntax.** `if (condition) statement;` The statement is executed only if the condition is true.
{% endhint %}

{% code title="The largest of three numbers, input 4 9 7" %}
```cpp
int a = 0, b = 0, c = 0;
cout << "Enter a, b, c: ";
cin >> a >> b >> c;

int m = a;
if (b > m) m = b;
if (c > m) m = c;

cout << "max = " << m << endl;
```
{% endcode %}

**Output:**

```text
Enter a, b, c: max = 9
```
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l04-04-1.png" alt="Flowchart of if: the action is carried out only when the condition is true"><figcaption><p>Flowchart of if: the action is carried out only when the condition is true</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

We call the variable m because max is also the name of a standard function. Another option: max({a, b, c}) from \<algorithm>.

### Extended syntax: if – else

{% columns %}
{% column width="50%" %}
{% code title="Comparing two numbers, input 5 5" %}
```cpp
int a = 0, b = 0;
cin >> a >> b;
if (a > b)
{
    cout << "A > B" << endl;
}
else if (a < b)
{
    cout << "A < B" << endl;
}
else
{
    cout << "A = B" << endl;
}
```
{% endcode %}

**Output:**

```text
A = B
```
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l04-05-1.png" alt="Flowchart of if-else with two mutually exclusive actions"><figcaption><p>Flowchart of if-else with two mutually exclusive actions</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

{% hint style="danger" %}
**Warning.** If we omit the third case, the program will claim that 5 \< 5. Equality is handled separately.
{% endhint %}

### The if – else if – else chain

{% code title="Grade by the course point system, input 216" %}
```cpp
int points = 0;
cin >> points;
if (points < 0 || points > 300)
    cout << "Invalid input";
else if (points >= 251) cout << "6";
else if (points >= 201) cout << "5";
else if (points >= 151) cout << "4";
else if (points >= 100) cout << "3";
else                    cout << "2";
```
{% endcode %}

**Output:**

```text
5
```

* The checks are carried out from top to bottom until the **first** true condition
* The remaining branches are skipped
* That is why `points >= 201` does not need `&& points < 251`

{% hint style="danger" %}
**Warning.** The reverse order (`>= 100` at the top) would give everyone who passed a grade of 3.
{% endhint %}

{% hint style="success" %}
**Good practice.** First reject invalid input, then handle the normal cases.
{% endhint %}

The points follow the CS104 syllabus and the Bulgarian grading scale: 100–150 satisfactory (3), 151–200 good (4), 201–250 very good (5), 251–300 excellent (6).

## Conditions

### Comparison operators

| Operator | Meaning | Example | Result |
| --- | --- | --- | --- |
| `>` | greater than | `5 > 3` | `true` |
| `>=` | greater than or equal | `5 >= 5` | `true` |
| `<` | less than | `5 < 3` | `false` |
| `<=` | less than or equal | `3 <= 5` | `true` |
| `==` | equal | `5 == 3` | `false` |
| `!=` | not equal | `5 != 3` | `true` |

* **Numbers** are compared according to the rules of mathematics
* **Strings** of type `string` are compared lexicographically: `"Ana" < "Boris"`
* In lexicographic order `"10" < "9"`, because the character 1 comes before 9

{% hint style="danger" %}
**Warning.** `if (x = 5)` assigns 5 and is always true. The comparison is `if (x == 5)`. The `-Wall` warnings detect this mistake.
{% endhint %}

### Logical operators

| Operation | C++ | True when |
| --- | --- | --- |
| NOT | `!A` | A is false |
| AND | `A && B` | both are true |
| OR | `A \|\| B` | at least one is true |
| Exclusive OR (XOR) | `A != B` | exactly one is true |

{% hint style="danger" %}
**Warning.** `^` in C++ is **bitwise** XOR. For values of type `bool`, use `A != B`.
{% endhint %}

| A | B | !A | A && B | A \|\| B | A != B |
| :---: | :---: | :---: | :---: | :---: | :---: |
| `0` | `0` | `1` | `0` | `0` | `0` |
| `0` | `1` | `1` | `0` | `1` | `1` |
| `1` | `0` | `0` | `0` | `1` | `1` |
| `1` | `1` | `0` | `1` | `1` | `0` |

{% hint style="info" %}
**Short-circuit evaluation.** In `A && B` the right-hand part is not evaluated if A is false. That is why `b != 0 && a / b > 2` is safe.
{% endhint %}

### Intervals on the number line

<figure><img src="../assets/l04-09-1.png" alt="Two conditions on a number line: outside and inside the interval from 2 to 5" width="560"><figcaption><p>Two conditions on a number line: outside and inside the interval from 2 to 5</p></figcaption></figure>

| Mathematical notation | C++ |
| --- | --- |
| 2 \< A \< 5 | `A > 2 && A < 5` |
| A ∈ [2; 5] | `A >= 2 && A <= 5` |
| A ∉ [2; 5] | `A < 2 \|\| A > 5` |
| A is even | `A % 2 == 0` |
| A is divisible by 3 and by 5 | `A % 3 == 0 && A % 5 == 0` |

{% hint style="danger" %}
**Warning.** `if (2 < A < 5)` compiles, but is always true: `2 < A` gives 0 or 1, which is less than 5.
{% endhint %}

{% hint style="info" %}
**De Morgan's laws.** !(A && B) = !A || !B and !(A || B) = !A && !B – useful when negating conditions.
{% endhint %}

### The conditional operator ?:

{% hint style="info" %}
**Syntax.** `condition ? expression1 : expression2` – if the condition is true, the result is expression1, otherwise expression2.
{% endhint %}

* The shortest form of a branching algorithm
* Unlike `if`, it is an **expression** and has a value
* It is suitable for a short choice between two values

```cpp
int a = 4, b = 9;
int m = (a > b) ? a : b;
cout << m << endl;

int n = 7;
cout << (n % 2 == 0 ? "even" : "odd") << endl;
```

**Output:**

```text
9
odd
```

{% hint style="success" %}
**Good practice.** Nested conditional operators are hard to read. With more than two options, use `if – else if`.
{% endhint %}

## Complex Branching

### Nested checks: a·x + b > 0

<figure><img src="../assets/l04-11-1.png" alt="Decision tree for the inequality a·x + b > 0"><figcaption><p>Decision tree for the inequality a·x + b > 0</p></figcaption></figure>

{% hint style="danger" %}
**Boundary case.** When a = 0 there is no solution if **b ≤ 0**, not only if b \< 0.
{% endhint %}

{% code title="Input -2 3" %}
```cpp
double a = 0, b = 0;
cin >> a >> b;
if (a == 0)
{
    if (b > 0) cout << "All x";
    else       cout << "No solution";
}
else
{
    if (a > 0) cout << "x > " << -b / a;
    else       cout << "x < " << -b / a;
}
```
{% endcode %}

**Output:**

```text
x < 1.5
```

### The switch statement

{% code title="Selection by an integer value, input 7" %}
```cpp
int day = 0;
cin >> day;
switch (day)
{
    case 1:  cout << "Monday";  break;
    case 2:  cout << "Tuesday"; break;
    case 6:
    case 7:  cout << "Weekend"; break;
    default: cout << "Other / invalid";
}
```
{% endcode %}

**Output:**

```text
Weekend
```

* Compares an **integer** value, a character or an `enum` with a set of constants
* `break` ends the block; without it execution continues into the next `case`
* `default` handles all other values

| Use | When |
| --- | --- |
| `if – else` | there are intervals, floating-point numbers, strings |
| `switch` | there are many specific integer values |
| `?:` | you are choosing one of two values |

### Input validation

{% code title="Input abc" %}
```cpp
int age = 0;
if (!(cin >> age))
{
    cout << "Not a number" << endl;
}
else if (age < 0 || age > 130)
{
    cout << "Out of range" << endl;
}
else
{
    cout << "OK: " << age << endl;
}
```
{% endcode %}

**Output:**

```text
Not a number
```

* `cin >> age` becomes “false” if what was entered is not a number
* Two questions are checked: **is it a number** and **is it acceptable**

{% hint style="danger" %}
**Cybersecurity.** Missing input validation is weakness CWE-20 and ranks 11th in the CWE Top 25 for 2026. Security starts with a single `if`.
{% endhint %}

{% hint style="success" %}
**Good practice.** Never assume that the user will enter what you expect.
{% endhint %}

### Case study: leap year

* A year is a leap year if it is divisible by 4
* but not if it is divisible by 100
* unless it is divisible by 400

| Year | Expected result | What it checks |
| --- | --- | --- |
| 2024 | leap | divisible by 4 |
| 2026 | no | not divisible by 4 |
| 1900 | no | divisible by 100 |
| 2000 | leap | divisible by 400 |

{% code title="Input 1900" %}
```cpp
int y = 0;
cin >> y;
bool leap = (y % 4 == 0 && y % 100 != 0)
            || y % 400 == 0;
cout << (leap ? "leap" : "not leap") << endl;
```
{% endcode %}

**Output:**

```text
not leap
```

{% hint style="success" %}
**Tests for every branch.** The table contains one test for each rule. Such data is prepared **before** the code is written.
{% endhint %}

## Exercises

### Exercises for This Lecture

| No. | Problem | File | What is practised? |
| --- | --- | --- | --- |
| [11](../exercises/04-conditionals.md#upr-11) | Quadratic equation: three cases | `11_sqeq2.cpp` | checking the discriminant |
| [12](../exercises/04-conditionals.md#upr-12) | Personal finances | `12_finances.cpp` | `switch` and a menu |
| [13](../exercises/04-conditionals.md#upr-13) | Tax due for 2016 | `13_nap_2016.cpp` | a chain with thresholds |
| [14](../exercises/05-complex-conditionals.md#upr-14) | Minimum and maximum of three numbers | `14_minmax_of_33.cpp` | consecutive checks |
| [15](../exercises/05-complex-conditionals.md#upr-15) | Perimeter and area of a chosen shape | `15_sp.cpp` | choosing from a menu |
| [16](../exercises/05-complex-conditionals.md#upr-16) | Do two circles have common points? | `16_circle_intercept_v1.cpp` | distance and comparison |
| [17](../exercises/05-complex-conditionals.md#upr-17) | Intersection points of two circles | `17_circle_intercept_v2.cpp` | formulas, boundary cases |

{% hint style="warning" %}
**Question.** What would happen in file 12 without `default` when option 9 is chosen? Why is it not enough in file 16 to compare the distance only with the sum of the radii?
{% endhint %}

<details>

<summary>Answer</summary>

Without default the variable total stays 0 and the program prints a wrong total of 0 and a negative profit instead of a message about an invalid choice. In file 16 one circle may lie inside the other (d \< |r1 − r2|) – then there are no common points, even though d \< r1 + r2. In file 11, when d = 0 we divide by 2.0 to obtain −0.5 for input 4 4 1.

</details>

## Knowledge Check

### Review Questions

1. What does `if (x = 0) cout << "A"; else cout << "B";` print?
2. Write the condition “A is a two-digit number”.
3. Why does `b != 0 && a / b > 1` not divide by zero?
4. What is the negation of `x > 0 && y > 0`?
5. What happens if `break` is missing in a `switch`?
6. How many tests are needed for a chain with five branches?

<details>

<summary>Answers</summary>

1. B – 0 is assigned, which is false.
2. A >= 10 && A \<= 99 (and symmetrically for negative numbers).
3. Because of short-circuit evaluation.
4. x \<= 0 || y \<= 0.
5. Execution continues into the next case.
6. At least five – one for each branch – plus the boundary values.

</details>

### Independent Work and Discussion

**Independent work**

* Solve a quadratic equation with all the cases, including a = 0 (exercises 10 and 11).
* Determine whether three line segments can form a triangle and what kind it is.
* Calculate the tax due from a table with thresholds (exercise 13) and write tests for every boundary.
* Write a calculator with `switch` for `+ - * /` that refuses to divide by zero.

**Discussion questions**

* When is a long `if – else if` chain a sign that the solution should be changed?
* Who is responsible if a program accepts invalid data?

## Summary

* **if / else** – Exactly one branch is executed; the order of the checks matters.
* **Conditions** – `==` for comparison, `&&` and `||` for compound conditions.
* **switch and ?:** – For specific values and for a short choice between two.
* **Boundaries** – Equality, zero and invalid input are checked explicitly.

{% hint style="info" %}
**Next.** Lecture 5 – loops: how checks control repetition.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
3. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
4. MITRE. 2026 CWE Top 25 Most Dangerous Software Weaknesses. https://cwe.mitre.org/top25/
5. Böhm, C., Jacopini, G. Flow diagrams, Turing machines and languages with only two formation rules. Comm. ACM 9(5), 1966, 366–371. https://doi.org/10.1145/355592.365646
6. Deitel, P., Deitel, H. C++ How to Program, 10th ed. Pearson, 2017.
