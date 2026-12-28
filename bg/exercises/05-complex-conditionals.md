---
description: Упражнения 14–17
---

# Сложни проверки

Теорията към тези упражнения е в [глава 4](../lectures/04-conditionals.md). Опитайте първо сами: условието и примерът са достатъчни, а решението е скрито под тях.

## 14. Минимално и максимално от три числа <a href="#upr-14" id="upr-14"></a>

**Вход:** три цели числа a, b, c.

**Изход:** най-малкото и най-голямото.

**Примерно изпълнение**:

```text
a b c
7 -2 5
min=-2
max=7
```

<details>

<summary>Решение</summary>

{% code title="14_minmax_of_33.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    int a,b,c;

    // Вход
    cout << "a b c" << endl;
    cin >> a >> b >> c;

    // Максимум: приемаме, че a е най-голямо, и го сравняваме с другите
    int max = a;
    if(b > max) max = b;
    if(c > max) max = c;

    // Минимум: приемаме, че a е най-малко, и го сравняваме с другите
    int min = a;
    if(b < min) min = b;
    if(c < min) min = c;

    // Изход
    cout << "min=" << min << endl;
    cout << "max=" << max << endl;

    return 0;
}
```
{% endcode %}

</details>

## 15. Периметър и лице на квадрат, правоъгълник или кръг <a href="#upr-15" id="upr-15"></a>

**Вход:** избор на фигура (1-3) и нейните размери.

**Изход:** периметър p и лице s.

**Уточнение:** Избор 1 е квадрат, 2 – правоъгълник, 3 – кръг; π = 3.14.

**Примерно изпълнение**:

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

<summary>Решение</summary>

{% code title="15_sp.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Номер на избраната фигура
    int n;

    // Вход: меню и избор
    cout << "1. Square" << endl;
    cout << "2. Rectangle" << endl;
    cout << "3. Circle" << endl;
    cout << "Please select [1-3]: ";
    cin >> n;

    // 1. Квадрат: P = 4a, S = a^2
    if(n==1)
    {   
        int a;
        cout << "a=";
        cin >> a;
        cout << "p=" << 4*a << endl;
        cout << "s=" << a*a << endl;
    }

    // 2. Правоъгълник: P = 2(a + b), S = a * b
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

    // 3. Кръг: P = 2 * pi * r, S = pi * r^2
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

## 16. Имат ли две окръжности общи точки? <a href="#upr-16" id="upr-16"></a>

**Вход:** център и радиус на двете окръжности.

**Изход:** брой на общите точки.

Разгледани са и случаите, когато едната окръжност е вътре в другата или двете съвпадат.

**Уточнение:** Изведете едно от съобщенията `No Common Points`, `1 Common Point`, `2 Common Points` или `Infinitely Many Common Points`.

**Примерно изпълнение**:

```text
x1 y1 r1
0 0 5
x2 y2 r2
6 0 5
2 Common Points
```

<details>

<summary>Решение</summary>

{% code title="16_circle_intercept_v1.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Математически функции: sqrt и pow
#include<cmath>
using namespace std;
int main()
{
    // Центрове (x1, y1), (x2, y2) и радиуси r1, r2
    float x1, y1, x2, y2, r1, r2;
    
    // Вход
    cout << "x1 y1 r1" << endl;
    cin >> x1 >> y1 >> r1;
    cout << "x2 y2 r2" << endl;
    cin >> x2 >> y2 >> r2;

    // Разстояние между центровете по теоремата на Питагор
    float d = sqrt(pow(x2-x1,2)+pow(y2-y1,2));
    
    // Сбор и разлика на радиусите
    float sum = r1 + r2;
    float diff = fabs(r1 - r2);
    // Допуск: дробните числа не се сравняват с ==
    float eps = 0.0001;

    // Изход: сравняваме разстоянието със сбора и с разликата на радиусите
    // Общ център и равни радиуси: окръжностите съвпадат
    if(d < eps && diff < eps) cout << "Infinitely Many Common Points" << endl;
    // Външно или вътрешно допиране
    else if(fabs(d - sum) < eps || fabs(d - diff) < eps) cout << "1 Common Point" << endl;
    // Окръжностите са отдалечени или едната е вътре в другата
    else if(d > sum || d < diff) cout << "No Common Points" << endl;
    // Във всички останали случаи се пресичат
    else cout << "2 Common Points" << endl;

    return 0;
}
```
{% endcode %}

</details>

## 17. Координати на пресечните точки на две окръжности <a href="#upr-17" id="upr-17"></a>

**Вход:** център и радиус на двете окръжности.

**Изход:** координатите на двете пресечни точки или съобщение, че окръжностите не се пресичат. При допиране двете точки съвпадат.

**Уточнение:** Ако окръжностите не се пресичат, изведете `No Intersection Points`. С a е означено разстоянието от първия център до общата хорда, а с h – половината хорда; първата точка е x = x1 + a(x2−x1)/d + h(y2−y1)/d, y = y1 + a(y2−y1)/d − h(x2−x1)/d.

**Примерно изпълнение**:

```text
x1 y1 r1
0 0 5
x2 y2 r2
6 0 5
First Point: 3 -4
Second Point: 3 4
```

<details>

<summary>Решение</summary>

{% code title="17_circle_intercept_v2.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Математически функции: sqrt и pow
#include<cmath>
// Функцията max
#include<algorithm>
using namespace std;
int main()
{
    // Центрове (x1, y1), (x2, y2) и радиуси r1, r2
    float x1, y1, x2, y2, r1, r2;
    
    // Вход
    cout << "x1 y1 r1" << endl;
    cin >> x1 >> y1 >> r1;
    cout << "x2 y2 r2" << endl;
    cin >> x2 >> y2 >> r2;

    // Пресмятане
    // Разстояние между центровете
    float d = sqrt(pow(x2-x1,2)+pow(y2-y1,2));
    // Проверка: без нея h би бил корен от отрицателно число (nan),
    // а при общ център (d = 0) бихме делили на нула
    if(d == 0 || d > r1 + r2 || d < fabs(r1 - r2))
    {
        cout << "No Intersection Points" << endl;
        return 0;
    }
    // Разстояние от първия център до правата през пресечните точки
    float a = (pow(r1,2)-pow(r2,2)+pow(d,2)) / (2*d);
    // Половината от разстоянието между двете пресечни точки; max предпазва от
    // малка отрицателна стойност заради закръгляване при допиране
    float h = sqrt(max(0.0, pow(r1,2)-pow(a,2)));
    // Първа пресечна точка
    float x3=x1+a*(x2-x1)/d+h*(y2-y1)/d;
    float y3=y1+a*(y2-y1)/d-h*(x2-x1)/d;
    // Втора пресечна точка
    float x4=x1+a*(x2-x1)/d-h*(y2-y1)/d;
    float y4=y1+a*(y2-y1)/d+h*(x2-x1)/d;

    // Изход
    cout << "First Point: "  << x3 << " " << y3 << endl;
    cout << "Second Point: " << x4 << " " << y4 << endl;

    return 0;
}
```
{% endcode %}

</details>
