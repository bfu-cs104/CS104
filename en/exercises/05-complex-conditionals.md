---
description: Exercises 14–17
---

# Complex Conditionals

The theory for these exercises is in [chapter 4](../lectures/04-conditionals.md). Try on your own first: the problem statement and the example are enough, and the solution is hidden below them.

## 14. Minimum and maximum of three numbers <a href="#upr-14" id="upr-14"></a>

**Input:** three integers a, b, c.

**Output:** the smallest and the largest.

**Sample run**:

```text
a b c
7 -2 5
min=-2
max=7
```

<details>

<summary>Solution</summary>

{% code title="14_minmax_of_33.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    int a,b,c;

    // Input
    cout << "a b c" << endl;
    cin >> a >> b >> c;

    // Maximum: assume that a is the largest and compare it with the others
    int max = a;
    if(b > max) max = b;
    if(c > max) max = c;

    // Minimum: assume that a is the smallest and compare it with the others
    int min = a;
    if(b < min) min = b;
    if(c < min) min = c;

    // Output
    cout << "min=" << min << endl;
    cout << "max=" << max << endl;

    return 0;
}
```
{% endcode %}

</details>

## 15. Perimeter and area of a square, rectangle or circle <a href="#upr-15" id="upr-15"></a>

**Input:** the choice of a shape (1-3) and its dimensions.

**Output:** the perimeter p and the area s.

**Note:** Choice 1 is a square, 2 – a rectangle, 3 – a circle; π = 3.14.

**Sample run**:

```text
1. Square
2. Rectangle
3. Circle
Please select [1-3]: 2
a=3
b=4
p=14
s=12
```

<details>

<summary>Solution</summary>

{% code title="15_sp.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Number of the chosen shape
    int n;

    // Input: menu and choice
    cout << "1. Square" << endl;
    cout << "2. Rectangle" << endl;
    cout << "3. Circle" << endl;
    cout << "Please select [1-3]: ";
    cin >> n;

    // 1. Square: P = 4a, S = a^2
    if(n==1)
    {   
        int a;
        cout << "a=";
        cin >> a;
        cout << "p=" << 4*a << endl;
        cout << "s=" << a*a << endl;
    }

    // 2. Rectangle: P = 2(a + b), S = a * b
    if(n==2)
    {   
        int a,b;
        cout << "a=";
        cin >> a;
        cout << "b=";
        cin >> b;
        cout << "p=" << 2*(a+b) << endl;
        cout << "s=" << a*b << endl;
    }

    // 3. Circle: P = 2 * pi * r, S = pi * r^2
    if(n==3)
    {   
        float r;
        cout << "r=";
        cin >> r;
        cout << "p=" << 2*3.14*r << endl;
        cout << "s=" << 3.14*r*r << endl;
    }
   
    return 0;
}
```
{% endcode %}

</details>

## 16. Do two circles have common points? <a href="#upr-16" id="upr-16"></a>

**Input:** the centre and the radius of both circles.

**Output:** the number of common points.

The cases when one circle lies inside the other or the two coincide are also considered.

**Note:** Print one of the messages `No Common Points`, `1 Common Point`, `2 Common Points` or `Infinitely Many Common Points`.

**Sample run**:

```text
x1 y1 r1
0 0 5
x2 y2 r2
6 0 5
2 Common Points
```

<details>

<summary>Solution</summary>

{% code title="16_circle_intercept_v1.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Mathematical functions: sqrt and pow
#include<cmath>
using namespace std;
int main()
{
    // Centres (x1, y1), (x2, y2) and radii r1, r2
    float x1, y1, x2, y2, r1, r2;
    
    // Input
    cout << "x1 y1 r1" << endl;
    cin >> x1 >> y1 >> r1;
    cout << "x2 y2 r2" << endl;
    cin >> x2 >> y2 >> r2;

    // Distance between the centres by the Pythagorean theorem
    float d = sqrt(pow(x2-x1,2)+pow(y2-y1,2));
    
    // Sum and difference of the radii
    float sum = r1 + r2;
    float diff = fabs(r1 - r2);
    // Tolerance: floating-point numbers are not compared with ==
    float eps = 0.0001;

    // Output: compare the distance with the sum and the difference of the radii
    // Common centre and equal radii: the circles coincide
    if(d < eps && diff < eps) cout << "Infinitely Many Common Points" << endl;
    // External or internal tangency
    else if(fabs(d - sum) < eps || fabs(d - diff) < eps) cout << "1 Common Point" << endl;
    // The circles are far apart or one is inside the other
    else if(d > sum || d < diff) cout << "No Common Points" << endl;
    // In all other cases they intersect
    else cout << "2 Common Points" << endl;

    return 0;
}
```
{% endcode %}

</details>

## 17. Coordinates of the intersection points of two circles <a href="#upr-17" id="upr-17"></a>

**Input:** the centre and the radius of both circles.

**Output:** the coordinates of the two intersection points, or a message that the circles do not intersect. When the circles are tangent, the two points coincide.

**Note:** If the circles do not intersect, print `No Intersection Points`. Here a is the distance from the first centre to the common chord, and h is half of the chord; the first point is x = x1 + a(x2−x1)/d + h(y2−y1)/d, y = y1 + a(y2−y1)/d − h(x2−x1)/d.

**Sample run**:

```text
x1 y1 r1
0 0 5
x2 y2 r2
6 0 5
First Point: 3 -4
Second Point: 3 4
```

<details>

<summary>Solution</summary>

{% code title="17_circle_intercept_v2.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Mathematical functions: sqrt and pow
#include<cmath>
// The function max
#include<algorithm>
using namespace std;
int main()
{
    // Centres (x1, y1), (x2, y2) and radii r1, r2
    float x1, y1, x2, y2, r1, r2;
    
    // Input
    cout << "x1 y1 r1" << endl;
    cin >> x1 >> y1 >> r1;
    cout << "x2 y2 r2" << endl;
    cin >> x2 >> y2 >> r2;

    // Calculation
    // Distance between the centres
    float d = sqrt(pow(x2-x1,2)+pow(y2-y1,2));
    // Check: without it h would be the root of a negative number (nan),
    // and with a common centre (d = 0) we would divide by zero
    if(d == 0 || d > r1 + r2 || d < fabs(r1 - r2))
    {
        cout << "No Intersection Points" << endl;
        return 0;
    }
    // Distance from the first centre to the line through the intersection points
    float a = (pow(r1,2)-pow(r2,2)+pow(d,2)) / (2*d);
    // Half the distance between the two intersection points; max protects against
    // a small negative value caused by rounding when the circles are tangent
    float h = sqrt(max(0.0, pow(r1,2)-pow(a,2)));
    // First intersection point
    float x3=x1+a*(x2-x1)/d+h*(y2-y1)/d;
    float y3=y1+a*(y2-y1)/d-h*(x2-x1)/d;
    // Second intersection point
    float x4=x1+a*(x2-x1)/d-h*(y2-y1)/d;
    float y4=y1+a*(y2-y1)/d+h*(x2-x1)/d;

    // Output
    cout << "First Point: "  << x3 << " " << y3 << endl;
    cout << "Second Point: " << x4 << " " << y4 << endl;

    return 0;
}
```
{% endcode %}

</details>
