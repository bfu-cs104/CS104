---
description: >-
  Good code works correctly, is easy to test and is secure. Tests reveal the error before the user finds it.
layout:
  width: wide
---

# Code Quality

## Learning Objectives

* Find and remove an error systematically
* Demonstrate correctness through automated tests
* Write code that withstands wrong and malicious input
* Use AI assistants responsibly and critically

After this chapter, the reader:

* classifies an error by the moment it is detected
* uses a debugger, warnings and sanitizers
* selects boundary cases and writes tests
* finds a vulnerability in somebody else's code
* evaluates code proposed by an AI assistant
* creates a small project with tests and automatic checking

{% hint style="info" %}
**Prerequisites.** Lectures 1–13, especially 1 (source control), 6 (functions) and 10 (memory).
{% endhint %}

## Finding Errors

### Kinds of errors

| Kind | Example | Who detects it? |
| --- | --- | --- |
| Compilation | missing `;`, wrong type | the compiler |
| Linking | a function is declared but not defined | the linker |
| Run-time | the file is missing, division by zero | checks, exceptions |
| Undefined behaviour | index outside an array, dangling pointer | a sanitizer |
| Logic | `<` instead of `<=` | **tests** and human review |

{% hint style="success" %}
**Principle.** The earlier an error is detected, the easier it is to remove. That is why we shift detection to the left: from the user to the tests, from the tests to the compiler.
{% endhint %}

Integer division by zero is also undefined behaviour in C++; the operating system usually terminates the program.

### Systematic debugging

<figure><img src="../assets/l14-04-1.png" alt="Steps: reproduce, simplify, hypothesise, check, fix, add a test"><figcaption><p>Steps: reproduce, simplify, hypothesise, check, fix, add a test</p></figcaption></figure>

| Step | Question |
| --- | --- |
| Reproduce | With exactly which input does the error appear? |
| Simplify | What is the smallest input and the shortest code that show it? |
| Hypothesise | What value do I expect here, and why? |
| Check | Debugger, printing or `assert` – is the hypothesis confirmed? |
| Fix | Did I remove the cause and not just the symptom? |
| Add a test | How will I find out if the error comes back? |

This is the scientific method: observation, hypothesis, experiment. A counter-example: random changes until the program “starts working”.

### Debugger

{% hint style="info" %}
**Definition.** A debugger executes the program **step by step** and shows the values of the variables. It helps us find the error, but does not fix it.
{% endhint %}

| Action | Key | What does it do? |
| --- | --- | --- |
| Breakpoint | `F9` | a stopping point on a line |
| Start / Continue | `F5` | runs to the next breakpoint |
| Step Over | `F10` | executes the line without entering functions |
| Step Into | `F11` | enters the function |
| Step Out | `Shift+F11` | leaves the current function |

{% code title="We expect 8, we get 3" %}
```cpp
int sum(const vector<int>& v)
{
    int s = 0;
    for (size_t i = 1; i < v.size(); i++)
        s += v[i];
    return s;
}
```
{% endcode %}

{% hint style="warning" %}
**Question.** Where would you put a breakpoint and which variable would you watch?
{% endhint %}

{% hint style="info" %}
**Connection.** The keys are the same in Visual Studio and Visual Studio Code. A **conditional** breakpoint stops only under a condition, for example `i == 500`.
{% endhint %}

<details>

<summary>Answer</summary>

On the line s += v[i]; we watch i and s. At the very first stop i is 1, but we expect 0.

</details>

### The compiler and the sanitizers

| Tool | GCC / Clang | Visual Studio | Detects |
| --- | --- | --- | --- |
| Warnings | `-Wall -Wextra` | `/W4` | suspicious constructs |
| AddressSanitizer | `-fsanitize=address` | `/fsanitize=address` | out-of-bounds access, dangling pointers |
| UBSanitizer | `-fsanitize=undefined` | `–` | overflow, division by zero |
| Static analysis | `clang-tidy, cppcheck` | `/analyze` | errors, without running the code |

{% hint style="success" %}
**Good practice.** Turn on the warnings from the first day and treat them as errors: `-Werror` or `/WX`.
{% endhint %}

AddressSanitizer is shown with real output in Lecture 10. Sanitizers slow the program down and are used during development and testing, not at the user's end.

### Integer overflow

{% code title="It looks correct" %}
```cpp
int average(int a, int b)
{
    return (a + b) / 2;
}
int main()
{
    cout << average(2'000'000'000, 2'000'000'000);
}
```
{% endcode %}

**Output:**

```text
runtime error: signed integer
overflow: 2000000000 + 2000000000 cannot
be represented in type 'int'
```

* This is the message from UBSanitizer

{% code title="A solution from the standard library (C++20)" %}
```cpp
cout << midpoint(2'000'000'000, 2'000'000'000);
```
{% endcode %}

**Output:**

```text
2000000000
```

* Overflow of a signed type is **undefined behaviour**
* Without a sanitizer the program usually prints a negative number without any message
* `std::midpoint` is from `<numeric>`

{% hint style="info" %}
**From practice.** The same mistake was present for years in widely used implementations of binary search: `(low + high) / 2`.
{% endhint %}

## Automated Tests

### Checks in the code

```cpp
double average(const vector<double>& v)
{
    assert(!v.empty());      // the caller's obligation
    double s = 0;
    for (double x : v) s += x;
    return s / v.size();
}
static_assert(sizeof(int) >= 4);  // at compile time
int main()
{
    cout << average({4, 6});
}
```

**Output:**

```text
5
```

| Means | What for? |
| --- | --- |
| `assert` | a **programmer's** mistake; switched off with `NDEBUG` |
| `static_assert` | a condition known at compile time |
| exception | an expected problem: missing file, wrong input |
| `optional`, `expected` | “there may be no result” |

{% hint style="danger" %}
**Warning.** Do not check user input with `assert`: in the release version the check is gone.
{% endhint %}

### Unit test

{% hint style="info" %}
**Definition.** A unit test executes a small part of the code with a **known input** and compares the result with the **expected** one.
{% endhint %}

* **Arrange** – the input data
* **Act** – the function
* **Assert** – the result

{% hint style="success" %}
**Good practice.** A function that only calculates and returns a result is easy to test. A function that reads from `cin` and writes to `cout` is hard to test. That is why we separate them (Lecture 6).
{% endhint %}

```cpp
bool isLeap(int y)
{
    return (y % 4 == 0 && y % 100 != 0)
        || y % 400 == 0;
}
int failed = 0;
void check(string_view name, bool ok)
{
    if (!ok) { failed++; cout << "FAIL " << name << endl; }
}
int main()
{
    check("2024",  isLeap(2024));
    check("2023", !isLeap(2023));
    check("1900", !isLeap(1900));
    check("2000",  isLeap(2000));
    cout << failed << " failed" << endl;
}
```

**Output:**

```text
0 failed
```

### What should we test?

| Input class | Value | Expected | What error does it catch? |
| --- | :---: | :---: | --- |
| Ordinary leap year | 2024 | yes | reversed condition |
| Ordinary non-leap year | 2023 | no | always returns “yes” |
| Century not divisible by 400 | 1900 | no | missed rule for 100 |
| Century divisible by 400 | 2000 | yes | missed rule for 400 |

* We divide the input into **classes** with the same behaviour and take a representative of each
* We add **boundaries**: 0, 1, last element, empty vector, largest value
* We add invalid input
* “Testing can show the presence of errors, but not their absence” (after Dijkstra)

### A testing library: GoogleTest

{% code title="tests.cpp" %}
```cpp
#include <gtest/gtest.h>
#include "leap.h"

TEST(IsLeap, DivisibleBy4)
{
    EXPECT_TRUE(isLeap(2024));
    EXPECT_FALSE(isLeap(2023));
}
TEST(IsLeap, Centuries)
{
    EXPECT_FALSE(isLeap(1900));
    EXPECT_TRUE(isLeap(2000));
}
```
{% endcode %}

| Check | Meaning |
| --- | --- |
| `EXPECT_EQ(a, b)` | a is equal to b |
| `EXPECT_NEAR(a, b, eps)` | floating-point numbers with a tolerance |
| `EXPECT_THROW(f(), T)` | throws an exception of type T |
| `ASSERT_...` | like EXPECT, but stops the test |

* The tests are discovered and executed automatically
* On failure the line, the expected value and the actual value are shown

{% hint style="info" %}
**Connection.** Alternatives: Catch2, doctest, Boost.Test. Visual Studio supports GoogleTest in the Test Explorer window.
{% endhint %}

### CMake and continuous integration

{% code title="CMakeLists.txt" %}
```text
cmake_minimum_required(VERSION 3.20)
project(leap CXX)
set(CMAKE_CXX_STANDARD 20)

add_library(leap leap.cpp)
add_executable(app main.cpp)
target_link_libraries(app leap)

include(FetchContent)
FetchContent_Declare(googletest URL
  https://github.com/google/googletest/archive/v1.18.0.zip)
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

enable_testing()
add_executable(tests tests.cpp)
target_link_libraries(tests leap GTest::gtest_main)
add_test(NAME tests COMMAND tests)
```
{% endcode %}

{% code title=".github/workflows/ci.yml" %}
```text
name: CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
      - run: cmake -B build
      - run: cmake --build build
      - run: ctest --test-dir build
```
{% endcode %}

* **CMake** describes the project independently of the development environment
* **CI**: on every push GitHub compiles and tests on a clean computer

### Test-driven development

{% hint style="info" %}
**Definition.** **TDD** (Test-Driven Development): first a test is written that fails, then the simplest code that makes it pass, and finally the code is improved.
{% endhint %}

<figure><img src="../assets/l14-13-1.png" alt="Cycle: red, green, refactor"><figcaption><p>Cycle: red, green, refactor</p></figcaption></figure>

* The test is an **exact statement** of the problem
* Improving the code (refactoring) is safe: the tests protect the behaviour
* Every error found is first turned into a test

{% hint style="danger" %}
**Warning.** Tests written only in order to pass give a false sense of security. Test the test: break the function on purpose and see whether it fails.
{% endhint %}

{% hint style="warning" %}
**Question.** When is TDD not suitable?
{% endhint %}

Sample answers: when exploring an unfamiliar technology, in graphic design, for a one-off script. The benefit of TDD compared with writing tests after the code is a matter of scientific debate; the established practice is to have automated tests.

## Secure Code

### The most dangerous weaknesses

| Rank | Code | Weakness | Where did we meet it? |
| :---: | --- | --- | --- |
| 2 | CWE-78 | A command to the operating system built from external input | this chapter |
| 9 | CWE-416 | Use of freed memory | Lecture 10 |
| 11 | CWE-20 | Missing input validation | Lectures 4, 5 and 9 |
| 12 | CWE-787 | Out-of-bounds write | Lectures 7 and 10 |
| 16 | CWE-122 | Overflow in dynamic memory | Lecture 10 |
| 19 | CWE-121 | Overflow in the stack | Lectures 7 and 8 |
| 20 | CWE-125 | Out-of-bounds read | Lecture 7 |

{% hint style="info" %}
**Source.** Selected rows from MITRE's CWE Top 25 for 2026. The ranking is based on 81,550 publicly described vulnerabilities.
{% endhint %}

First place goes to CWE-79 (cross-site scripting), typical of web applications. Five of the selected weaknesses are related to memory and are characteristic of C and C++.

### Validating external input

```cpp
optional<int> parseAge(string_view s)
{
    int x = 0;
    auto [end, err] = from_chars(s.data(),
                                 s.data() + s.size(), x);
    if (err != errc{} || end != s.data() + s.size())
        return nullopt;             // not an integer
    if (x < 0 || x > 130)
        return nullopt;             // makes no sense
    return x;
}
int main()
{
    for (string_view s : {"25", "25x", "-3", "99999999999"})
        if (auto a = parseAge(s)) cout << *a << " ok\n";
        else                      cout << s << " bad\n";
}
```

**Output:**

```text
25 ok
25x bad
-3 bad
99999999999 bad
```

{% hint style="info" %}
**Definition.** **External** input is any input the program did not create itself: keyboard, file, network, arguments.
{% endhint %}

* Check the **kind**, the **range** and the **length**
* Validate at the entrance to the program; further inside, the data is already valid
* Describe what is **allowed**, not what is forbidden
* `from_chars` throws no exceptions and detects overflow

### Command injection

{% code title="Vulnerable (CWE-78)" %}
```cpp
string name;
getline(cin, name);
system(("del " + name).c_str());
```
{% endcode %}

* The input `a.txt & shutdown /s` executes **two** commands
* The program has mixed up **data** and **code**

{% code title="Without a command interpreter" %}
```cpp
namespace fs = std::filesystem;
fs::path dir = "data", name = "../secret.txt";

if (name.has_parent_path())
    cout << "refused" << endl;
else
    fs::remove(dir / name);
```
{% endcode %}

**Output:**

```text
refused
```

* A library function instead of `system`
* Only a name is accepted, without a path (CWE-22)

{% hint style="success" %}
**Good practice.** The same principle applies to SQL queries and web pages: external input is never concatenated with code, but is passed separately as a parameter.
{% endhint %}

### C++ and memory safety

* In June 2025 NSA and CISA recommended languages that **ensure memory safety** in order to reduce vulnerabilities
* Examples of such languages are Rust, Go, C#, Java, Python and Swift
* The existing C++ code is enormous and will be maintained for a long time

{% hint style="warning" %}
**Question.** Should a new project today be started in C++? What does it depend on?
{% endhint %}

| Instead of | Use |
| --- | --- |
| `new` / `delete` | `vector`, `string`, `unique_ptr` |
| `char[]`, `strcpy` | `string`, `string_view` |
| pointer + length | `span` |
| `v[i]` with an external index | `v.at(i)` |
| `printf`, `scanf` | `cout`, `format`, `getline` |
| a manual loop with indices | a range-based loop, an algorithm |

{% hint style="info" %}
**Additional protection.** Compilers also have a **hardened mode** of the library. With GCC the bounds are checked even for `v[i]` if you compile with `-D_GLIBCXX_ASSERTIONS`.
{% endhint %}

## Programming with AI Assistants

### What we know from the data

{% columns %}
{% column width="50%" %}
{% hint style="info" %}
**Source.** Stack Overflow Developer Survey 2026. The survey is voluntary and is not representative of all programmers.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l14-18-1.png" alt="Chart: % of respondents"><figcaption><p>Chart: % of respondents</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

| Study | Result |
| --- | --- |
| Pearce et al., 2022 | 89 scenarios, 1689 programs from GitHub Copilot; about **40%** are vulnerable |
| Perry et al., 2023 | participants with an assistant write **less secure** code and more often believe it is secure |

{% hint style="danger" %}
**Warning.** Both studies used models from 2021–2022 and scenarios selected for security. The percentages cannot be transferred directly to today's tools.
{% endhint %}

{% hint style="success" %}
**Good practice.** The lasting conclusion: confidence does not replace checking.
{% endhint %}

Perry et al.: the participants who trusted the assistant less and worked more on their prompts produced code with fewer vulnerabilities (according to the abstract of the paper). Model: codex-davinci-002.

### A responsible workflow

<figure><img src="../assets/l14-19-1.png" alt="Describe, write tests, ask for a suggestion, understand, check, acknowledge"><figcaption><p>Describe, write tests, ask for a suggestion, understand, check, acknowledge</p></figcaption></figure>

| Weak prompt | Better prompt |
| --- | --- |
| “Write a program for grades.” | “A C++20 function `optional<double> average(span<const double>)`. For empty input it returns `nullopt`.” |
| “It doesn't work, fix it.” | “For input 1900 I expect `false`, I get `true`. Explain the cause before you propose a fix.” |
| “Give me the solution.” | “Give me a hint for the next step, without code.” |

{% hint style="success" %}
**Good practice.** A rule: do not submit code that you cannot explain line by line.
{% endhint %}

### Find the mistakes

{% code title="A suggestion that looks confident" %}
```cpp
// Returns the average grade and the highest grade
pair<double, double> stats(vector<double> g)
{
    double sum = 0;
    double best = 0;
    for (int i = 0; i <= g.size(); i++)
    {
        sum += g[i];
        if (g[i] > best) best = g[i];
    }
    return {sum / g.size(), best};
}
```
{% endcode %}

{% hint style="warning" %}
**Problem.** Work in pairs for 5 minutes. The code compiles. Find at least three problems and write a test for each.
{% endhint %}

* What happens in the last iteration of the loop?
* What happens with an empty vector?
* How much memory is copied when the function is called?
* What does `-Wall` warn about?

{% hint style="info" %}
**Connection.** The example was composed for this exercise, with mistakes typical of both human-written and generated code.
{% endhint %}

ANSWERS 1. i \<= g.size() reads out of bounds (CWE-125). 2. With an empty vector: division by zero and reading g[0]. 3. The vector is copied; const& or span is needed. 4. Comparison of a signed with an unsigned type (-Wsign-compare). 5. best = 0 is wrong with negative values – not a problem for grades, but it is for a general function.

### The corrected version

```cpp
struct Stats { double average, best; };

optional<Stats> stats(span<const double> g)
{
    if (g.empty()) return nullopt;
    double sum = 0;
    for (double x : g) sum += x;
    return Stats{sum / g.size(), ranges::max(g)};
}
int main()
{
    vector<double> g = {5, 6, 4};
    if (auto s = stats(g))
        cout << s->average << " " << s->best << endl;
    cout << stats({}).has_value() << endl;
}
```

**Output:**

```text
5 6
0
```

| Problem | Solution |
| --- | --- |
| out-of-bounds read | range-based loop |
| division by zero | `optional` for empty input |
| unnecessary copy | `span` |
| unclear result from `pair` | a structure with names |
| initial maximum of 0 | `ranges::max` |

* Every fix corresponds to a specific test

### Ethics and academic integrity

* **Authorship** – State which tool you used and for what. Follow the rules of the lecturer and the university.
* **Responsibility** – You are responsible for the submitted code, not the assistant.
* **Confidentiality** – Do not send personal data, passwords, keys or other people's code without permission.
* **Licences** – The suggested code may repeat somebody else's. Check the licence of the libraries you use.
* **Learning** – First try on your own. The ability to read and fix code is built through practice.
* **Checking** – The assistant may invent a non-existent function or library. Verify against the documentation.

{% hint style="warning" %}
**Question.** Where is the boundary between “help with learning” and “somebody else solving it for me”?
{% endhint %}

## Practice

### Improving code

{% code title="Before" %}
```cpp
int f(int a[], int n)
{
    int x = 0;
    for (int i = 0; i < n; i++)
        if (a[i] > 99)
            if (a[i] < 1000)
                x = x + 1;
    return x;
}
```
{% endcode %}

{% code title="After" %}
```cpp
bool isThreeDigit(int x)
{
    return x >= 100 && x <= 999;
}
int countThreeDigit(span<const int> v)
{
    return ranges::count_if(v, isThreeDigit);
}
```
{% endcode %}

* **Refactoring**: a better structure with the same behaviour
* The names explain the intention, each function does one thing, the nested conditions disappear
* Work in small steps: change, tests, commit in Git

### Code review checklist

| Area | Questions |
| --- | --- |
| Correctness | Does it solve exactly the given problem? What happens with empty, zero and boundary input? |
| Memory | Who owns the resource? Is there an index out of bounds? |
| Security | Is the external input validated? Is it concatenated with a command or a query? |
| Readability | Are the names clear? Can the function be described in one sentence? |
| Tests | Is there a test for every error found? Does it fail if we break the code? |
| History | Does the commit message describe why the change was made? |

{% hint style="success" %}
**Good practice.** The review is about the code, not its author. Use the same checklist for your own code, for a colleague's code and for a suggestion from an assistant.
{% endhint %}

### Project: from a problem to a quality product

{% hint style="warning" %}
**Assignment.** A team of two or three creates a console application of their choice: a library, a cash register, a tournament, a grade book.
{% endhint %}

* A GitHub repository with at least three branches and pull requests
* Classes that keep their invariants and STL containers
* Data in a file, with input validation
* At least 10 unit tests and automatic checking on GitHub
* A short note: where and how an AI assistant was used

| Criterion | Weight | Excellent performance |
| --- | :---: | --- |
| Functionality | 30% | solves the assignment, without crashes |
| Structure | 25% | clear classes and functions |
| Tests | 20% | boundaries and invalid input |
| Teamwork | 15% | history, code review |
| Defence | 10% | everyone explains every line |

## Exercises

### Extend earlier exercises

| No. | Exercise | What should you change? |
| :---: | --- | --- |
| 15 | Area and perimeter | A test for a circle with r = 1: the expected circumference is 6.28 |
| 27 | Prime numbers | A test for 1: “not prime” is expected |
| 36 | Power of two | A test for n = 0: 1 is expected |
| 42 | Minimum and maximum | A test with numbers greater than 1000 |
| 45 | Sorting | A test with n = 0, n = 1 and n > 100 |

{% hint style="warning" %}
**Question.** Break each program on purpose in one place. Which test catches the error?
{% endhint %}

Sample changes: in 15 a factor of 4 instead of 2; in 27 a loop from 1; in 36 the base case n == 1; in 42 initial values 1000 and −1000; in 45 the check for n removed. Before testing, move the calculation into a function.

## Knowledge Check

### Review Questions

1. Which tool detects a write outside the bounds of an array?
2. What are the three parts of a unit test?
3. Why are 1900 and 2000 good tests for a leap year?
4. Why is `assert` unsuitable for user input?
5. How is command injection avoided?
6. Who is responsible for an error in code proposed by an AI assistant?

<details>

<summary>Answers</summary>

1. AddressSanitizer (at run time); sometimes also a warning or static analysis.
2. Arrange, act, assert.
3. They test the rules for divisibility by 100 and by 400.
4. It is switched off with NDEBUG in the release version.
5. No system with external input; using library functions and parameters.
6. The person who accepted and submitted it.

</details>

### Independent Work and Discussion

**Independent work**

* Write a table of tests for the function “grade from points” and implement it.
* Compile an old problem of yours with warnings and sanitizers (`-fsanitize=address,undefined`) and describe the result.
* Add GitHub Actions to a repository of yours and make the check fail and then pass.
* Ask an assistant for a solution to a familiar problem and evaluate it using the review checklist.

**Discussion questions**

* Can tests replace human review, and vice versa?
* Which programming skills become more important with AI assistants?

## Summary

* **Errors** – Reproduce, simplify, hypothesise, check, fix, add a test.
* **Tests** – Input classes and boundaries; automatically on every change.
* **Security** – External input is validated and is not mixed with code.
* **AI assistants** – They make suggestions, but the understanding, the checking and the responsibility are ours.

{% hint style="info" %}
**Next.** End of the course – presentation and defence of the projects.
{% endhint %}

## References

1. MITRE. 2026 CWE Top 25 Most Dangerous Software Weaknesses. https://cwe.mitre.org/top25/
2. NSA, CISA. Memory Safe Languages: Reducing Vulnerabilities in Modern Software Development, 24 June 2025. https://www.cisa.gov/resources-tools/resources/memory-safe-languages-reducing-vulnerabilities-modern-software-development
3. Pearce, H. et al. Asleep at the Keyboard? Assessing the Security of GitHub Copilot’s Code Contributions. IEEE S&P, 2022, 754–768. https://doi.org/10.1109/SP46214.2022.9833571
4. Perry, N. et al. Do Users Write More Insecure Code with AI Assistants? ACM CCS, 2023, 2785–2799. https://doi.org/10.1145/3576915.3623157
5. Prather, J. et al. The Robots Are Here: Navigating the Generative AI Revolution in Computing Education. ITiCSE-WGR, 2023, 108–159. https://doi.org/10.1145/3623762.3633499
6. Stack Overflow. 2026 Developer Survey: AI. https://survey.stackoverflow.co/2026/ai
7. Google. GoogleTest User’s Guide. https://google.github.io/googletest/
8. LLVM Project. AddressSanitizer. https://clang.llvm.org/docs/AddressSanitizer.html
9. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
