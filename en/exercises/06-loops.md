---
description: Exercises 18–23
---

# Loops

The theory for these exercises is in [chapter 5](../lectures/05-loops.md). Try on your own first: the problem statement and the example are enough, and the solution is hidden below them.

## 18. The for loop: a number of repetitions known in advance <a href="#upr-18" id="upr-18"></a>

**Output:** the numbers from 1 to 100.

**Sample run**:

```text
1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 91 92 93 94 95 96 97 98 99 100
```

<details>

<summary>Solution</summary>

{% code title="18_for.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main () 
{
    // Initial value; condition for continuing; change after every step
    for (int i = 1; i <= 100; i++)
    {
        // Loop body: executed 100 times
        cout << i << " ";
    }
    return 0;   
}
```
{% endcode %}

</details>

## 19. The while loop: check before the body (pre-condition) <a href="#upr-19" id="upr-19"></a>

**Output:** the numbers from 1 to 100.

**Sample run**:

```text
1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 91 92 93 94 95 96 97 98 99 100
```

<details>

<summary>Solution</summary>

{% code title="19_while.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Initial value of the counter
    int a = 1;
    // The condition is checked before every execution of the body
    while(a < 101)
    {
        cout << a << " ";
        // Without this change the loop would be infinite
        a++;
    }   
    return 0;
}
```
{% endcode %}

</details>

## 20. The do...while loop: check after the body (post-condition) <a href="#upr-20" id="upr-20"></a>

**Output:** the numbers from 1 to 100.

**Sample run**:

```text
1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 91 92 93 94 95 96 97 98 99 100
```

<details>

<summary>Solution</summary>

{% code title="20_dowhile.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Initial value of the counter
    int a = 1;
    // The body is executed at least once
    do
    {
        cout << a << " ";
        // Move on to the next number
        a++;
    }   
    // The condition is checked after the body; there is a semicolon at the end
    while(a < 101);
    return 0;
}
```
{% endcode %}

</details>

## 21. The game “Click!” <a href="#upr-21" id="upr-21"></a>

**Output:** the numbers from 1 to 99, where click is printed instead of the multiples of 7 and the numbers that contain the digit 7.

**Sample run**:

```text
1 2 3 4 5 6 click 8 9 10 11 12 13 click 15 16 click 18 19 20 click 22 23 24 25 26 click click 29 30 31 32 33 34 click 36 click 38 39 40 41 click 43 44 45 46 click 48 click 50 51 52 53 54 55 click click 58 59 60 61 62 click 64 65 66 click 68 69 click click click click click click click click click click 80 81 82 83 click 85 86 click 88 89 90 click 92 93 94 95 96 click click 99
```

<details>

<summary>Solution</summary>

{% code title="21_click.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Start from 1
    int i = 1;
    // Continue until we reach 100
    while (i != 100)
    {
        // A multiple of 7, last digit 7 or first digit 7
        if (i%7==0 || i%10 ==7 || i/10==7)
        {
            cout<< "click ";
        }
        else
        {
            // In all other cases print the number itself
            cout<< i << " ";
        }
        // Next number
        i++;
    }
    return 0;
}
```
{% endcode %}

</details>

## 22. Sum of the natural numbers from 1 to n <a href="#upr-22" id="upr-22"></a>

**Input:** n.

**Output:** 1 + 2 + ... + n.

**Sample run**:

```text
100
5050
```

<details>

<summary>Solution</summary>

{% code title="22_suma.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main () 
{
    // The sum starts from 0
    int n,sum = 0;
    cin >> n;
    // Add every number from 1 to n
    for (int i = 1; i <= n; i++)
    {
        sum = sum + i;
    }
    // Print the result
    cout << sum << endl;
    return 0;   
}
```
{% endcode %}

</details>

## 23. Factorial <a href="#upr-23" id="upr-23"></a>

**Input:** n.

**Output:** n! = 1 \* 2 \* ... \* n.

**Remark:** the type int can hold at most 12!; for a larger n there is an overflow.

**Sample run**:

```text
5
120
```

<details>

<summary>Solution</summary>

{% code title="23_pro.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // The product starts from 1, not from 0
    int n,pro=1;
    cin >> n;
    // Multiply successively by 1, 2, ..., n
    for (int i = 1; i <= n; i++)
    {
        pro=pro*i;
    }
    // Print the result
    cout << pro << endl;
    return 0;
}
```
{% endcode %}

</details>
