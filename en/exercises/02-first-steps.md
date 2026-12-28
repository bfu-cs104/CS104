---
description: Exercises 01–03
---

# First Steps

The theory for these exercises is in [chapter 2](../lectures/02-first-steps.md). Try on your own first: the problem statement and the example are enough, and the solution is hidden below them.

## 01. Hello, world! <a href="#upr-01" id="upr-01"></a>

**Output:** the text Hello World on the screen.

**Sample run**:

```text
Hello World
```

<details>

<summary>Solution</summary>

{% code title="01_hello.cpp" lineNumbers="true" %}
```cpp
// Input and output library (cin, cout)
#include<iostream>
// Allows us to write cout instead of std::cout
using namespace std;
// Main function: program execution starts here
int main()
{
    // Print text; endl moves to a new line
    cout << "Hello World" << endl;
    // Return 0 to the operating system: the program finished successfully
    return 0; 
}
```
{% endcode %}

</details>

## 02. Sum of two integers <a href="#upr-02" id="upr-02"></a>

**Input:** two integers a and b.

**Output:** the sum a+b.

**Sample run**:

```text
a=5
b=7
a+b=12
```

<details>

<summary>Solution</summary>

{% code title="02_sum.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Variables for the two integers
    int a,b;

    // Read the first number
    cout << "a=";
    cin >> a;

    // Read the second number
    cout << "b=";
    cin >> b;

    // Calculate and print the sum
    cout << "a+b=" << a+b << endl;

    return 0;
}
```
{% endcode %}

</details>

## 03. Perimeter and area of a rectangle <a href="#upr-03" id="upr-03"></a>

**Input:** the sides a and b (integers).

**Output:** the perimeter p and the area s.

**Sample run**:

```text
a=3
b=4
p=14
s=12
```

<details>

<summary>Solution</summary>

{% code title="03_rectangle.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Sides of the rectangle
    int a,b;

    // Read the sides
    cout << "a=";
    cin >> a;
    cout << "b=";
    cin >> b;

    // Perimeter: P = 2(a + b)
    int p = 2 * (a+b);
    // Area: S = a * b
    int s = a * b;

    // Print the results
    cout << "p=" << p << endl;
    cout << "s=" << s << endl;
    
    return 0;
}
```
{% endcode %}

</details>
