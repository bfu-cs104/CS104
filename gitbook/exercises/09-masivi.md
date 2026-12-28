---
description: Упражнения 39–45
---

# Масиви

Теорията към тези упражнения е в [глава 7](../lectures/07-masivi.md). Опитайте първо сами: условието и примерът са достатъчни, а решението е скрито под тях.

## 39. Първите n числа на Фибоначи в масив <a href="#upr-39" id="upr-39"></a>

**Вход:** n (от 1 до 47, защото следващото число не се побира в int).

**Изход:** първите n числа, започвайки от 0.

**Примерно изпълнение**:

```text
Enter n:
10
0 1 1 2 3 5 8 13 21 34
```

<details>

<summary>Решение</summary>

{% code title="39_fibbonaci.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{   
    // Вход
    int n;
    cout << "Enter n: " << endl;
    cin >> n;

    // Проверка: следващото число не се побира в int
    if (n < 1 || n > 47)
    {
        cout << "n must be between 1 and 47" << endl;
        return 1;
    }

    // Пресмятане: всяко число е сбор от предходните две
    // Първите три стойности са зададени, останалите са 0
    int fib[100] = {0,1,1};
    for (int i = 3; i < n; i++)
    {
        fib[i] = fib[i-1] + fib[i-2];
    }

    // Извеждане на всички числа
    for (int i = 0; i < n; i++)
    {
        cout << fib[i] << " ";
    }
    
    return 0;
}
```
{% endcode %}

</details>

## 40. Първите n числа на Трибоначи в масив <a href="#upr-40" id="upr-40"></a>

**Вход:** n (от 1 до 37, защото следващите числа не се побират в int).

**Изход:** първите n числа, започвайки от 0.

**Примерно изпълнение**:

```text
10
0 1 1 2 4 7 13 24 44 81
```

<details>

<summary>Решение</summary>

{% code title="40_tribonachi.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Вход
    int n;
    cin >> n;

    // Проверка: следващото число не се побира в int
    if (n < 1 || n > 37)
    {
        cout << "n must be between 1 and 37" << endl;
        return 1;
    }

    // Пресмятане: всяко число е сбор от предходните три
    // Първите четири стойности са зададени, останалите са 0
    int trib[100] = {0,1,1,2};

    for(int i = 4;i<n;i++)
    {
       trib[i] = trib[i-3] + trib[i-2] + trib[i-1];
    }

    // Извеждане на всички числа
    for(int a = 0;a<n;a++)
    {
        cout << trib[a] << " ";
    }

    return 0;
}
```
{% endcode %}

</details>

## 41. Сума f = x^1 + x^2 + ... + x^n с масив <a href="#upr-41" id="upr-41"></a>

**Вход:** x и n (n е най-много 100).

**Изход:** стойността на f. За разлика от упражнение 31 събираемите се пазят в масив.

**Примерно изпълнение**:

```text
2 5
62
```

<details>

<summary>Решение</summary>

{% code title="41_f3.cpp" lineNumbers="true" %}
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
    // Масив за събираемите; {0} нулира всички елементи
    int f[100] = {0};
    cin >> x >> n;

    // Проверка: масивът има място за 100 елемента
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }

    // Индексите започват от 0, затова степента е i + 1
    for(int i = 0;i < n;i++)
    {
      f[i] = pow(x, i+1);
      sum = sum + f[i];
    }
    // Извеждане на резултата
    cout << sum << endl;
    return 0;
}
```
{% endcode %}

</details>

## 42. Максимална и минимална стойност в масив <a href="#upr-42" id="upr-42"></a>

**Вход:** n (най-много 100) и n числа.

**Изход:** най-малкото и най-голямото число.

**Примерно изпълнение**:

```text
5
4 -2 9 0 7
-2 9
```

<details>

<summary>Решение</summary>

{% code title="42_min_max.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Брой на числата
    int n;
    cin >> n;

    // Проверка: масивът има място за 100 елемента
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }

    // Въвеждане на числата в масива
    int a[100];
    for (int i = 0; i < n; i++)
    {
        cin >> a[i];
    }
    
    // Намиране на минимума и максимума
    // Започваме от първия елемент, за да е верен резултатът за всякакви числа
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

## 43. Брой срещания на дадено число <a href="#upr-43" id="upr-43"></a>

**Вход:** n (най-много 100), търсеното x и n числа.

**Изход:** колко пъти се среща x.

**Уточнение:** Първо се въвежда n, после x и накрая числата.

**Примерно изпълнение**:

```text
n:6
x:3
3 1 3 5 3 2
3 repeats 3 times.
```

<details>

<summary>Решение</summary>

{% code title="43_counting.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Вход: брой числа и търсена стойност
    int n, x, count=0;
    cout<<"n:";
    cin >> n;

    // Проверка: масивът има място за 100 елемента
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }
    cout<<"x:";
    cin >> x;

    // Масив за числата
    int a[100];
    for (int i = 0; i < n; i++)
    {
        // Въвеждане на поредното число
        cin >> a[i];
        // При съвпадение увеличаваме брояча
        if(a[i]==x) count++;
    }

    // Изход
    cout << x << " repeats " << count << " times."<< endl;
    return 0;
}
```
{% endcode %}

</details>

## 44. Индексите, на които се среща дадено число <a href="#upr-44" id="upr-44"></a>

**Вход:** n (най-много 100), търсеното s и n числа.

**Изход:** индексите на съвпаденията; броенето започва от 0.

**Уточнение:** Първо се въвежда n, после търсеното число и накрая числата.

**Примерно изпълнение**:

```text
n:6
s:3
3 1 3 5 3 2
0 2 4
```

<details>

<summary>Решение</summary>

{% code title="44_search.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Брой числа и търсена стойност
    int n, s;
    cout<<"n:";
    cin >> n;

    // Проверка: масивът има място за 100 елемента
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }
    cout<<"s:";
    cin >> s;

    // Масив за числата
    int a[100];
    // Въвеждане и проверка в един и същ цикъл
    for (int i = 0; i < n; i++)
    {
        cin >> a[i];
        // При съвпадение извеждаме индекса
        if (a[i]==s) cout << i << " ";        
        
    }

    return 0;
}
```
{% endcode %}

</details>

## 45. Сортиране на масив по метода на мехурчето <a href="#upr-45" id="upr-45"></a>

**Вход:** n (най-много 100) и n числа.

**Изход:** числата във възходящ ред.

**Примерно изпълнение**:

```text
n:5
4 -2 9 0 7
-2 0 4 7 9
```

<details>

<summary>Решение</summary>

{% code title="45_bubble_sort_v1.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Вход
    int n;
    cout<<"n:";
    cin >> n;

    // Проверка: масивът има място за 100 елемента
    if (n < 1 || n > 100)
    {
        cout << "n must be between 1 and 100" << endl;
        return 1;
    }

    int a[100];
    for (int i = 0; i < n; i++) cin >> a[i];
    // След всяко преминаване най-голямото останало число е на мястото си
    for (int i = 0; i < n-1; i++)
    {
        // Сравняваме съседните елементи в несортираната част
        for (int j = 0; j < (n - 1 - i); j++)
        {
            // Ако са в грешен ред, ги разменяме чрез помощна променлива
            if(a[j] > a[j + 1])
            {
                int temp = a[j];
                a[j] = a[j + 1];
                a[j + 1] = temp;
            }
        }
    }
    // Изход
    for (int i = 0; i < n; i++) cout << a[i] << " ";
    return 0;
}
```
{% endcode %}

</details>
