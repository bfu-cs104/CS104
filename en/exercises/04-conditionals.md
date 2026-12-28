---
description: Exercises 11–13
---

# Conditionals

The theory for these exercises is in [chapter 4](../lectures/04-conditionals.md). Try on your own first: the problem statement and the example are enough, and the solution is hidden below them.

## 11. Quadratic equation: improved solution <a href="#upr-11" id="upr-11"></a>

Solves a\*x^2 + b\*x + c = 0, considering the three cases for d.

**Input:** integer coefficients a, b, c (a is not 0).

**Output:** the roots, or a message that there are no real solutions.

**Note:** With a negative discriminant print `No Real Solutions`; when d = 0 – `d=0, x=…`; otherwise d, x1 and x2 as in exercise 10.

**Sample run**:

```text
a b c
4 4 1
d=0, x=-0.5
```

<details>

<summary>Solution</summary>

{% code title="11_sqeq2.cpp" lineNumbers="true" %}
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

    // Negative discriminant: there are no real roots
    if(d<0) cout << "No Real Solutions" << endl;
    // One double root. We divide by 2.0 so that the division is not integer division:
    // for 4 4 1 the answer is -0.5
    if(d==0) cout << "d=0, x=" << (-b)/(2.0*a) << endl;
    // Two different real roots
    if(d>0)
    {
        float x1 = ((-b) + sqrt(d)) / (2*a);
        float x2 = ((-b) - sqrt(d)) / (2*a);
        cout << "d=" << d << endl;
        cout << "x1=" << x1 << endl;
        cout << "x2=" << x2 << endl;
    }

    return 0;
}
```
{% endcode %}

</details>

## 12. Personal finances <a href="#upr-12" id="upr-12"></a>

**Input:** the choice of an interest rate (1-6) and the amount to invest.

**Output:** the final amount and the profit after one period.

**Note:** The interest rates are 1 – 2.3%, 2 – 2.6%, 3 – 2.9%, 4 – 3.3%, 5 – 3.5%, 6 – 3.8%. For any other choice print `Invalid choice`.

**Sample run**:

```text
1. Interest rate 2.3%
2. Interest rate 2.6%
3. Interest rate 2.9%
4. Interest rate 3.3%
5. Interest rate 3.5%
6. Interest rate 3.8%
Please select [1-6]: 3
Enter amount to invest: 1000
Total amount: 1029
Profit: 29
```

<details>

<summary>Solution</summary>

{% code title="12_finances.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // n is the chosen offer, sum is the invested amount
    int n,sum;
    // Final amount
    float total = 0;

    // Menu with the interest rates
    cout << "1. Interest rate 2.3%" << endl;
    cout << "2. Interest rate 2.6%" << endl;
    cout << "3. Interest rate 2.9%" << endl;
    cout << "4. Interest rate 3.3%" << endl;
    cout << "5. Interest rate 3.5%" << endl;
    cout << "6. Interest rate 3.8%" << endl;
    // Read the choice and the amount
    cout << "Please select [1-6]: ";
    cin >> n;
    cout << "Enter amount to invest: ";
    cin >> sum;
    // Choose a formula by number: amount + interest.
    // break ends the switch; without it the next case is executed too
    switch(n)
    {
        case 1: total = sum + (sum*2.3)/100; break;
        case 2: total = sum + (sum*2.6)/100; break;
        case 3: total = sum + (sum*2.9)/100; break;
        case 4: total = sum + (sum*3.3)/100; break;
        case 5: total = sum + (sum*3.5)/100; break;
        case 6: total = sum + (sum*3.8)/100; break;
        // Any other choice is invalid: print a message and stop the program
        default: cout << "Invalid choice" << endl; return 1;
    }
    // Print the final amount (the investment plus the interest) and the profit
    cout << "Total amount: " << total << endl;
    cout << "Profit: " << total - sum << endl;
    return 0;
}
```
{% endcode %}

</details>

## 13. Tax due for 2016 <a href="#upr-13" id="upr-13"></a>

**Input:** the income.

**Output:** the tax due, calculated from a table with thresholds.

**Remark:** the thresholds and rates are part of the exercise, not actual tax rules.

**Note:** Up to 2160 no tax is due. From 2160 to 3000 the tax is 18% of the part above 2160; from 3000 to 7200 – 168 plus 20% of the part above 3000; from 7200 upwards – 1072 plus 22% of the part above 7200.

**Sample run**:

```text
Please enter income for 2016: 5000
Your tax is 568
```

<details>

<summary>Solution</summary>

{% code title="13_nap_2016.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
   // Income and tax
   float income, tax = 0;
   
   // Input
   cout << "Please enter income for 2016: ";
   cin >> income;

   // Calculation: the checks go from the lowest threshold upwards
   // Up to 2160 no tax is due
   if(income < 2160) tax = 0;
   // 18% on the part above 2160
   else if(income < 3000) tax = (income - 2160) * 0.18;
   // 168 plus 20% on the part above 3000
   else if(income < 7200) tax = 168 + (income - 3000) * 0.2;
   // 1072 plus 22% on the part above 7200
   else tax = 1072 + (income - 7200) * 0.22;

   // Output
   cout << "Your tax is " << tax << endl;
   return 0;
}
```
{% endcode %}

</details>
