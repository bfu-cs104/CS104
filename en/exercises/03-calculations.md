---
description: Exercises 04–10
---

# Calculations

The theory for these exercises is in [chapter 3](../lectures/03-calculations.md). Try on your own first: the problem statement and the example are enough, and the solution is hidden below them.

## 04. Circumference, area of a circle and volume of a sphere <a href="#upr-04" id="upr-04"></a>

**Input:** the radius r.

**Output:** the circumference p, the area s and the volume v.

**Note:** Use π = 3.14. Formulas: p = 2πr, s = πr², v = 4/3·πr³.

**Sample run**:

```text
r=2
p=12.56
s=12.56
v=33.4933
```

<details>

<summary>Solution</summary>

{% code title="04_circle.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Radius (floating-point number)
    float r;

    // Read the radius
    cout << "r=";
    cin >> r;

    // Circumference: 2 * pi * r
    float p = 2 * 3.14 * r;
    // Area of the circle: pi * r^2
    float s = 3.14 * r * r;
    // Volume of a sphere: 4/3 * pi * r^3
    // We write 4.0 / 3 because 4 / 3 is integer division and gives 1
    float v = 4.0 / 3 * 3.14 * r * r * r;

    // Print the results
    cout << "p=" << p << endl;
    cout << "s=" << s << endl;
    cout << "v=" << v << endl;
    
    return 0;
}
```
{% endcode %}

</details>

## 05. Pocket money <a href="#upr-05" id="upr-05"></a>

**Input:** the number of coins of each kind (euros and euro cents).

**Output:** the total amount in euros and the total number of coins.

**Sample run**:

```text
Number of 1 cent coins = 1
Number of 2 cent coins = 2
Number of 5 cent coins = 3
Number of 10 cent coins = 4
Number of 20 cent coins = 5
Number of 50 cent coins = 6
Number of 1 euro coins = 7
Number of 2 euro coins = 8
Total = 27.6 EUR
Count = 36
```

<details>

<summary>Solution</summary>

{% code title="05_pocket_money.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Number of coins of each kind: m01 is for 1 cent, m1 is for 1 euro, m2 is for 2 euros
    int m01, m02, m05, m10, m20, m50, m1, m2;

    // Read the number of coins of each kind
    cout << "Number of 1 cent coins = ";
    cin >> m01;
    cout << "Number of 2 cent coins = ";
    cin >> m02;
    cout << "Number of 5 cent coins = ";
    cin >> m05;
    cout << "Number of 10 cent coins = ";
    cin >> m10;
    cout << "Number of 20 cent coins = ";
    cin >> m20;
    cout << "Number of 50 cent coins = ";
    cin >> m50;
    cout << "Number of 1 euro coins = ";
    cin >> m1;
    cout << "Number of 2 euro coins = ";
    cin >> m2;

    // Total: the count times the value of the coin in euros
    float sum = m01*0.01+m02*0.02+m05*0.05+m10*0.1+m20*0.2+m50*0.5+m1+m2*2;
    // Total number of coins
    float count = m01+m02+m05+m10+m20+m50+m1+m2;

    // Print the results
    cout << "Total = " << sum << " EUR" << endl;
    cout << "Count = " << count << endl;

    return 0;
}
```
{% endcode %}

</details>

## 06. Extracting the digits of a three-digit number <a href="#upr-06" id="upr-06"></a>

**Input:** a three-digit number, for example 123.

**Output:** the digits in reverse order, for example 321.

**Sample run**:

```text
123
321
```

<details>

<summary>Solution</summary>

{% code title="06_reverse_number.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Read the number
    int a;
    cin >> a;

    // Division by 100 and 10 removes the last digits,
    // and the remainder of division by 10 gives the last digit
    // Hundreds
    int a1 = (a/100)%10;
    // Tens
    int a2 = (a/10)%10;
    // Units
    int a3 = (a/1)%10;

    // Print in reverse order: units, tens, hundreds
    cout << a3 << a2 << a1 << endl;
    return 0;
}
```
{% endcode %}

</details>

## 07. Sum and product of the digits of a four-digit number <a href="#upr-07" id="upr-07"></a>

**Input:** a four-digit number, for example 1234.

**Output:** the sum and the product of the digits, for example 10 24.

**Sample run**:

```text
1234
10 24
```

<details>

<summary>Solution</summary>

{% code title="07_sumpro.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Read the number
    int a;
    cin >> a;

    // Extract the digits: a4 is the thousands, a1 is the units
    int a4 = (a/1000)%10;
    int a3 = (a/100)%10;
    int a2 = (a/10)%10;
    int a1 = (a/1)%10;

    // Sum of the digits
    cout << a1 + a2 + a3 + a4 << " ";
    // Product of the digits
    cout << a1 * a2 * a3 * a4 << endl;

    return 0;
}
```
{% endcode %}

</details>

## 08. Sum of the digits in odd positions of a five-digit number <a href="#upr-08" id="upr-08"></a>

**Input:** a five-digit number, for example 12345.

**Output:** the sum of the digits in positions 1, 3 and 5, for example 9.

**Sample run**:

```text
12345
9
```

<details>

<summary>Solution</summary>

{% code title="08_oddsum.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Read the number
    int a;
    cin >> a;

    // Extract the digits; positions are counted from right to left
    int a5 = (a/10000)%10;
    int a4 = (a/1000)%10;
    int a3 = (a/100)%10;
    int a2 = (a/10)%10;
    int a1 = (a/1)%10;

    // Sum of the digits in odd positions
    cout << a1 + a3 + a5 << endl;

    return 0;
}
```
{% endcode %}

</details>

## 09. Product of the digits in even positions of a six-digit number <a href="#upr-09" id="upr-09"></a>

**Input:** a six-digit number, for example 123456.

**Output:** the product of the digits in positions 2, 4 and 6, for example 15.

**Sample run**:

```text
123456
15
```

<details>

<summary>Solution</summary>

{% code title="09_evenpro.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Read the number
    int a;
    cin >> a;

    // Extract the digits; positions are counted from right to left
    int a6 = (a/100000)%10;
    int a5 = (a/10000)%10;
    int a4 = (a/1000)%10;
    int a3 = (a/100)%10;
    int a2 = (a/10)%10;
    int a1 = (a/1)%10;

    // Product of the digits in even positions
    cout << a2 * a4 * a6 << endl;

    return 0;
}
```
{% endcode %}

</details>

## 10. Quadratic equation <a href="#upr-10" id="upr-10"></a>

Solves a\*x^2 + b\*x + c = 0.

**Input:** integer coefficients a, b, c (a is not 0).

**Output:** the discriminant d and the roots x1, x2.

**Note:** The root x1 has a + sign in front of the square root: x1 = (−b + √d) / (2a), x2 = (−b − √d) / (2a).

**Sample run**:

```text
a b c
1 -5 6
d=1
x1=3
x2=2
```

<details>

<summary>Solution</summary>

{% code title="10_sqeq.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Mathematical functions: pow and sqrt
#include<cmath>
using namespace std;
int main()
{
    // Coefficients of the equation
    int a,b,c;

    // Read the coefficients
    cout << "a b c" << endl;
    cin >> a >> b >> c;

    // Discriminant: d = b^2 - 4ac
    float d = pow(b,2) - 4*a*c;

    // Roots by the formula (-b +/- sqrt(d)) / (2a)
    float x1 = ((-b) + sqrt(d)) / (2*a);
    float x2 = ((-b) - sqrt(d)) / (2*a);

    // Print the results
    cout << "d=" << d << endl;
    cout << "x1=" << x1 << endl;
    cout << "x2=" << x2 << endl;

    return 0;
}
```
{% endcode %}

</details>
