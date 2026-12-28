---
description: Exercises 39–45
---

# Arrays

The theory for these exercises is in [chapter 7](../lectures/07-arrays.md). Try on your own first: the problem statement and the example are enough, and the solution is hidden below them.

## 39. The first n Fibonacci numbers in an array <a href="#upr-39" id="upr-39"></a>

**Input:** n (from 1 to 47, because the next number does not fit in int).

**Output:** the first n numbers, starting from 0.

**Sample run**:

```text
Enter n:
10
0 1 1 2 3 5 8 13 21 34
```

<details>

<summary>Solution</summary>

{% code title="39_fibbonaci.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{   
    // Input
    int n;
    cout << "Enter n: " << endl;
    cin >> n;

    // Check: the next number does not fit in int
    if (n < 1 || n > 47)
    {
        cout << "n must be between 1 and 47" << endl;
        return 1;
    }

    // Calculation: every number is the sum of the previous two
    // The first three values are given, the rest are 0
    int fib[100] = {0,1,1};
    for (int i = 3; i < n; i++)
    {
        fib[i] = fib[i-1] + fib[i-2];
    }

    // Print all the numbers
    for (int i = 0; i < n; i++)
    {
        cout << fib[i] << " ";
    }
    
    return 0;
}
```
{% endcode %}

</details>

## 40. The first n Tribonacci numbers in an array <a href="#upr-40" id="upr-40"></a>

**Input:** n (from 1 to 37, because the following numbers do not fit in int).

**Output:** the first n numbers, starting from 0.

**Sample run**:

```text
10
0 1 1 2 4 7 13 24 44 81
```

<details>

<summary>Solution</summary>

{% code title="40_tribonachi.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Input
    int n;
    cin >> n;

    // Check: the next number does not fit in int
    if (n < 1 || n > 37)
    {
        cout << "n must be between 1 and 37" << endl;
        return 1;
    }

    // Calculation: every number is the sum of the previous three
    // The first four values are given, the rest are 0
    int trib[100] = {0,1,1,2};

    for(int i = 4;i<n;i++)
    {
       trib[i] = trib[i-3] + trib[i-2] + trib[i-1];
    }

    // Print all the numbers
    for(int a = 0;a<n;a++)
    {
        cout << trib[a] << " ";
    }

    return 0;
}
```
{% endcode %}

</details>

## 41. The sum f = x^1 + x^2 + ... + x^n with an array <a href="#upr-41" id="upr-41"></a>

**Input:** x and n (n is at most 100).

**Output:** the value of f. Unlike exercise 31, the terms are kept in an array.

**Sample run**:

```text
2 5
62
```

<details>

<summary>Solution</summary>

{% code title="41_f3.cpp" lineNumbers="true" %}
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
    // Array for the terms; {0} sets all the elements to zero
    int f[100] = {0};
    cin >> x >> n;

    // Check: the array has room for 100 elements
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }

    // The indices start from 0, so the exponent is i + 1
    for(int i = 0;i < n;i++)
    {
      f[i] = pow(x, i+1);
      sum = sum + f[i];
    }
    // Print the result
    cout << sum << endl;
    return 0;
}
```
{% endcode %}

</details>

## 42. Maximum and minimum value in an array <a href="#upr-42" id="upr-42"></a>

**Input:** n (at most 100) and n numbers.

**Output:** the smallest and the largest number.

**Sample run**:

```text
5
4 -2 9 0 7
-2 9
```

<details>

<summary>Solution</summary>

{% code title="42_min_max.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // How many numbers there are
    int n;
    cin >> n;

    // Check: the array has room for 100 elements
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }

    // Read the numbers into the array
    int a[100];
    for (int i = 0; i < n; i++)
    {
        cin >> a[i];
    }
    
    // Find the minimum and the maximum
    // Start from the first element so that the result is correct for any numbers
    int min = a[0], max = a[0];
    for(int i = 1; i < n;i++)
    {
        if(a[i] < min) min = a[i];
        if(a[i] > max) max = a[i];
    }
    cout << min << " " << max << endl;

    return 0;
}
```
{% endcode %}

</details>

## 43. Number of occurrences of a given number <a href="#upr-43" id="upr-43"></a>

**Input:** n (at most 100), the number x to look for, and n numbers.

**Output:** how many times x occurs.

**Note:** First n is entered, then x, and finally the numbers.

**Sample run**:

```text
n:6
x:3
3 1 3 5 3 2
3 repeats 3 times.
```

<details>

<summary>Solution</summary>

{% code title="43_counting.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Input: how many numbers and the value to look for
    int n, x, count=0;
    cout<<"n:";
    cin >> n;

    // Check: the array has room for 100 elements
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }
    cout<<"x:";
    cin >> x;

    // Array for the numbers
    int a[100];
    for (int i = 0; i < n; i++)
    {
        // Read the next number
        cin >> a[i];
        // On a match, increase the counter
        if(a[i]==x) count++;
    }

    // Output
    cout << x << " repeats " << count << " times."<< endl;
    return 0;
}
```
{% endcode %}

</details>

## 44. The indices at which a given number occurs <a href="#upr-44" id="upr-44"></a>

**Input:** n (at most 100), the number s to look for, and n numbers.

**Output:** the indices of the matches; counting starts from 0.

**Note:** First n is entered, then the number to look for, and finally the numbers.

**Sample run**:

```text
n:6
s:3
3 1 3 5 3 2
0 2 4
```

<details>

<summary>Solution</summary>

{% code title="44_search.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // How many numbers and the value to look for
    int n, s;
    cout<<"n:";
    cin >> n;

    // Check: the array has room for 100 elements
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }
    cout<<"s:";
    cin >> s;

    // Array for the numbers
    int a[100];
    // Reading and checking in the same loop
    for (int i = 0; i < n; i++)
    {
        cin >> a[i];
        // On a match, print the index
        if (a[i]==s) cout << i << " ";        
        
    }

    return 0;
}
```
{% endcode %}

</details>

## 45. Bubble sort of an array <a href="#upr-45" id="upr-45"></a>

**Input:** n (at most 100) and n numbers.

**Output:** the numbers in ascending order.

**Sample run**:

```text
n:5
4 -2 9 0 7
-2 0 4 7 9
```

<details>

<summary>Solution</summary>

{% code title="45_bubble_sort_v1.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Input
    int n;
    cout<<"n:";
    cin >> n;

    // Check: the array has room for 100 elements
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }

    int a[100];
    for (int i = 0; i < n; i++) cin >> a[i];
    // After every pass the largest remaining number is in its place
    for (int i = 0; i < n-1; i++)
    {
        // Compare the adjacent elements in the unsorted part
        for (int j = 0; j < (n - 1 - i); j++)
        {
            // If they are in the wrong order, swap them using an auxiliary variable
            if(a[j] > a[j + 1])
            {
                int temp = a[j];
                a[j] = a[j + 1];
                a[j + 1] = temp;
            }
        }
    }
    // Output
    for (int i = 0; i < n; i++) cout << a[i] << " ";
    return 0;
}
```
{% endcode %}

</details>
