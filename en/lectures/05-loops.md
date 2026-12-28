---
description: >-
  A loop performs the same action many times. With it, a short program does a lot of work.
layout:
  width: wide
---

# Loops

## Learning Objectives

* Compose algorithms that repeat actions
* Choose the right loop for a given problem

After this chapter, the reader:

* explains the concepts of iteration, loop body and infinite loop
* writes `for`, `while` and `do–while` and converts one into another
* traces a loop with a table of values
* detects an off-by-one error and an infinite loop
* compares the number of iterations of two algorithms
* composes a program with nested loops

{% hint style="info" %}
**Prerequisites.** Lecture 4 – logical expressions and checks.
{% endhint %}

## Core Concepts

### Loop algorithms

* An algorithm in which a sequence of actions is repeated many times is called a **loop** algorithm
* The block that is described once and executed many times is the **loop body**
* Each execution of the body is an **iteration**
* A loop that never reaches its exit condition is **infinite**, and the program is said to **hang**

{% hint style="warning" %}
**Question.** How would you print the numbers from 1 to 100 without a loop? And from 1 to 1,000,000?
{% endhint %}

* **Start** – The initial value of the counter
* **Condition** – How long to repeat
* **Body** – What is repeated
* **Change** – What brings the end closer

The four elements are a checklist: if one of them is missing, the loop is most probably wrong.

## Counter-Controlled Loop

### The for loop: order of execution

{% columns %}
{% column width="50%" %}
{% code title="Syntax" %}
```cpp
for (initialisation; condition; update)
{
    body
}
```
{% endcode %}

1. The initialisation is executed once
2. The condition is checked; if it is false, the loop ends
3. The body is executed
4. The update is executed, and then step 2 again

{% hint style="info" %}
**When.** It is used when the number of repetitions is **known in advance**.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l05-04-1.png" alt="Flowchart of for: initialisation, condition, body, update"><figcaption><p>Flowchart of for: initialisation, condition, body, update</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### The for loop: the numbers from 1 to n

{% code title="Input 10" %}
```cpp
int n = 0;
cin >> n;
for (int k = 1; k <= n; k++)
{
    cout << k << " ";
}
```
{% endcode %}

**Output:**

```text
1 2 3 4 5 6 7 8 9 10
```

{% hint style="danger" %}
**Warning.** With `k < n` the last number is missing. This is an **off-by-one error** – one of the most common mistakes with loops.
{% endhint %}

| Iteration | k | k \<= 3 ? | Prints |
| :---: | :---: | :---: | :---: |
| 1 | 1 | yes | 1 |
| 2 | 2 | yes | 2 |
| 3 | 3 | yes | 3 |
| end | 4 | no | – |

* The variable `k` exists only inside the loop
* The update can also be `k += 2`, `k--`, `k *= 2`

### Accumulation: sum, count, product

{% code title="Input 10" %}
```cpp
int n = 0;
cin >> n;
long long sum = 0;   // identity element of +
long long pro = 1;   // identity element of *
int cnt = 0;
for (int k = 1; k <= n; k++)
{
    sum += k;
    pro *= k;
    if (k % 3 == 0) cnt++;
}
cout << sum << " " << pro << " " << cnt;
```
{% endcode %}

**Output:**

```text
55 3628800 3
```

* The accumulating variable is initialised **before** the loop
* For a sum the initial value is 0, for a product – 1
* As a check: 1 + 2 + … + n = n(n + 1) / 2

{% hint style="danger" %}
**Warning.** The factorial grows very fast: 13! no longer fits in `int`, and 21! – in `long long`.
{% endhint %}

{% hint style="warning" %}
**Question.** What will happen if `sum = 0` is inside the loop?
{% endhint %}

## Condition-Controlled Loops

### The while loop: pre-condition

{% columns %}
{% column width="50%" %}
{% hint style="info" %}
**Feature.** The condition is checked **before** the body. If it is false at the start, the body is not executed even once.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l05-07-1.png" alt="Flowchart of while: the check comes before the body"><figcaption><p>Flowchart of while: the check comes before the body</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

{% code title="Count and sum of the digits, input 2026" %}
```cpp
int n = 0;
cin >> n;
int digits = 0, sum = 0;
while (n > 0)
{
    sum += n % 10;
    digits++;
    n /= 10;
}
cout << digits << " " << sum;
```
{% endcode %}

**Output:**

```text
4 10
```

* It is used when the number of repetitions is **not known** in advance

### Example: factorial with while

```cpp
int n = 5, k = 1;
long long pro = 1;
while (k <= n)
{
    pro = pro * k;
    k++;
}
cout << n << "! = " << pro;
```

**Output:**

```text
5! = 120
```

{% hint style="danger" %}
**Warning.** If `k++` is missing, the condition stays true forever and the program hangs. In the terminal it is stopped with `Ctrl + C`.
{% endhint %}

| Step | k | k \<= 5 | pro after the step |
| :---: | :---: | :---: | :---: |
| 1 | 1 | yes | 1 |
| 2 | 2 | yes | 2 |
| 3 | 3 | yes | 6 |
| 4 | 4 | yes | 24 |
| 5 | 5 | yes | 120 |
| exit | 6 | no | 120 |

### The do – while loop: post-condition

{% columns %}
{% column width="50%" %}
{% hint style="info" %}
**Feature.** The condition is checked **after** the body, so the body is executed at least once.
{% endhint %}

{% code title="Asking again until the input is valid; input 9 0 5" %}
```cpp
int grade = 0;
do
{
    cout << "Grade (2-6): ";
    cin >> grade;
}
while (grade < 2 || grade > 6);   // semicolon!
cout << "Accepted: " << grade;
```
{% endcode %}

**Output:**

```text
Grade (2-6): Grade (2-6): Grade (2-6): Accepted: 5
```

* Typical uses: input validation, menus, games
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l05-09-1.png" alt="Flowchart of do-while: the check comes after the body"><figcaption><p>Flowchart of do-while: the check comes after the body</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### Which loop should we choose?

|   | for | while | do – while |
| --- | --- | --- | --- |
| Check | before the body | before the body | after the body |
| Minimum number of iterations | 0 | 0 | 1 |
| Suitable when | the count is known | a condition holds, with an unknown count | the body must be executed at least once |
| Typical example | traversing an array | digits of a number, reading to the end | menu, input validation |

```cpp
for (int k = 1; k <= 3; k++) cout << k;            // all three versions
int i = 1;  while (i <= 3) { cout << i; i++; }     // give one and
int j = 1;  do { cout << j; j++; } while (j <= 3); // the same result
```

**Output:**

```text
123123123
```

### Reading an unknown number of values

{% code title="Input 4 5 6 5 and end of input" %}
```cpp
double x = 0, sum = 0;
int count = 0;
while (cin >> x)
{
    sum += x;
    count++;
}
if (count > 0)
    cout << "avg = " << sum / count;
else
    cout << "no data";
```
{% endcode %}

**Output:**

```text
avg = 5
```

* `cin >> x` is true as long as reading succeeds
* The end of the input is signalled with `Ctrl + Z` on Windows and `Ctrl + D` on Linux and macOS
* The same loop also reads a file – Lecture 9

{% hint style="success" %}
**Good practice.** Before dividing we check `count > 0`. Empty input is a valid case too.
{% endhint %}

## Control and Nesting

### Full control over execution

{% code title="continue: moves on to the next iteration" %}
```cpp
for (int i = 1; i <= 10; i++)
{
    if (i == 4) continue;
    cout << i << " ";
}
```
{% endcode %}

**Output:**

```text
1 2 3 5 6 7 8 9 10
```

{% code title="break: ends the loop" %}
```cpp
for (int i = 1; i <= 10; i++)
{
    if (i == 4) break;
    cout << i << " ";
}
```
{% endcode %}

**Output:**

```text
1 2 3
```

{% hint style="info" %}
**Infinite loop.** `while (true)` is infinite by design: this is how servers, games and microcontrollers work. The exit is provided by `break` or by an external event. The code stays understandable when there is one clear exit point; `goto` is not used (Dijkstra, 1968).
{% endhint %}

### Nested loops: a triangle of numbers

```cpp
int n = 5;
for (int i = 1; i <= n; i++)       // rows
{
    for (int j = 1; j <= i; j++)   // numbers in the row
    {
        cout << j << " ";
    }
    cout << endl;
}
```

**Output:**

```text
1
1 2
1 2 3
1 2 3 4
1 2 3 4 5
```

* The inner loop is executed **completely** for every iteration of the outer one
* The outer counter `i` selects the row, the inner `j` – the position in the row
* Total number of prints: 1 + 2 + … + n = n(n + 1) / 2

{% hint style="success" %}
**Good practice.** With nested loops, first write the inner one and test it for a single row. Then add the outer one.
{% endhint %}

### Pascal's triangle

{% columns %}
{% column width="50%" %}
* Every inner number is the sum of the two numbers above it

{% code title="Without an array: the next number from the previous one" %}
```cpp
int n = 6;
for (int i = 0; i < n; i++)
{
    cout << setw(2 * (n - i)) << "";
    int c = 1;
    for (int j = 0; j <= i; j++)
    {
        cout << setw(4) << c;
        c = c * (i - j) / (j + 1);
    }
    cout << endl;
}
```
{% endcode %}

{% hint style="info" %}
**Mathematical connection.** The number in row i and position j is the binomial coefficient C(i, j) = i! / (j!·(i − j)!). It appears in combinatorics and probability.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l05-14-1.png" alt="Pascal's triangle with six rows"><figcaption><p>Pascal's triangle with six rows</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

setw is from \<iomanip>. The formula C(i,j+1) = C(i,j)\*(i-j)/(j+1) always gives an integer with this order of operations.

## Applications

### Prime numbers: two algorithms

{% columns %}
{% column width="50%" %}
{% code title="Input 97" %}
```cpp
int n = 0;
cin >> n;
bool prime = n > 1;
for (int d = 2; d * d <= n; d++)
{
    if (n % d == 0)
    {
        prime = false;
        break;
    }
}
cout << (prime ? "prime" : "not prime");
```
{% endcode %}

**Output:**

```text
prime
```
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l05-15-1.png" alt="Chart: checking up to n, checking up to √n"><figcaption><p>Chart: checking up to n, checking up to √n</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

* If n = a·b, one of the factors is at most √n
* The same result with about 1000 times less work for n ≈ 10⁶

### Calculating a series with a given precision

* Many functions are calculated as an infinite sum:

eˣ = 1 + x + x²/2! + x³/3! + …

* Every term is obtained from the previous one: aₖ = aₖ₋₁ · x / k
* Summation stops when the term becomes smaller than the chosen precision

{% hint style="info" %}
**Connection with the coursework.** Many of the coursework problems are of this kind: Maclaurin series for eˣ, sin x, cos x, ln(1 + x).
{% endhint %}

```cpp
double x = 1, eps = 1e-10;
double term = 1, sum = 1;
int k = 0;
while (fabs(term) > eps)
{
    k++;
    term *= x / k;     // without a separate factorial
    sum += term;
}
cout << fixed << setprecision(8);
cout << sum << " " << exp(x) << endl;
cout << "terms: " << k << endl;
```

**Output:**

```text
2.71828183 2.71828183
terms: 14
```

### Case study: why doesn't the loop stop?

{% code title="We expect 10 steps" %}
```cpp
double x = 0;
int steps = 0;
while (x != 1.0 && steps < 100)
{
    x += 0.1;
    steps++;
}
cout << "steps = " << steps;
```
{% endcode %}

**Output:**

```text
steps = 100
```

{% hint style="warning" %}
**Question.** Where is the mistake? Think about Lecture 3 before you continue.
{% endhint %}

* 0.1 is not represented exactly, so x **jumps over** 1.0
* Without the limit `steps < 100` the loop would be infinite
* **Fix:** make the counter an integer

```cpp
for (int i = 0; i <= 10; i++)
{
    double x = i * 0.1;
    cout << x << " ";
}
```

**Output:**

```text
0 0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 1
```

## Exercises

### Exercises for This Lecture

| No. | Problem | File | What is practised? |
| --- | --- | --- | --- |
| [18](../exercises/06-loops.md#upr-18)–[20](../exercises/06-loops.md#upr-20) | The numbers from 1 to 100 in three ways | `18_for, 19_while, 20_dowhile` | the three kinds of loop |
| [21](../exercises/06-loops.md#upr-21) | The game “Click!” | `21_click.cpp` | a loop with a check |
| [22](../exercises/06-loops.md#upr-22), [23](../exercises/06-loops.md#upr-23) | Sum and factorial up to n | `22_suma, 23_pro` | accumulation |
| [24](../exercises/07-nested-loops-and-sequences.md#upr-24) | Three-digit multiples of 3 and 5 | `24_three_digit.cpp` | compound condition |
| [25](../exercises/07-nested-loops-and-sequences.md#upr-25) | Four-digit numbers with equal sums | `25_four_digit_sum.cpp` | extracting digits in a loop |
| [26](../exercises/07-nested-loops-and-sequences.md#upr-26) | Fibonacci numbers up to n | `26_fibonacci.cpp` | `while` and three variables |
| [27](../exercises/07-nested-loops-and-sequences.md#upr-27) | Prime numbers up to n | `27_primes.cpp` | nested loops |

{% hint style="warning" %}
**Question.** For which n does file 23 give the first wrong factorial? Why does the loop in file 27 start from 2?
{% endhint %}

<details>

<summary>Answer</summary>

The type int can hold 12!, so the error starts at n = 13. The number 1 is not prime: a prime number has exactly two divisors.

</details>

### Exercises for This Lecture – continued

| No. | Problem | File | What is practised? |
| :---: | --- | --- | --- |
| [28](../exercises/07-nested-loops-and-sequences.md#upr-28) | aₙ = 1 / n | `28_an1.cpp` | floating-point division |
| [29](../exercises/07-nested-loops-and-sequences.md#upr-29) | aₙ = 1 / n² | `29_an2.cpp` | floating-point division |
| [30](../exercises/07-nested-loops-and-sequences.md#upr-30) | aₙ = (1 + 1/n)ⁿ | `30_an3.cpp` | `pow`, approximating e |
| [31](../exercises/07-nested-loops-and-sequences.md#upr-31) | f = x + x² + … + xⁿ | `31_f1.cpp` | accumulating a sum |
| [32](../exercises/07-nested-loops-and-sequences.md#upr-32) | f = −x + x² − x³ + … | `32_f2.cpp` | alternating the sign |
| [33](../exercises/07-nested-loops-and-sequences.md#upr-33) | Pascal's triangle | `33_pascal.cpp` | nested loops, `setw` |

* File 33 prints the triangle from the section “Pascal's triangle”
* In files 31 and 32 replace `pow` with an accumulated multiplication, as with the series for eˣ

## Knowledge Check

### Review Questions

1. How many times will the body of `for (int i = 0; i < 10; i += 3)` be executed?
2. When would you choose `do – while` instead of `while`?
3. What is the difference between `break` and `continue`?
4. How many times is the body of two nested loops with n iterations each executed?
5. What will `for (int i = 0; i < 3; i++); cout << "A";` print?
6. Why can the check for a prime number stop at √n?

<details>

<summary>Answers</summary>

1. 4 times: 0, 3, 6, 9.
2. When the body must be executed at least once.
3. break ends the loop, continue moves on to the next iteration.
4. n² times.
5. Only one A: the semicolon makes the body empty.
6. If n = a·b, at least one of the factors does not exceed √n.

</details>

### Independent Work and Discussion

**Independent work**

* Find the sum of all three-digit numbers that are multiples of 3 and 5 (exercise 24).
* A FizzBuzz program for the interval [a; b] (test, problem 6).
* Calculate sin x with the Maclaurin series and compare it with `std::sin` for x = 0.5 and x = 20.
* The game “Guess the number”: the program picks a number from 1 to 100 and says “higher” or “lower”. What is the minimum guaranteed number of attempts?

**Discussion questions**

* Which matters more – that a program is short or that it is fast?
* Can a computer always predict whether a given program will stop?

Guess the number: with binary search 7 attempts are enough. The last question leads to the halting problem (Turing, 1936): no general algorithm exists.

## Summary

* **for** – A known number of repetitions; start, condition and update on one line.
* **while** – Repetition while a condition is true; zero iterations are possible.
* **do – while** – At least one iteration; suitable for input validation.
* **Caution** – Off-by-one error, missing update, floating-point counter.

{% hint style="info" %}
**Next.** Lecture 6 – subprograms: how to divide a program into parts.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
3. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
4. Dijkstra, E. Go to statement considered harmful. Comm. ACM 11(3), 1968, 147–148. https://doi.org/10.1145/362929.362947
5. Böhm, C., Jacopini, G. Flow diagrams, Turing machines and languages with only two formation rules. Comm. ACM 9(5), 1966, 366–371. https://doi.org/10.1145/355592.365646
6. Deitel, P., Deitel, H. C++ How to Program, 10th ed. Pearson, 2017.
