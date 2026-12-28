---
description: Exercises 24–33
---

# Nested Loops and Sequences

The theory for these exercises is in [chapter 5](../lectures/05-loops.md). Try on your own first: the problem statement and the example are enough, and the solution is hidden below them.

## 24. Three-digit multiples of 3 and 5 <a href="#upr-24" id="upr-24"></a>

**Output:** the numbers themselves and their sum.

**Sample run**:

```text
105 120 135 150 165 180 195 210 225 240 255 270 285 300 315 330 345 360 375 390 405 420 435 450 465 480 495 510 525 540 555 570 585 600 615 630 645 660 675 690 705 720 735 750 765 780 795 810 825 840 855 870 885 900 915 930 945 960 975 990
32850
```

<details>

<summary>Solution</summary>

{% code title="24_three_digit.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main () 
{
    // Accumulate the sum
    int sum = 0;

    // Go through all three-digit numbers
    for (int i = 100; i <= 999; i++)
    {
        // The number must be divisible by both 3 and 5
        if (i % 3 == 0 && i % 5 == 0)
        {
            sum = sum + i;
            cout << i << " ";
        }        
    }
    // Print the sum on a new line
    cout << endl << sum << endl;
    return 0;   
}
```
{% endcode %}

</details>

## 25. Four-digit numbers with equal sums of the digit pairs <a href="#upr-25" id="upr-25"></a>

**Output:** the numbers for which tens + units = thousands + hundreds, and their sum.

**Sample run** (shortened):

```text
1001 1010 1102 1111 1120 1203 1212 1221 1230 1304 1313 1322 1331 1340 1405 1414 1423 1432 1441 1450 1506 1515 … 9797 9889 9898 9999
The sum of the numbers is: 3314850
```

<details>

<summary>Solution</summary>

{% code title="25_four_digit_sum.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main () 
{
    // Accumulate the sum
    int sum = 0;
    // Go through all four-digit numbers
    for (size_t i = 1000; i <= 9999; i++)
    {
        // Extract the digits: i4 is the thousands, i1 is the units
        int i4 = (i/1000) % 10;
        int i3 = (i/100) % 10;
        int i2 = (i/10) % 10;
        int i1 = (i/1) % 10;

        // Compare the two sums
        if((i1+i2)==(i3+i4))
        {
            cout << i << " ";
            sum = sum + i;
        }
    }
    // Print the sum on a new line
    cout << endl << "The sum of the numbers is: " << sum << endl;
    return 0;
}
```
{% endcode %}

</details>

## 26. Fibonacci sequence up to a given number <a href="#upr-26" id="upr-26"></a>

**Input:** n.

**Output:** the Fibonacci numbers smaller than n.

**Remark:** the first two ones are always printed.

**Sample run**:

```text
50
1 1 2 3 5 8 13 21 34
```

<details>

<summary>Solution</summary>

{% code title="26_fibonacci.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main ()
{
    // Upper limit
    int n;
    cin>>n;
    // The first two numbers and their sum
    int a = 1, b =1, c = a + b;
    cout << a << " " << b << " ";
    // While the next number is below the limit
    while (c<n)
    {
        cout << c << " ";
        // Move one position forward in the sequence
        a = b;
        b = c;
        c = a + b;
    }
    return 0;
}
```
{% endcode %}

</details>

## 27. Prime numbers up to a given number <a href="#upr-27" id="upr-27"></a>

**Input:** n.

**Output:** the prime numbers from 2 to n.

The check can stop at j \* j \<= i (see Lecture 5).

**Sample run**:

```text
30
2 3 5 7 11 13 17 19 23 29
```

<details>

<summary>Solution</summary>

{% code title="27_primes.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main ()
{
    // Upper limit
    int n;
    cin>>n;
    // Check every number from 2 to n; the number 1 is not prime by definition
    for (int i = 2; i <= n; i++)
    {
        // Assume that the number is prime
        bool isPrime = true;
        // Look for a divisor between 2 and i - 1
        for (int j = 2; j < i; j++)
        {
            // A divisor has been found: the number is not prime
            if (i % j == 0)
            {
                isPrime = false;
            }
        }
        // Print only the prime numbers
        if (isPrime) cout << i << " ";
    }
    return 0;
}
```
{% endcode %}

</details>

## 28. The sequence An = 1 / n <a href="#upr-28" id="upr-28"></a>

**Input:** n.

**Output:** the first n terms of the sequence.

**Sample run**:

```text
5
1
0.5
0.333333
0.25
0.2
```

<details>

<summary>Solution</summary>

{% code title="28_an1.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main ()
{
    // Number of terms
    float n = 0;
    cin >> n;
    // Calculate every term
    for(int i = 1;i <= n;i++)
    {
      // 1.0 is a floating-point number, so the division is not integer division
      cout << 1.0/i << endl;
    }
   return 0;
}
   
```
{% endcode %}

</details>

## 29. The sequence An = 1 / (n^2) <a href="#upr-29" id="upr-29"></a>

**Input:** n.

**Output:** the first n terms of the sequence.

**Sample run**:

```text
5
1
0.25
0.111111
0.0625
0.04
```

<details>

<summary>Solution</summary>

{% code title="29_an2.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main ()
{
    // Number of terms
    float n = 0;
    cin >> n;
    // Calculate every term
    for(int i = 1;i <= n;i++)
    {
      // 1.0 is a floating-point number, so the division is not integer division
      cout << 1.0/(i*i) << endl;
    }
   return 0;
}
   
```
{% endcode %}

</details>

## 30. The sequence An = (1 + 1/n)^n <a href="#upr-30" id="upr-30"></a>

**Input:** n.

**Output:** the first n terms of the sequence.

As n grows, the terms approach the number e = 2.71828...

**Sample run**:

```text
5
2
2.25
2.37037
2.44141
2.48832
```

<details>

<summary>Solution</summary>

{% code title="30_an3.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Mathematical functions: pow
#include<cmath>
using namespace std;
int main ()
{
    // Number of terms
    float n = 0;
    cin >> n;
    // Calculate every term
    for(int i = 1;i <= n;i++)
    {
      cout << pow((1.0+1.0/i),i) << endl;
    }
   return 0;
}
   
```
{% endcode %}

</details>

## 31. The sum f = x^1 + x^2 + ... + x^n <a href="#upr-31" id="upr-31"></a>

**Input:** x and n.

**Output:** the value of f.

**Sample run**:

```text
2 5
62
```

<details>

<summary>Solution</summary>

{% code title="31_f1.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Mathematical functions: pow
#include<cmath>
using namespace std;
int main ()
{
    // Number of terms and base
    int n, x;
    // Accumulate the sum
    int sum = 0;
    cin >> x >> n;
    // Add x to the power of i, one after another
    for(int i = 1;i <= n;i++)
    {
      sum = sum + (pow(x, i));
    }
    // Print the result
    cout << sum << endl;
    return 0;
}
   
```
{% endcode %}

</details>

## 32. The alternating sum f = -x^1 + x^2 - x^3 + ... <a href="#upr-32" id="upr-32"></a>

**Input:** x and n.

**Output:** the sum of (-1)^k \* x^k for k from 1 to n.

**Sample run**:

```text
2 5
-22
```

<details>

<summary>Solution</summary>

{% code title="32_f2.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Mathematical functions: pow
#include<cmath>
using namespace std;
int main ()
{
    // Number of terms and base
    int n, x;
    // Accumulate the sum
    int sum = 0;
    cin >> x >> n;
    for(int i = 1;i <= n;i++)
    {
      // pow(-1, i) changes the sign: minus for odd i, plus for even i
      sum = (sum + (pow((-1),i) * pow(x,i)));
    }
    // Print the result
    cout << sum << endl;
    return 0;
}
```
{% endcode %}

</details>

## 33. Pascal's triangle <a href="#upr-33" id="upr-33"></a>

**Input:** the number of rows.

**Output:** the triangle, centred.

**Sample run**:

```text
Pascal Triangle Program
Enter the number of rows: 5
                  1
               1    1
            1    2    1
         1    3    3    1
      1    4    6    4    1
```

<details>

<summary>Solution</summary>

{% code title="33_pascal.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
// Output formatting: setw
#include <iomanip>
using namespace std;

int main()
{
    // nOfRows: number of rows; rows and cols: current row and column;
    // value: current number; nOfSpace: counter of the indents
    int nOfRows, cols, rows, value, nOfSpace;

    // Input
    cout << "Pascal Triangle Program\n";
    cout << "Enter the number of rows: ";
    cin >> nOfRows;

    // Outer loop: over the rows
    for (rows = 0; rows < nOfRows; rows++)
    {
        // Every row starts with 1
        value = 1;

        // Left indent: decreases with every following row
        for (nOfSpace = 0; nOfSpace < nOfRows - rows; nOfSpace++)
        {
            cout << setw(3) << " ";
        }

        // Inner loop: the numbers in the row
        for (cols = 0; cols <= rows; cols++)
        {
            // setw(3) aligns the numbers to the same width
            cout << " " << setw(3) << value << " ";

            // The next number in the row is obtained from the previous one:
            // C(n, k+1) = C(n, k) * (n - k) / (k + 1)
            value = value * (rows - cols) / (cols + 1);
        }

        // End of the row
        cout << endl;
    }
    cout << endl;
    return 0;
}
```
{% endcode %}

</details>
