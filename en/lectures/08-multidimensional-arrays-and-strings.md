---
description: >-
  A matrix arranges data in rows and columns, and a string holds text. Both work with indices, just like an ordinary array.
layout:
  width: wide
---

# Multidimensional Arrays and Strings

## Learning Objectives

* Represent and process tabular data
* Process text with `std::string`

After this chapter, the reader:

* describes a matrix by its number of rows and columns
* traverses a matrix with nested loops
* calculates the sum and the product of matrices
* explains the difference between character, byte and encoding
* compares `char[]` and `std::string` in terms of safety and convenience
* composes a program for text analysis

{% hint style="info" %}
**Prerequisites.** Lectures 5 and 7 – nested loops and one-dimensional arrays.
{% endhint %}

## Matrices

### Matrices

{% columns %}
{% column width="50%" %}
{% hint style="info" %}
**Definition.** A two-dimensional array (matrix) is a table of elements of the same type, arranged in rows and columns and accessible by **two** indices.
{% endhint %}

* The dimensions are written as **rows × columns**: 4 × 5 means 4 rows and 5 columns
* The number of elements is their product: 4 · 5 = 20
* With an equal number of rows and columns the matrix is **square**, otherwise it is **rectangular**

{% hint style="info" %}
**Example.** An image, a chessboard, a spreadsheet, a game map, the weights of a neural network.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l08-03-1.png" alt="A square 3-by-3 matrix with indices and highlighted diagonals"><figcaption><p>A square 3-by-3 matrix with indices and highlighted diagonals</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### Declaration and layout in memory

```cpp
int A[3][3] = { {1, 2, 3},
                {4, 5, 6},
                {7, 8, 9} };
cout << A[1][2] << endl;   // row 1, column 2
int trace = 0;
for (int i = 0; i < 3; i++) trace += A[i][i];
cout << trace << endl;     // main diagonal
```

**Output:**

```text
6
15
```

<figure><img src="../assets/l08-04-1.png" alt="The rows of the matrix are stored consecutively in memory"><figcaption><p>The rows of the matrix are stored consecutively in memory</p></figcaption></figure>

* The rows are stored one after another (row-major)
* An outer loop over the rows and an inner loop over the columns traverse the memory sequentially

{% hint style="success" %}
**Good practice.** With large matrices, traversal by rows is usually noticeably faster, because it makes use of the processor cache.
{% endhint %}

### Rectangular matrix: input and output

{% code title="Input 1 2 3 40 50 60" %}
```cpp
constexpr int ROWS = 2, COLS = 3;
int B[ROWS][COLS] = {};

for (int i = 0; i < ROWS; i++)
    for (int j = 0; j < COLS; j++)
        cin >> B[i][j];

for (int i = 0; i < ROWS; i++)
{
    for (int j = 0; j < COLS; j++)
        cout << setw(4) << B[i][j];
    cout << endl;          // end of the row
}
```
{% endcode %}

**Output:**

```text
   1   2   3
  40  50  60
```

* The outer loop selects the row, the inner one – the column
* `setw(4)` aligns the numbers in columns (`<iomanip>`)
* The named constants `ROWS` and `COLS` protect against swapped bounds

{% hint style="danger" %}
**Warning.** `B[i, j]` is not `B[i][j]`. Up to C++20 this compiles with a different meaning, and since C++23 the `[ ]` operator can take several arguments only for user-defined types.
{% endhint %}

### Multiplying a matrix by a number

<figure><img src="../assets/l08-06-1.png" alt="Matrix A times 2 gives matrix B"><figcaption><p>Matrix A times 2 gives matrix B</p></figcaption></figure>

* Every element is multiplied separately: bᵢⱼ = k · aᵢⱼ
* The dimensions of the result are the same

```cpp
int A[3][3] = {{1,2,3}, {4,5,6}, {7,8,9}};
int B[3][3] = {};
int k = 2;
for (int i = 0; i < 3; i++)
{
    for (int j = 0; j < 3; j++)
    {
        B[i][j] = k * A[i][j];
        cout << B[i][j] << '\t';
    }
    cout << '\n';
}
```

**Output:**

```text
2       4       6
8       10      12
14      16      18
```

### Sum of two matrices

<figure><img src="../assets/l08-07-1.png" alt="Element-wise sum of matrices A and B"><figcaption><p>Element-wise sum of matrices A and B</p></figcaption></figure>

* The elements in the same positions are added: cᵢⱼ = aᵢⱼ + bᵢⱼ
* The matrices must have **the same dimensions**
* The element-wise **product** cᵢⱼ = aᵢⱼ · bᵢⱼ is called the Hadamard product (exercise 49)

```cpp
int A[3][3] = {{1,2,3}, {4,5,6}, {7,8,9}};
int B[3][3] = {{9,8,7}, {6,5,4}, {3,2,1}};
int C[3][3] = {};
for (int i = 0; i < 3; i++)
{
    for (int j = 0; j < 3; j++)
    {
        C[i][j] = A[i][j] + B[i][j];
        cout << C[i][j] << ' ';
    }
    cout << '\n';
}
```

**Output:**

```text
10 10 10
10 10 10
10 10 10
```

### Matrix product

<figure><img src="../assets/l08-08-1.png" alt="Product of two 2-by-2 matrices: row by column"><figcaption><p>Product of two 2-by-2 matrices: row by column</p></figcaption></figure>

* cᵢⱼ is the sum of the products of the elements of **row i** of A and **column j** of B
* (m × n) · (n × p) = (m × p): the inner dimensions match
* It is not commutative: A·B ≠ B·A

{% hint style="info" %}
**Artificial intelligence.** Training neural networks consists mostly of such multiplications; graphics processors perform them in parallel.
{% endhint %}

{% code title="Three nested loops: O(n³)" %}
```cpp
constexpr int N = 2;
int A[N][N] = {{1, 2}, {3, 4}};
int B[N][N] = {{5, 6}, {7, 8}};
int C[N][N] = {};
for (int i = 0; i < N; i++)
    for (int j = 0; j < N; j++)
        for (int k = 0; k < N; k++)
            C[i][j] += A[i][k] * B[k][j];

for (auto& row : C)
{
    for (int x : row) cout << x << ' ';
    cout << '\n';
}
```
{% endcode %}

**Output:**

```text
19 22
43 50
```

### A matrix whose size is entered by the user

{% code title="Input 2 3  1 2 3  4 5 6" %}
```cpp
int rows = 0, cols = 0;
cin >> rows >> cols;
vector<vector<int>> M(rows, vector<int>(cols, 0));

for (auto& row : M)
    for (int& x : row)
        cin >> x;

for (const auto& row : M)
{
    int sum = 0;
    for (int x : row) sum += x;
    cout << sum << endl;     // sum by rows
}
```
{% endcode %}

**Output:**

```text
6
15
```

* `vector<vector<int>>` is a vector whose elements are rows
* The size can be entered at run time

{% hint style="success" %}
**Modern approach.** `std::mdspan` (C++23) gives a multidimensional view of a one-dimensional array and is preferred in numerical computing. Support depends on the version of the standard library.
{% endhint %}

{% hint style="warning" %}
**Question.** How would you calculate the sums by **columns**?
{% endhint %}

## Characters and Encoding

### Characters and the ASCII table

|   | +0 | +1 | +2 | +3 | +4 | +5 | +6 | +7 | +8 | +9 | +A | +B | +C | +D | +E | +F |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 0x20 | ␣ | ! | " | # | $ | % | & | ' | ( | ) | \* | + | , | - | . | / |
| 0x30 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | : | ; | \< | = | > | ? |
| 0x40 | @ | A | B | C | D | E | F | G | H | I | J | K | L | M | N | O |
| 0x50 | P | Q | R | S | T | U | V | W | X | Y | Z | [ | \ | ] | ^ | \_ |
| 0x60 | ` | a | b | c | d | e | f | g | h | i | j | k | l | m | n | o |
| 0x70 | p | q | r | s | t | u | v | w | x | y | z | { | \| | } | ~ | DEL |

```cpp
char c = 'A';
cout << int(c) << " " << char(c + 1) << endl;
cout << char('a' - 'A' + 'D') << endl;   // lower-case letter
cout << '7' - '0' << endl;               // digit to number
```

**Output:**

```text
65 B
d
7
```

* ASCII encodes 128 characters with numbers from 0 to 127
* Codes 0–31 and 127 are control characters, e.g. 10 = `\n`, 9 = `\t`
* The code is the start of the row plus the column: `A` = 0x40 + 1 = 65

### Cyrillic and Unicode

* ASCII contains no Cyrillic. **Unicode** assigns a number to every character, and **UTF-8** stores it in 1 to 4 bytes
* A Latin letter takes 1 byte, a Bulgarian (Cyrillic) one – 2 bytes
* UTF-8 is compatible with ASCII and is the main encoding on the Internet

| Character | Number | Bytes in UTF-8 |
| :---: | :---: | :---: |
| A | `U+0041` | `41` |
| Я | `U+042F` | `D0 AF` |
| € | `U+20AC` | `E2 82 AC` |

{% code title="size() counts bytes, not letters" %}
```cpp
string s = "Яна";
cout << s.size() << endl;
```
{% endcode %}

**Output:**

```text
6
```

{% hint style="success" %}
**Cyrillic in the console.** Save your files in UTF-8. On Windows run `chcp 65001` in the terminal, and with MSVC compile with `/utf-8`.
{% endhint %}

{% hint style="danger" %}
**Warning.** Traversing Cyrillic text character by character with `char` splits the letters in two. Libraries such as ICU are used for such tasks.
{% endhint %}

RFC 3629 defines UTF-8. The bytes in the table can be checked with a hex editor.

## Character Strings

### Two ways of representing a string

<figure><img src="../assets/l08-12-1.png" alt="The string Hello in an array of six characters with a terminating null"><figcaption><p>The string Hello in an array of six characters with a terminating null</p></figcaption></figure>

```cpp
char a[] = "Hello";        // 6 elements
const char* p = "Hello";   // read-only
string s = "Hello";        // a class from <string>
cout << sizeof(a) << " " << s.size() << p[0];
```

**Output:**

```text
6 5H
```

{% code title="Does not compile" %}
```cpp
char t[5] = "Hello";  // no room for \0
```
{% endcode %}

|   | char[ ] | std::string |
| --- | --- | --- |
| Size | fixed | grows automatically |
| Comparison | `strcmp(a, b)` | `a == b` |
| Concatenation | `strcat`: risky | `a + b` |
| Copying | `strcpy`: risky | `a = b` |
| Recommendation | compatibility with C | **by default** |

{% hint style="danger" %}
**Warning.** `strcpy` and `strcat` do not check whether there is enough room. Buffer overflow is one of the classic vulnerabilities (CWE-121, CWE-122).
{% endhint %}

### Functions for working with strings

| Action | std::string | Classic version (\<cstring>) |
| --- | --- | --- |
| Length | `s.size()` | `strlen(a)` |
| Comparison | `s == t, s < t` | `strcmp(a, b) == 0` |
| Concatenation | `s + t, s += t` | `strcat(a, b)` |
| Copying | `s = t` | `strcpy(a, b)` |
| Substring | `s.substr(0, 4)` | `strncpy` |
| Searching | `s.find("ab"), s.contains("ab")` | `strstr(a, "ab")` |
| Reading a whole line | `getline(cin, s)` | `cin.getline(a, size)` |
| Number ↔ string | `stoi(s), stod(s), to_string(x)` | `atoi(a)` |

{% hint style="danger" %}
**Warning.** `find` returns a position, or `string::npos` when there is no match. `contains` is from C++23, and `starts_with` and `ends_with` – from C++20.
{% endhint %}

### Reading and processing a string

{% code title="Input: Ivan Petrov" %}
```cpp
string name;
getline(cin, name);              // a whole line
cout << name.size() << endl;
cout << name.substr(0, 4) << endl;

size_t pos = name.find(' ');
if (pos != string::npos)
    cout << name.substr(pos + 1) << endl;

for (char& c : name)
    c = toupper(static_cast<unsigned char>(c));
cout << name << endl;
```
{% endcode %}

**Output:**

```text
11
Ivan
Petrov
IVAN PETROV
```

* `cin >> name` reads up to the first space, `getline` – to the end of the line
* `substr(start, count)` returns a substring
* `toupper` changes only Latin letters

{% hint style="danger" %}
**Warning.** After `cin >> n` a new line remains in the buffer and the next `getline` reads an empty string. Solution: `cin >> ws` before `getline`.
{% endhint %}

### Case study: checking for a palindrome

* A palindrome reads the same from left to right and from right to left: `level`, `radar`
* The first and the last character are compared, then the second and the second-to-last

<figure><img src="../assets/l08-15-1.png" alt="The word radar with pairs of equal letters"><figcaption><p>The word radar with pairs of equal letters</p></figcaption></figure>

{% hint style="warning" %}
**Question.** How should the function be changed so that it ignores spaces and capital letters?
{% endhint %}

```cpp
bool isPalindrome(const string& s)
{
    int left = 0;
    int right = static_cast<int>(s.size()) - 1;
    while (left < right)
    {
        if (s[left] != s[right]) return false;
        left++;
        right--;
    }
    return true;
}
int main()
{
    cout << isPalindrome("radar")
         << isPalindrome("array") << endl;
}
```

**Output:**

```text
10
```

static\_cast\<int> is needed: size() has an unsigned type, and for an empty string size() - 1 would become a huge number.

### Practical application: letter frequency

{% columns %}
{% column width="50%" %}
```cpp
string text = "to be or not to be";
int count[26] = {};
for (char c : text)
    if (c >= 'a' && c <= 'z')
        count[c - 'a']++;

for (int i = 0; i < 26; i++)
    if (count[i] > 0)
        cout << char('a' + i) << ":"
             << count[i] << " ";
```

**Output:**

```text
b:2 e:2 n:1 o:4 r:1 t:3
```
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l08-16-1.png" alt="Chart: frequency"><figcaption><p>Chart: frequency</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

* The array `count` contains a counter for every letter
* The method is used in decryption, compression and language recognition

## Exercises

### Exercises for This Lecture

| No. | Problem | File | What is practised? |
| --- | --- | --- | --- |
| [46](../exercises/10-multidimensional-arrays.md#upr-46) | Sorting a matrix | `46_bubble_sort_v2.cpp` | four nested loops |
| [47](../exercises/10-multidimensional-arrays.md#upr-47) | Multiplying a matrix by a number | `47_matrix_number.cpp` | traversal by rows and columns |
| [48](../exercises/10-multidimensional-arrays.md#upr-48) | Sum of two matrices | `48_sum_of_matrix.cpp` | corresponding elements |
| [49](../exercises/10-multidimensional-arrays.md#upr-49) | Hadamard product | `49_adamar.cpp` | corresponding elements |
| [50](../exercises/10-multidimensional-arrays.md#upr-50) | Matrix product | `50_matrix_multiplication.cpp` | three nested loops |

* For the same matrices, files 49 and 50 give different results – explain why
* Rework file 50 for rectangular matrices with dimensions m × n and n × p

File 49 multiplies the elements in the same positions, and file 50 – row by column.

## Knowledge Check

### Review Questions

1. How many elements does a 4 × 5 matrix have, and what is the last valid index?
2. What are the dimensions of the product (2 × 3) · (3 × 4)?
3. Why is `char t[5] = "Hello";` an error?
4. What does `"Hello"s.substr(1, 3)` return?
5. Why is `string("Яна").size()` equal to 6?
6. What is the difference between `cin >> s` and `getline(cin, s)`?

<details>

<summary>Answers</summary>

1. 20 elements; [3][4].
2. 2 × 4.
3. Room is needed for the terminating null – 6 elements.
4. ell.
5. Every Cyrillic letter takes 2 bytes in UTF-8.
6. The first reads up to a space, the second – to the end of the line.

</details>

### Independent Work and Discussion

**Independent work**

* Transpose an n × m matrix and check the result with (Aᵀ)ᵀ = A.
* Check whether a square matrix is a magic square.
* Count the words in a sentence and find the longest one.
* Caesar cipher: shift the Latin letters by k positions and write a decryption function.

**Discussion questions**

* When would it be a mistake to count the length of a text in bytes?
* Why is the Caesar cipher not secure?

## Summary

* **Matrices** – Two indices, two nested loops; row × column.
* **Operations** – By a number, sum, row-by-column product.
* **Characters** – ASCII is a subset of UTF-8; Cyrillic letters take 2 bytes.
* **Strings** – `std::string` by default; `char[]` – when compatibility is needed.

{% hint style="info" %}
**Next.** Lecture 9 – how to keep data after the program ends.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
3. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
4. Yergeau, F. UTF-8, a transformation format of ISO 10646. RFC 3629, 2003. https://doi.org/10.17487/RFC3629
5. MITRE. 2026 CWE Top 25 Most Dangerous Software Weaknesses. https://cwe.mitre.org/top25/
6. Lippman, S., Lajoie, J., Moo, B. C++ Primer, 5th ed. Addison-Wesley, 2012.
