---
description: Упражнения 24–33
---

# Вложени цикли и редици

Теорията към тези упражнения е в [глава 5](../lectures/05-povtorenia.md). Опитайте първо сами: условието и примерът са достатъчни, а решението е скрито под тях.

## 24. Трицифрени числа, кратни на 3 и 5 <a href="#upr-24" id="upr-24"></a>

**Изход:** самите числа и тяхната сума.

**Примерно изпълнение**:

```text
105 120 135 150 165 180 195 210 225 240 255 270 285 300 315 330 345 360 375 390 405 420 435 450 465 480 495 510 525 540 555 570 585 600 615 630 645 660 675 690 705 720 735 750 765 780 795 810 825 840 855 870 885 900 915 930 945 960 975 990
32850
```

<details>

<summary>Решение</summary>

{% code title="24_three_digit.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main () 
{
    // Натрупване на сумата
    int sum = 0;

    // Обхождаме всички трицифрени числа
    for (int i = 100; i <= 999; i++)
    {
        // Числото трябва да се дели едновременно на 3 и на 5
        if (i % 3 == 0 && i % 5 == 0)
        {
            sum = sum + i;
            cout << i << " ";
        }        
    }
    // Извеждане на сумата на нов ред
    cout << endl << sum << endl;
    return 0;   
}
```
{% endcode %}

</details>

## 25. Четирицифрени числа с равни суми от двойките цифри <a href="#upr-25" id="upr-25"></a>

**Изход:** числата, при които десетици + единици = хиляди + стотици, и тяхната сума.

**Примерно изпълнение** (съкратено):

```text
1001 1010 1102 1111 1120 1203 1212 1221 1230 1304 1313 1322 1331 1340 1405 1414 1423 1432 1441 1450 1506 1515 … 9797 9889 9898 9999
The sum of the numbers is: 3314850
```

<details>

<summary>Решение</summary>

{% code title="25_four_digit_sum.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main () 
{
    // Натрупване на сумата
    int sum = 0;
    // Обхождаме всички четирицифрени числа
    for (size_t i = 1000; i <= 9999; i++)
    {
        // Отделяне на цифрите: i4 са хилядите, i1 са единиците
        int i4 = (i/1000) % 10;
        int i3 = (i/100) % 10;
        int i2 = (i/10) % 10;
        int i1 = (i/1) % 10;

        // Сравняване на двете суми
        if((i1+i2)==(i3+i4))
        {
            cout << i << " ";
            sum = sum + i;
        }
    }
    // Извеждане на сумата на нов ред
    cout << endl << "The sum of the numbers is: " << sum << endl;
    return 0;
}
```
{% endcode %}

</details>

## 26. Редица на Фибоначи до зададено число <a href="#upr-26" id="upr-26"></a>

**Вход:** n.

**Изход:** числата на Фибоначи, по-малки от n.

**Забележка:** първите две единици се извеждат винаги.

**Примерно изпълнение**:

```text
50
1 1 2 3 5 8 13 21 34
```

<details>

<summary>Решение</summary>

{% code title="26_fibonacci.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main ()
{
    // Горна граница
    int n;
    cin>>n;
    // Първите две числа и тяхната сума
    int a = 1, b =1, c = a + b;
    cout << a << " " << b << " ";
    // Докато следващото число е под границата
    while (c<n)
    {
        cout << c << " ";
        // Преместваме се с една позиция напред в редицата
        a = b;
        b = c;
        c = a + b;
    }
    return 0;
}
```
{% endcode %}

</details>

## 27. Прости числа до зададено число <a href="#upr-27" id="upr-27"></a>

**Вход:** n.

**Изход:** простите числа от 2 до n.

Проверката може да спре при j \* j \<= i (вж. лекция 5).

**Примерно изпълнение**:

```text
30
2 3 5 7 11 13 17 19 23 29
```

<details>

<summary>Решение</summary>

{% code title="27_primes.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main ()
{
    // Горна граница
    int n;
    cin>>n;
    // Проверяваме всяко число от 2 до n; числото 1 не е просто по определение
    for (int i = 2; i <= n; i++)
    {
        // Приемаме, че числото е просто
        bool isPrime = true;
        // Търсим делител между 2 и i - 1
        for (int j = 2; j < i; j++)
        {
            // Намерен е делител: числото не е просто
            if (i % j == 0)
            {
                isPrime = false;
            }
        }
        // Извеждаме само простите числа
        if (isPrime) cout << i << " ";
    }
    return 0;
}
```
{% endcode %}

</details>

## 28. Редица An = 1 / n <a href="#upr-28" id="upr-28"></a>

**Вход:** n.

**Изход:** първите n члена на редицата.

**Примерно изпълнение**:

```text
5
1
0.5
0.333333
0.25
0.2
```

<details>

<summary>Решение</summary>

{% code title="28_an1.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main ()
{
    // Брой членове
    float n = 0;
    cin >> n;
    // Пресмятане на всеки член
    for(int i = 1;i <= n;i++)
    {
      // 1.0 е дробно число, затова делението не е целочислено
      cout << 1.0/i << endl;
    }
   return 0;
}
   
```
{% endcode %}

</details>

## 29. Редица An = 1 / (n^2) <a href="#upr-29" id="upr-29"></a>

**Вход:** n.

**Изход:** първите n члена на редицата.

**Примерно изпълнение**:

```text
5
1
0.25
0.111111
0.0625
0.04
```

<details>

<summary>Решение</summary>

{% code title="29_an2.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main ()
{
    // Брой членове
    float n = 0;
    cin >> n;
    // Пресмятане на всеки член
    for(int i = 1;i <= n;i++)
    {
      // 1.0 е дробно число, затова делението не е целочислено
      cout << 1.0/(i*i) << endl;
    }
   return 0;
}
   
```
{% endcode %}

</details>

## 30. Редица An = (1 + 1/n)^n <a href="#upr-30" id="upr-30"></a>

**Вход:** n.

**Изход:** първите n члена на редицата.

С нарастването на n членовете се приближават до числото e = 2.71828...

**Примерно изпълнение**:

```text
5
2
2.25
2.37037
2.44141
2.48832
```

<details>

<summary>Решение</summary>

{% code title="30_an3.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Математически функции: pow
#include<cmath>
using namespace std;
int main ()
{
    // Брой членове
    float n = 0;
    cin >> n;
    // Пресмятане на всеки член
    for(int i = 1;i <= n;i++)
    {
      cout << pow((1.0+1.0/i),i) << endl;
    }
   return 0;
}
   
```
{% endcode %}

</details>

## 31. Сума f = x^1 + x^2 + ... + x^n <a href="#upr-31" id="upr-31"></a>

**Вход:** x и n.

**Изход:** стойността на f.

**Примерно изпълнение**:

```text
2 5
62
```

<details>

<summary>Решение</summary>

{% code title="31_f1.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Математически функции: pow
#include<cmath>
using namespace std;
int main ()
{
    // Брой събираеми и основа
    int n, x;
    // Натрупване на сумата
    int sum = 0;
    cin >> x >> n;
    // Добавяме последователно x на степен i
    for(int i = 1;i <= n;i++)
    {
      sum = sum + (pow(x, i));
    }
    // Извеждане на резултата
    cout << sum << endl;
    return 0;
}
   
```
{% endcode %}

</details>

## 32. Сума с редуващ се знак f = -x^1 + x^2 - x^3 + ... <a href="#upr-32" id="upr-32"></a>

**Вход:** x и n.

**Изход:** сумата на (-1)^k \* x^k за k от 1 до n.

**Примерно изпълнение**:

```text
2 5
-22
```

<details>

<summary>Решение</summary>

{% code title="32_f2.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Математически функции: pow
#include<cmath>
using namespace std;
int main ()
{
    // Брой събираеми и основа
    int n, x;
    // Натрупване на сумата
    int sum = 0;
    cin >> x >> n;
    for(int i = 1;i <= n;i++)
    {
      // pow(-1, i) сменя знака: минус при нечетно i, плюс при четно
      sum = (sum + (pow((-1),i) * pow(x,i)));
    }
    // Извеждане на резултата
    cout << sum << endl;
    return 0;
}
```
{% endcode %}

</details>

## 33. Триъгълник на Паскал <a href="#upr-33" id="upr-33"></a>

**Вход:** брой редове.

**Изход:** триъгълникът, подравнен в средата.

**Примерно изпълнение**:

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

<summary>Решение</summary>

{% code title="33_pascal.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
// Форматиране на изхода: setw
#include <iomanip>
using namespace std;

int main()
{
    // nOfRows: брой редове; rows и cols: текущ ред и колона;
    // value: текущо число; nOfSpace: брояч на отстъпите
    int nOfRows, cols, rows, value, nOfSpace;

    // Вход
    cout << "Pascal Triangle Program\n";
    cout << "Enter the number of rows: ";
    cin >> nOfRows;

    // Външен цикъл: по редовете
    for (rows = 0; rows < nOfRows; rows++)
    {
        // Всеки ред започва с 1
        value = 1;

        // Отстъп отляво: намалява с всеки следващ ред
        for (nOfSpace = 0; nOfSpace < nOfRows - rows; nOfSpace++)
        {
            cout << setw(3) << " ";
        }

        // Вътрешен цикъл: числата в реда
        for (cols = 0; cols <= rows; cols++)
        {
            // setw(3) подравнява числата в еднаква ширина
            cout << " " << setw(3) << value << " ";

            // Следващото число в реда се получава от предишното:
            // C(n, k+1) = C(n, k) * (n - k) / (k + 1)
            value = value * (rows - cols) / (cols + 1);
        }

        // Край на реда
        cout << endl;
    }
    cout << endl;
    return 0;
}
```
{% endcode %}

</details>
