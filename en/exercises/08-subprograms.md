---
description: Exercises 34–38
---

# Subprograms

The theory for these exercises is in [chapter 6](../lectures/06-subprograms.md). Try on your own first: the problem statement and the example are enough, and the solution is hidden below them.

## 34. Recursive factorial <a href="#upr-34" id="upr-34"></a>

**Input:** n (from 0 to 12).

**Output:** n!

**Remark:** for n > 12 the result does not fit in int.

**Sample run**:

```text
Enter max number:
5
120
```

<details>

<summary>Solution</summary>

{% code title="34_fak.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Recursive function: it calls itself
int fak(int n)
{
    // Base case: 0! = 1 and 1! = 1
    if(n<=1) return 1;
    // Recursive step: n! = n * (n-1)!
    else return n*fak(n-1);
}

int main()
{
    // Input
    int n;
    cout << "Enter max number: " << endl;
    cin >> n;
    // Call the function and print the result
    cout << fak(n) << endl;
    return 0;
}
```
{% endcode %}

</details>

## 35. Combinations C(n, k) using a recursive factorial <a href="#upr-35" id="upr-35"></a>

**Input:** k and n, where 0 \<= k \<= n (for example 6 and 49 for the 6/49 lottery).

**Output:** the number of combinations n! / (k! \* (n-k)!).

**Note:** First k is entered, then n.

**Sample run**:

```text
k=6
n=49
1.39838e+07
```

<details>

<summary>Solution</summary>

{% code title="35_combinations.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Recursive factorial; double holds much larger values than int
double fak(double n)
{
    // Base case: 0! = 1 and 1! = 1; it is needed when k = 0 and when k = n
    if(n<=1) return 1;
    // Recursive step: n! = n * (n-1)!
    else return n*fak(n-1);
}

int main()
{
    // k: number of chosen elements; n: total number of elements
    double n,k;
    cout << "k=";
    cin >> k;
    cout << "n=";
    cin >> n;
    // Formula for the number of combinations
    cout << fak(n) / (fak(k) * fak(n-k)) << endl;
    return 0;
}
```
{% endcode %}

</details>

## 36. Power of two using recursion <a href="#upr-36" id="upr-36"></a>

**Input:** n (from 0 to 30).

**Output:** 2^n.

**Note:** Use recursion.

**Sample run**:

```text
Enter n:
10
pow(2,n)= 1024
```

<details>

<summary>Solution</summary>

{% code title="36_power.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Recursive function for 2^n
int power(int n)
{
    // Base case: 2^0 = 1
    if(n==0) return 1;
    // Recursive step: 2^n = 2 * 2^(n-1)
    return 2 * power(n-1);
}

int main()
{   
    // Input
    int n;
    cout << "Enter n: " << endl;
    cin >> n;
    // Output
    cout << "pow(2,n)= " << power(n) << endl;
    return 0;
}
```
{% endcode %}

</details>

## 37. Power of any number using recursion <a href="#upr-37" id="upr-37"></a>

**Input:** the base a and the exponent n (n >= 0).

**Output:** a^n.

**Note:** First the base a is entered, then the exponent n.

**Sample run**:

```text
Enter a, n:
3 4
3^4= 81
```

<details>

<summary>Solution</summary>

{% code title="37_step.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Recursive function for a^n
int power(int a, int n)
{
    // Base case: a^0 = 1
    if(n==0) return 1;
    // Recursive step: a^n = a * a^(n-1)
    return a * power(a, n-1);
}

int main()
{   
    // Input
    int n, a;
    cout << "Enter a, n: " << endl;
    cin >> a >> n;
    // Output
    cout << a <<"^" << n <<"= " << power(a,n) << endl;
    return 0;
}
```
{% endcode %}

</details>

## 38. Binary representation of the numbers from 1 to 1000 <a href="#upr-38" id="upr-38"></a>

**Output:** one number per line, written in the binary numeral system.

**Sample run** (shortened):

```text
1
10
11
100
101
110
…
1111100111
1111101000
```

<details>

<summary>Solution</summary>

{% code title="38_binary.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Recursively prints number in binary
void binary(int number) 
{
    // Remainder of division by 2, i.e. the last binary digit
    int remainder;
 
    // Base case: 0 and 1 are written in the same way
    if(number <= 1) {
        cout << number;
        return;
    }

    // Remember the last digit
    remainder = number%2;
    // First print the remaining digits; number >> 1 is division by 2
    binary(number >> 1);
    // Finally print the last digit, so the order is correct
    cout << remainder;
}

int main()
{
	// Upper limit
	int N=1000; 
	// Go through all the numbers from 1 to N
	for(int i=1;i<=N;i++)
	{
		binary(i);
		cout<<endl;
	}
	return 0;
}
```
{% endcode %}

</details>
