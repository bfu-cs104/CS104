---
description: >-
  The standard library offers ready-made containers and algorithms. Iterators connect them.
layout:
  width: wide
---

# Containers, Iterators and Algorithms

## Learning Objectives

* Know the architecture of the standard library
* Choose a suitable container according to the operations
* Replace hand-written loops with clear and proven algorithms

After this chapter, the reader:

* explains the relationship container – iterator – algorithm
* uses `vector`, `map`, `set` and `priority_queue`
* passes a lambda function to an algorithm
* detects an invalid iterator
* justifies the choice of a container with complexity and measurement
* composes a solution from ready-made components

{% hint style="info" %}
**Prerequisites.** Lectures 7, 10, 11 and 12 – vectors, pointers, classes and data structures.
{% endhint %}

## Architecture

### Three parts that work together

<figure><img src="../assets/l13-03-1.png" alt="Containers and algorithms are connected through iterators"><figcaption><p>Containers and algorithms are connected through iterators</p></figcaption></figure>

* The algorithm does not know what the container is; it sees only iterators
* m containers and n algorithms require m + n implementations instead of m × n
* The idea is Alexander Stepanov's; the library (STL) became part of the first standard, C++98
* Advantages of ready-made code: proven by millions of programs, with **complexity guaranteed by the standard**

### Templates: one piece of code for many types

```cpp
template <typename T>
T largest(const vector<T>& v)
{
    T best = v.at(0);
    for (const T& x : v)
        if (x > best) best = x;
    return best;
}
int main()
{
    cout << largest(vector{3, 9, 4}) << endl;
    cout << largest(vector{2.5, 1.5}) << endl;
    cout << largest(vector<string>{"Ana", "Ivo"});
}
```

**Output:**

```text
9
2.5
Ivo
```

{% hint style="info" %}
**Definition.** A **template** describes a function or a class with a type parameter. The compiler creates a specific version for every type used.
{% endhint %}

* `vector<int>`, `vector<string>` are classes created from a single template
* Type checking happens at compile time and has no cost at run time

{% hint style="info" %}
**Concepts.** Since C++20 the requirements on a type are described with **concepts**: `template <std::totally_ordered T>`. Error messages become easier to understand.
{% endhint %}

With an empty vector v.at(0) throws an out\_of\_range exception – this behaviour was chosen deliberately.

## Containers

### A map of the containers

| Group | Container | Short description | Search |
| --- | --- | --- | --- |
| Sequence | `vector` | dynamic array – the default choice | O(n) |
|   | `array` | array with a size known at compile time | O(n) |
|   | `deque` | fast insertion at both ends | O(n) |
|   | `list` | doubly linked list | O(n) |
| Ordered | `set, map` | unique keys in ascending order | O(log n) |
| Hashed | `unordered_set, unordered_map` | unique keys without order | O(1) on average |
| Adapters | `stack, queue, priority_queue` | a restricted interface on top of another container | – |

{% hint style="info" %}
**New.** C++23 added `flat_map` and `flat_set` – ordered containers over contiguous memory. Support depends on the compiler version.
{% endhint %}

flat\_map/flat\_set: check the support in cppreference for the particular compiler.

### Vector: size and capacity

```cpp
vector<int> v;
size_t last = 0;
for (int i = 0; i < 1000; i++)
{
    v.push_back(i);
    if (v.capacity() != last)
        cout << (last = v.capacity()) << " ";
}
```

**Output:**

```text
1 2 4 8 16 32 64 128 256 512 1024
```

* **Size** (`size`) – the number of elements
* **Capacity** (`capacity`) – how many elements memory has been allocated for

* When it is full, a larger block is allocated and the elements are moved
* Moves are rare: insertion is **amortised O(1)**
* `reserve(n)` allocates in advance when the count is known

{% hint style="danger" %}
**Warning.** After a move all pointers, references and iterators to the old elements are **invalid**.
{% endhint %}

{% hint style="info" %}
**Implementation-dependent.** The doubling is what GCC does. The standard does not specify a factor; other implementations use a different one.
{% endhint %}

For 1000 insertions with doubling, a total of 1+2+4+…+512 = 1023 elements are moved, i.e. about one per insertion.

### Iterators

{% hint style="info" %}
**Definition.** An iterator points to a position in a container. `*it` gives the element, `++it` moves on to the next one.
{% endhint %}

<figure><img src="../assets/l13-07-1.png" alt="begin points to the first element, end – to the position after the last one"><figcaption><p>begin points to the first element, end – to the position after the last one</p></figcaption></figure>

* The range is **half-open**: [begin, end)
* Empty container: `begin() == end()`

```cpp
vector<int> v = {4, 8, 15, 16, 23};
for (auto it = v.begin(); it != v.end(); ++it)
    cout << *it << " ";
cout << endl;
auto it = find(v.begin(), v.end(), 15);
if (it != v.end())
    cout << "index " << it - v.begin();
```

**Output:**

```text
4 8 15 16 23
index 2
```

* `for (int x : v)` is a shorthand for the first loop
* “Not found” is denoted by `end()`

### Invalid iterators

{% code title="Wrong" %}
```cpp
for (auto it = v.begin(); it != v.end(); ++it)
    if (*it < 0)
        v.erase(it);     // it is now invalid
```
{% endcode %}

{% code title="Correct, C++20" %}
```cpp
vector<int> v = {3, -1, -2, 7};
erase_if(v, [](int x) { return x < 0; });
for (int x : v) cout << x << " ";
```
{% endcode %}

**Output:**

```text
3 7
```

| Container | When iterators become invalid |
| --- | --- |
| `vector` | on reallocation – all of them; on erasing – from that position onwards |
| `list, map, set` | only the one to the erased element |
| `unordered_map` | when the table is resized – all of them; otherwise only the one to the erased element |

{% hint style="warning" %}
**Question.** What will the wrong loop miss with two adjacent negative numbers, even if it does not crash?
{% endhint %}

<details>

<summary>Answer</summary>

After the erasure the next element takes the place of the erased one, and ++it skips it. If the last element was erased, it goes past end().

</details>

### Set and map

```cpp
set<int> s = {5, 1, 5, 3};
for (int x : s) cout << x << " ";
cout << s.contains(3) << endl;

map<string, double> grade;
grade["Ivan"] = 5.5;
grade["Ana"] = 6;
grade["Ivan"] = 5.75;        // replacement
for (const auto& [name, g] : grade)
    cout << name << " " << g << endl;
```

**Output:**

```text
1 3 5 1
Ana 6
Ivan 5.75
```

{% hint style="info" %}
**Definition.** `set` keeps unique values, and `map` – **key → value** pairs with unique keys. Both are ordered by key.
{% endhint %}

* `contains(k)` checks for presence (C++20)
* `[name, g]` is a **structured binding** (C++17)
* `at(k)` throws an exception if the key is missing

{% hint style="danger" %}
**Warning.** `grade["Petar"]` with a missing key **creates** an element with value 0. For reading use `at`, `find` or `contains`.
{% endhint %}

### Hash table

{% hint style="info" %}
**Definition.** `unordered_map` calculates a number (a **hash**) from the key, which determines the place of the element. That is why, on average, searching does not depend on the number of elements.
{% endhint %}

<figure><img src="../assets/l13-10-1.png" alt="The hash function directs the key Ana to cell 2"><figcaption><p>The hash function directs the key Ana to cell 2</p></figcaption></figure>

|   | map | unordered\_map |
| --- | --- | --- |
| Internally | search tree | hash table |
| Order of the keys | ascending | unspecified |
| Search, average | O(log n) | O(1) |
| Worst case | O(log n) | O(n) |
| Requirement on the key | comparison with `<` | hash and `==` |

{% hint style="success" %}
**Good practice.** You need order or a range of keys → `map`. Only searching by key → `unordered_map`.
{% endhint %}

When two keys fall into the same cell, there is a collision; the standard implementations keep a list in the cell. The numbers in the diagram are examples.

### Measurement: searching for one element

{% columns %}
{% column width="50%" %}
* Linear search grows 10 times with 10 times more data
* The sorted vector is faster than `set`, although both are O(log n): the data is adjacent in memory
* The hash table is the fastest, but keeps no order

{% hint style="info" %}
**Conditions.** Our own measurement: g++ 15.2, `-O2`, ARM Cortex-X925, the best of 5 repetitions, random existing keys. On another computer the numbers will differ, but the slope of the lines will be similar.
{% endhint %}

{% hint style="warning" %}
**Question.** Why does `set` slow down more than O(log n) predicts?
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l13-11-1.png" alt="Chart: vector + find, set, sorted vector, unordered_set"><figcaption><p>Chart: vector + find, set, sorted vector, unordered_set</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

<details>

<summary>Answer</summary>

With a large number of elements the nodes do not fit in the cache, and every step down the tree requires access to main memory. Complexity describes the number of steps, not the cost of a single step. Data (ns): vector 107/1015/9041/88541; sorted vector 36/49/61/101; set 39/61/201/1103; unordered\_set 5/5/8/38.

</details>

### Adapters: priority queue

```cpp
struct Patient { string name; int urgency; };

auto less_urgent = [](const Patient& a, const Patient& b)
{ return a.urgency < b.urgency; };

priority_queue<Patient, vector<Patient>,
               decltype(less_urgent)> q;
q.push({"Ana", 2});
q.push({"Boris", 9});
q.push({"Vera", 5});
while (!q.empty())
{
    cout << q.top().name << " ";
    q.pop();
}
```

**Output:**

```text
Boris Vera Ana
```

{% hint style="info" %}
**Definition.** `priority_queue` always gives the element with the **highest priority**. Internally it is a binary heap.
{% endhint %}

| Operation | Complexity |
| --- | :---: |
| `top` | O(1) |
| `push`, `pop` | O(log n) |

* By default the largest is at the top
* For the smallest at the top: `priority_queue<int, vector<int>, greater<int>>`

{% hint style="info" %}
**Example.** Process scheduling, an emergency department, Dijkstra's algorithm.
{% endhint %}

### Views without copying

```cpp
double average(span<const double> v)
{
    double s = 0;
    for (double x : v) s += x;
    return v.empty() ? 0 : s / v.size();
}
bool isCpp(string_view file)
{
    return file.ends_with(".cpp");
}
int main()
{
    vector<double> a = {5, 6, 4};
    double b[] = {2, 3};
    cout << average(a) << " " << average(b) << endl;
    cout << isCpp("main.cpp") << isCpp("notes.txt");
}
```

**Output:**

```text
5 2.5
10
```

{% hint style="info" %}
**Definition.** `string_view` (C++17) and `span` (C++20) are a **pointer + length** pair. They look at somebody else's data without owning it.
{% endhint %}

* One function accepts a vector, an array or a part of them
* The length travels together with the pointer – there is no separate parameter `n`

{% hint style="danger" %}
**Warning.** A view does not extend the lifetime of the data. Do not return a `string_view` to a local `string`.
{% endhint %}

## Lambda Functions and Algorithms

### Lambda function

{% hint style="info" %}
**Definition.** A lambda function is a function without a name, written at the place where it is needed.
{% endhint %}

```cpp
int limit = 5;
vector<int> v = {3, 8, 5, 9};
auto big = [limit](int x) { return x > limit; };
cout << count_if(v.begin(), v.end(), big);
```

**Output:**

```text
2
```

| Part | Meaning |
| --- | --- |
| `[limit]` | a copy of the variable limit |
| `[&total]` | access to total by reference |
| `[ ]` | uses no outer variables |
| `(int x)` | parameters |
| `{ … }` | body; the result type is deduced |

* It is often passed to an algorithm as a **criterion**

{% hint style="danger" %}
**Warning.** Capturing a local variable by reference is dangerous if the lambda outlives it.
{% endhint %}

### Sorting and binary search

```cpp
struct Student { string name; double grade; };
vector<Student> g = {{"Ivo", 4.5}, {"Ana", 6},
                     {"Mila", 5.25}};

sort(g.begin(), g.end(),
     [](const Student& a, const Student& b)
     { return a.grade > b.grade; });
for (const auto& s : g) cout << s.name << " ";
cout << endl;

ranges::sort(g, {}, &Student::name);     // C++20
for (const auto& s : g) cout << s.name << " ";
```

**Output:**

```text
Ana Mila Ivo
Ana Ivo Mila
```

* `sort` is O(n log n); `stable_sort` preserves the order of equal elements
* The criterion answers the question “should a come **before** b?”
* `binary_search` and `lower_bound` are O(log n), but only on **sorted** data

{% hint style="danger" %}
**Warning.** The criterion must be strict: `<` or `>`. With `<=` the behaviour is undefined.
{% endhint %}

{% hint style="info" %}
**Ranges, C++20.** `&Student::name` is a **projection**: the field by which the comparison is made.
{% endhint %}

### Summarising data

```cpp
vector<int> t = {12, 15, -3, 7, 20};
auto neg = [](int x) { return x < 0; };

cout << accumulate(t.begin(), t.end(), 0) << endl;
cout << count_if(t.begin(), t.end(), neg) << endl;
cout << any_of(t.begin(), t.end(), neg) << endl;
auto [lo, hi] = ranges::minmax(t);
cout << lo << " " << hi << endl;
```

**Output:**

```text
51
1
1
-3 20
```

| Question | Algorithm |
| --- | --- |
| What is the total? | `accumulate` |
| How many satisfy a condition? | `count_if` |
| Is there at least one? Do all of them? | `any_of, all_of` |
| Which is the first such element? | `find_if` |
| The smallest and the largest? | `minmax` |
| A new vector from the old one? | `transform` |
| Put them in order | `sort` |

{% hint style="danger" %}
**Warning.** `accumulate(..., 0)` over a `vector<double>` sums in **int** and loses the fractional part. The initial value determines the type: write `0.0`.
{% endhint %}

### Ranges and views

```cpp
auto even   = [](int x) { return x % 2 == 0; };
auto square = [](int x) { return x * x; };

for (int x : views::iota(1, 11)
             | views::filter(even)
             | views::transform(square)
             | views::take(3))
    cout << x << " ";
```

**Output:**

```text
4 16 36
```

* It is read from left to right like a pipeline
* The data is not copied

{% hint style="info" %}
**Definition.** A **view** is “lazy”: the values are calculated one by one, only when they are needed.
{% endhint %}

| Step | Result |
| --- | --- |
| `iota(1, 11)` | 1 2 3 4 5 6 7 8 9 10 |
| `filter(even)` | 2 4 6 8 10 |
| `transform(square)` | 4 16 36 64 100 |
| `take(3)` | 4 16 36 |

{% hint style="info" %}
**Connection with practice.** A similar style exists in Python, C# (LINQ), Java (Stream) and big data processing.
{% endhint %}

In fact 64 and 100 are not calculated at all: take(3) stops the pipeline.

### Loop or algorithm?

{% code title="Classic version" %}
```cpp
bool found = false;
for (int i = 0; i < (int)v.size(); i++)
{
    if (v[i] == x)
    {
        found = true;
        break;
    }
}
```
{% endcode %}

{% code title="With an algorithm" %}
```cpp
bool found = ranges::contains(v, x);   // C++23

bool found = ranges::find(v, x) != v.end();   // C++20

bool found = find(v.begin(), v.end(), x)
             != v.end();                // C++98
```
{% endcode %}

* The name of the algorithm says **what** is done, and the loop – **how**
* Less room for index errors
* A loop remains a good choice when there are several different actions in the body

## Practice

### Problem: word frequency

```cpp
map<string, int> freq;
string w;
while (cin >> w)
{
    erase_if(w, [](unsigned char c) { return ispunct(c); });
    ranges::transform(w, w.begin(),
        [](unsigned char c) { return char(tolower(c)); });
    if (!w.empty()) freq[w]++;
}
vector<pair<string, int>> top(freq.begin(), freq.end());
ranges::stable_sort(top, greater{}, &pair<string, int>::second);

for (const auto& [word, n] : top | views::take(3))
    cout << word << ": " << n << endl;
```

**Output:**

```text
be: 2
to: 2
is: 1
```

* **Input:** To be, or not to be: that is the question.
* `freq[w]++` creates a counter of 0 at the first occurrence
* `stable_sort` preserves the alphabetical order when the counts are equal

{% hint style="info" %}
**Example.** Search engines, review analysis, spam detection, language statistics.
{% endhint %}

{% hint style="warning" %}
**Question.** Why does the code not work correctly with Cyrillic in UTF-8?
{% endhint %}

<details>

<summary>Answer</summary>

tolower and ispunct process individual bytes, and a Cyrillic letter in UTF-8 is two bytes (Lecture 8). A Unicode library is needed, for example ICU.

</details>

### Case study: shortest path

```cpp
using Edge = pair<int, int>;              // {vertex, weight}
vector<int> dijkstra(const vector<vector<Edge>>& g, int s)
{
    vector<int> dist(g.size(), INT_MAX);
    priority_queue<Edge, vector<Edge>, greater<>> q;
    dist[s] = 0;
    q.push({0, s});                       // {distance, vertex}
    while (!q.empty())
    {
        auto [d, v] = q.top();
        q.pop();
        if (d > dist[v]) continue;        // outdated entry
        for (auto [to, w] : g[v])
            if (d + w < dist[to])
            {
                dist[to] = d + w;
                q.push({dist[to], to});
            }
    }
    return dist;
}
```

<figure><img src="../assets/l13-20-1.png" alt="A weighted graph with four vertices; the start is vertex 0" width="560"><figcaption><p>A weighted graph with four vertices; the start is vertex 0</p></figcaption></figure>

| Vertex | 0 | 1 | 2 | 3 |
| --- | :---: | :---: | :---: | :---: |
| Distance | 0 | 3 | 1 | 8 |

* To 1 through 2: 1 + 2 = 3, shorter than the direct 4
* The containers make the algorithm short

Dijkstra's algorithm requires non-negative weights. Complexity with a binary heap: O((V + E) log V).

### Choosing a container

| Need | Choice | Why? |
| --- | --- | --- |
| A sequence, traversal, access by index | `vector` | the most compact, the data is adjacent |
| Unique values in order | `set` | ordered, O(log n) |
| Searching by key | `unordered_map` | O(1) on average |
| Searching by key and printing in order | `map` | ordered keys |
| Always the most important element | `priority_queue` | O(log n) insertion and removal |
| Insertion and removal at both ends | `deque` | O(1) at both ends |

{% hint style="success" %}
**Good practice.** Start with `vector`. Change the container when you have a reason: a required operation, complexity or a **measurement**.
{% endhint %}

### Typical mistakes

| Mistake | Consequence | Solution |
| --- | --- | --- |
| `v[v.size()]` | out-of-bounds access | `v.at(i)` or a range-based loop |
| `i < v.size() - 1` with an empty vector | unsigned wrap-around: a huge number | `i + 1 < v.size()` |
| `binary_search` on unsorted data | a wrong answer without any message | `sort` before searching |
| `m[k]` to check whether k exists | adds a superfluous element | `m.contains(k)` |
| `for (auto x : v)` for modification | a copy is changed | `for (auto& x : v)` |

size() returns the unsigned type size\_t: 0 - 1 gives the largest number of the type.

## Exercises

### Extend earlier exercises

| No. | Exercise | What should you change? |
| :---: | --- | --- |
| 22 | Sum up to n | `accumulate` over `views::iota(1, n + 1)` or a vector filled with `iota` |
| 42 | Minimum and maximum | `ranges::minmax` |
| 43 | Number of occurrences | `ranges::count`; then the frequency of all the numbers with `map` |
| 44 | Searching | `ranges::find` in a loop or `views::enumerate` (C++23) |
| 45 | Sorting | `ranges::sort`; compare the time with bubble sort |

{% hint style="warning" %}
**Question.** In which of the exercises does your own loop remain clearer?
{% endhint %}

views::enumerate is in C++23 and requires GCC 13 or newer; for another compiler check cppreference.

## Knowledge Check

### Review Questions

1. Why do algorithms work with iterators and not with containers?
2. What does `find` return when there is no such element?
3. When would you choose `map` over `unordered_map`?
4. What does `[&sum]` mean in a lambda function?
5. Why can a sorted `vector` be faster than a `set`?
6. What does `freq[w]++` do for a new word?

<details>

<summary>Answers</summary>

1. So that one algorithm can work with many containers.
2. The iterator end().
3. When an order of the keys or guaranteed O(log n) is needed.
4. Capturing sum by reference.
5. The data is adjacent in memory and the cache is used.
6. It creates an element with value 0 and increases it by 1.

</details>

### Independent Work and Discussion

**Independent work**

* Remove the duplicates from a vector in two ways: with `set` and with `sort` + `unique`.
* Make a phone book with searching, adding and deleting.
* Solve an array exercise from Lecture 7 using only algorithms, without a loop.
* Repeat the measurement from the lecture on your own computer and compare the charts.

**Discussion questions**

* If `unordered_map` is so fast, why does `map` exist at all?
* Should a beginner learn `vector` first, or the array?

## Summary

* **Architecture** – Containers and algorithms connected through iterators.
* **Containers** – `vector` by default; `map`, `set` and hash tables for searching.
* **Algorithms** – They say what is done; the criterion is a lambda function.
* **Measurement** – Complexity shows the trend, measurement – the real cost.

{% hint style="info" %}
**Next.** Lecture 14 – how to be sure that a program is correct and secure.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
3. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
4. Stroustrup, B. The C++ Programming Language, 4th ed. Addison-Wesley, 2013.
5. Lippman, S., Lajoie, J., Moo, B. C++ Primer, 5th ed. Addison-Wesley, 2012.
6. Stroustrup, B. Thriving in a crowded and changing world: C++ 2006–2020. Proc. ACM Program. Lang. 4 (HOPL), 2020. https://doi.org/10.1145/3386320
7. Dijkstra, E. A note on two problems in connexion with graphs. Numerische Mathematik 1, 1959, 269–271. https://doi.org/10.1007/BF01386390
