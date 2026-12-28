---
description: >-
  An array keeps many values under one name. A loop visits all of them, and an index reaches any one of them.
layout:
  width: wide
---

# Arrays

## Learning Objectives

* Store and process sequences of data of the same type
* Introduce the concept of algorithm complexity

After this chapter, the reader:

* describes how an array is laid out in memory
* reads, traverses and prints a one-dimensional array
* finds the minimum, the sum and a count by condition
* traces bubble sort and binary search
* compares algorithms by number of operations
* chooses between an array, `std::array` and `std::vector`

{% hint style="info" %}
**Prerequisites.** Lectures 5 and 6 – loops and functions.
{% endhint %}

## One-Dimensional Array

### Array

{% hint style="info" %}
**Definition.** An array is a sequence of elements **of the same type**, placed consecutively in memory and accessible by index.
{% endhint %}

* It can be pictured as boxes standing next to each other with a common name
* The indices run from **0** to **n − 1**
* Access to every element is equally fast

<figure><img src="../assets/l07-03-1.png" alt="Array A with five elements and indices from 0 to 4"><figcaption><p>Array A with five elements and indices from 0 to 4</p></figcaption></figure>

{% code title="type name[count];" %}
```cpp
int A[5] = {12, 7, 25, 3, 18};
cout << A[2] << endl;     // reads
A[2] = 30;                // writes
cout << A[0] + A[2] << endl;
```
{% endcode %}

**Output:**

```text
25
42
```

The address of A[i] is address\_of\_A + i \* sizeof(element). That is why the index starts from 0 and access takes constant time.

### Declaration and initialisation

```cpp
constexpr int N = 5;
int a[N];                 // unknown values
int b[N] = {};            // 0 0 0 0 0
int c[N] = {1, 2};        // 1 2 0 0 0
int d[] = {4, 5, 6};      // size 3
cout << size(d) << " " << c[1] << c[4] << b[0];
```

**Output:**

```text
3 200
```

* The number of elements must be a **constant** known at compile time
* An incomplete list is padded with zeros
* `std::size(d)` gives the number of elements

{% hint style="danger" %}
**Warning.** `int len = 5; int a[len];` is not standard C++. Some compilers accept it as an extension, others do not. Use `constexpr` or `std::vector`.
{% endhint %}

### Input, traversal and output

{% code title="Input 3 1 4 1 5" %}
```cpp
constexpr int N = 5;
int A[N] = {};

for (int i = 0; i < N; i++)   // input
    cin >> A[i];

for (int i = N - 1; i >= 0; i--)   // backwards
    cout << A[i] << " ";
cout << endl;

for (int x : A)               // range-based loop
    cout << x << " ";
```
{% endcode %}

**Output:**

```text
5 1 4 1 3
3 1 4 1 5
```

* **Traversal** is visiting all the elements one after another
* The range-based `for` loop (C++11) has no index and cannot go outside the array
* `for (int& x : A) x *= 2;` changes the elements

{% hint style="success" %}
**Good practice.** If you do not need the index, use the range-based loop.
{% endhint %}

### Going out of bounds

{% code title="It compiles, but the behaviour is undefined" %}
```cpp
int A[3] = {1, 2, 3};
A[3] = 99;            // there is no such element!
for (int i = 0; i <= 3; i++)   // <= is a mistake
    cout << A[i];
```
{% endcode %}

{% code title="Checked access" %}
```cpp
array<int, 3> B = {1, 2, 3};
try { cout << B.at(3); }
catch (const out_of_range&) { cout << "bad index"; }
```
{% endcode %}

**Output:**

```text
bad index
```

{% hint style="danger" %}
**Warning.** C++ does not check the index in `A[i]`. Writing outside the array may change somebody else's data or open the way for an attack.
{% endhint %}

* Out-of-bounds write: CWE-787, 12th place in the CWE Top 25 for 2026
* Out-of-bounds read: CWE-125, 20th place

{% hint style="success" %}
**Tool.** During development compile with `-fsanitize=address` – the program stops exactly at the faulty line. Hardened library mode: `-D_GLIBCXX_ASSERTIONS`.
{% endhint %}

## Basic Algorithms

### Sum, average grade, minimum and count

```cpp
constexpr int N = 6;
double g[N] = {5.5, 4, 6, 3.5, 5, 6};
double sum = 0, mn = g[0];
int excellent = 0;
for (double x : g)
{
    sum += x;
    if (x < mn) mn = x;
    if (x >= 5.5) excellent++;
}
cout << sum / N << " " << mn << " " << excellent;
```

**Output:**

```text
5 3.5 3
```

* One traversal is enough for all the results
* The minimum starts from the **first element**, not from 0

{% hint style="danger" %}
**Warning.** `mn = 0` would give a wrong answer, because all grades are greater than 0.
{% endhint %}

{% code title="The same with the standard library" %}
```cpp
int data[] = {4, 8, 15, 16, 23, 42};
cout << ranges::max(data) << " "
     << accumulate(begin(data), end(data), 0);
```
{% endcode %}

**Output:**

```text
42 108
```

### Fibonacci sequence

* The sequence starts with two ones, and every following number is the sum of the previous two
* The values are kept in an array so that they can be reused

<figure><img src="../assets/l07-08-1.png" alt="Every element F[k] is obtained from the previous two"><figcaption><p>Every element F[k] is obtained from the previous two</p></figcaption></figure>

{% hint style="info" %}
**Connection.** Storing values that have already been calculated turns the slow recursion from Lecture 6 into n simple steps – the basic idea of **dynamic programming**.
{% endhint %}

```cpp
constexpr int N = 10;
int F[N] = {1, 1};

for (int k = 2; k < N; k++)
    F[k] = F[k - 2] + F[k - 1];

for (int k = 0; k < N; k++)
    cout << F[k] << " ";
```

**Output:**

```text
1 1 2 3 5 8 13 21 34 55
```

### Linear search

```cpp
int find(const int a[], int n, int x)
{
    for (int i = 0; i < n; i++)
        if (a[i] == x) return i;
    return -1;              // not found
}
```

* It checks the elements one by one
* It works on **unsorted** data
* In the worst case it makes n comparisons

{% hint style="danger" %}
**Warning.** An array is passed as the address of its first element. The function **does not know** its size, which is why `n` is a separate parameter.
{% endhint %}

{% hint style="success" %}
**Modern approach.** `std::span<const int>` (C++20) passes the address and the size together.
{% endhint %}

### Binary search

<figure><img src="../assets/l07-10-1.png" alt="Binary search for 25 in a sorted array of 8 elements in three steps"><figcaption><p>Binary search for 25 in a sorted array of 8 elements in three steps</p></figcaption></figure>

* It requires a **sorted** array
* Every step discards half of the remaining elements

```cpp
int binSearch(const int a[], int n, int x)
{
    int left = 0, right = n - 1;
    while (left <= right)
    {
        int mid = left + (right - left) / 2;
        if (a[mid] == x) return mid;
        if (a[mid] < x) left = mid + 1;
        else            right = mid - 1;
    }
    return -1;
}
```

| n | Linear | Binary |
| :---: | :---: | :---: |
| 8 | 8 | 4 |
| 1000 | 1000 | 10 |
| 1 000 000 | 1 000 000 | 20 |

The values in the table are for the worst case. left + (right - left) / 2 instead of (left + right) / 2 prevents overflow with very large arrays.

## Sorting

### Bubble sort

{% columns %}
{% column width="50%" %}
* Adjacent elements are compared and swapped if they are in the wrong order
* After every pass the largest remaining element is in its place
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l07-11-1.png" alt="First pass: 5 bubbles up to the end through swaps of adjacent elements"><figcaption><p>First pass: 5 bubbles up to the end through swaps of adjacent elements</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

```cpp
constexpr int N = 5;
int a[N] = {5, 4, 2, 1, 3};

for (int i = 0; i < N - 1; i++)
{
    bool swapped = false;
    for (int j = 0; j < N - 1 - i; j++)
        if (a[j] > a[j + 1])
        {
            swap(a[j], a[j + 1]);
            swapped = true;
        }
    if (!swapped) break;     // already sorted
}
for (int x : a) cout << x << " ";
```

**Output:**

```text
1 2 3 4 5
```

### Algorithm complexity

{% hint style="info" %}
**Definition.** The complexity O(f(n)) describes how the number of operations grows as the input size n increases.
{% endhint %}

| Complexity | Example | n = 1000 |
| --- | --- | --- |
| O(1) | access to `a[i]` | 1 |
| O(log n) | binary search | ≈ 10 |
| O(n) | sum, minimum | 1000 |
| O(n log n) | `std::sort` | ≈ 10 000 |
| O(n²) | bubble sort | ≈ 1,000,000 |

<figure><img src="../assets/l07-12-1.png" alt="Chart: O(n²), O(n log n), O(n), O(log n)" width="640"><figcaption><p>Chart: O(n²), O(n log n), O(n), O(log n)</p></figcaption></figure>

The values are theoretical: n^2, n\*log2(n), n and log2(n). Constants are ignored. Both axes have a logarithmic scale.

### Sorting in practice

{% code title="The algorithm library" %}
```cpp
int a[] = {5, 4, 2, 1, 3};
sort(begin(a), end(a));
for (int x : a) cout << x << " ";
cout << endl;

ranges::sort(a, greater{});   // C++20, descending
for (int x : a) cout << x << " ";
```
{% endcode %}

**Output:**

```text
1 2 3 4 5
5 4 3 2 1
```

| Method | On average | Additional memory |
| --- | --- | --- |
| Bubble sort | O(n²) | O(1) |
| Selection sort | O(n²) | O(1) |
| Quicksort (Hoare, 1962) | O(n log n) | O(log n) |
| Merge sort | O(n log n) | O(n) |
| `std::sort` | O(n log n) | O(log n) |

{% hint style="info" %}
**Artificial intelligence.** In 2023 a reinforcement learning system (AlphaDev) discovered shorter programs for sorting 3 to 5 elements. They are included in LLVM's libc++ library.
{% endhint %}

Mankowitz et al., Nature 618 (2023). The memory for std::sort is typical of an introsort implementation; the standard guarantees only the number of comparisons, O(n log n).

## Modern Containers

### std::array and std::vector

{% code title="Unknown number of elements; input 9 4 7" %}
```cpp
vector<int> v;           // empty
int x = 0;
while (cin >> x)
    v.push_back(x);      // grows when needed

ranges::sort(v);
cout << "n = " << v.size() << endl;
for (int e : v) cout << e << " ";
```
{% endcode %}

**Output:**

```text
n = 3
4 7 9
```

|   | int a[N] | array\<int, N> | vector\<int> |
| --- | --- | --- | --- |
| Size | fixed | fixed | variable |
| Knows its size | no | yes | yes |
| Copying with `=` | no | yes | yes |
| Checked access | no | `.at(i)` | `.at(i)` |
| When | teaching purposes, C | small known count | **by default** |

C++ Core Guidelines, SL.con.1 and SL.con.2: prefer array or vector to a C array, and vector by default.

### Case study: temperature statistics

* The average daily temperatures for one week are given
* Find their mean value and the number of days **above** it

{% hint style="warning" %}
**Question.** Why can't this be solved with a single traversal and without an array?
{% endhint %}

{% hint style="success" %}
**Good practice.** The functions `average` and `countAbove` take `const vector<double>&`: no copying and no danger of changing the data.
{% endhint %}

```cpp
double average(const vector<double>& t)
{
    double s = 0;
    for (double x : t) s += x;
    return t.empty() ? 0 : s / t.size();
}
int countAbove(const vector<double>& t, double limit)
{
    int c = 0;
    for (double x : t) if (x > limit) c++;
    return c;
}
int main()
{
    vector<double> t = {21, 24, 19, 27, 30, 22, 25};
    double avg = average(t);
    cout << avg << " " << countAbove(t, avg);
}
```

**Output:**

```text
24 3
```

<details>

<summary>Answer</summary>

The mean is known only after all the data has been read, and counting requires a second pass.

</details>

## Exercises

### Exercises for This Lecture

| No. | Problem | File | What is practised? |
| --- | --- | --- | --- |
| [39](../exercises/09-arrays.md#upr-39) | The first n Fibonacci numbers | `39_fibbonaci.cpp` | storing results |
| [40](../exercises/09-arrays.md#upr-40) | The first n Tribonacci numbers | `40_tribonachi.cpp` | a sequence with three previous terms |
| [41](../exercises/09-arrays.md#upr-41) | f = x + x² + … + xⁿ with an array | `41_f3.cpp` | index and power |
| [42](../exercises/09-arrays.md#upr-42) | Minimum and maximum value | `42_min_max.cpp` | a single traversal |
| [43](../exercises/09-arrays.md#upr-43) | Number of occurrences of a number | `43_counting.cpp` | counting by condition |
| [44](../exercises/09-arrays.md#upr-44) | The indices at which a number occurs | `44_search.cpp` | linear search |
| [45](../exercises/09-arrays.md#upr-45) | Bubble sort | `45_bubble_sort_v1.cpp` | nested loops, swapping |

{% hint style="warning" %}
**Question.** Why is the initial value in file 42 `a[0]` and not, for example, `min = 1000` and `max = -1000`?
{% endhint %}

<details>

<summary>Answer</summary>

If all the numbers were above 1000 the minimum would be wrong, and if all were below −1000 – the maximum. The arrays in the exercises have 100 elements, so the programs check n.

</details>

## Knowledge Check

### Review Questions

1. What is the last valid index of `int a[10]`?
2. What does `int c[5] = {1, 2};` contain?
3. Why must the initial value of the minimum not be 0?
4. What is the condition for binary search?
5. How many comparisons does bubble sort make for n = 5 in the worst case?
6. When is `vector` more suitable than `array`?

<details>

<summary>Answers</summary>

1. 9.
2. 1 2 0 0 0.
3. If all the elements are positive, the result will be wrong.
4. The array must be sorted.
5. 4 + 3 + 2 + 1 = 10.
6. When the number of elements is not known in advance.

</details>

### Independent Work and Discussion

**Independent work**

* Find the minimum and the maximum element together with their indices (exercise 42).
* Print all the indices at which a given number occurs (exercise 44).
* Implement selection sort and count the swaps compared with bubble sort.
* The sieve of Eratosthenes for the prime numbers up to 1000.

**Discussion questions**

* Why do we study slow sorting when `std::sort` exists?
* Is it worth sorting if we are going to search only once?

## Summary

* **Array** – Elements of the same type with indices from 0 to n − 1; the programmer guards the bounds.
* **Traversal** – Sum, minimum, count and search with a single loop.
* **Complexity** – O(log n) \< O(n) \< O(n log n) \< O(n²).
* **Practice** – `std::vector`, `std::sort`, checked access with `.at()`.

{% hint style="info" %}
**Next.** Lecture 8 – tables of data and text.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
3. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
4. Astrachan, O. Bubble sort: an archaeological algorithmic analysis. Proc. SIGCSE 2003, 1–5. https://doi.org/10.1145/611892.611918
5. Hoare, C. A. R. Quicksort. The Computer Journal 5(1), 1962, 10–16. https://doi.org/10.1093/comjnl/5.1.10
6. Mankowitz, D. et al. Faster sorting algorithms discovered using deep reinforcement learning. Nature 618, 2023, 257–263. https://doi.org/10.1038/s41586-023-06004-9
7. MITRE. 2026 CWE Top 25 Most Dangerous Software Weaknesses. https://cwe.mitre.org/top25/
