---
description: Упражнения 01–03
---

# Първи стъпки

Теорията към тези упражнения е в [глава 2](../lectures/02-parvi-stapki.md). Опитайте първо сами: условието и примерът са достатъчни, а решението е скрито под тях.

## 01. Здравей, свят! <a href="#upr-01" id="upr-01"></a>

**Изход:** текстът Hello World на екрана.

**Примерно изпълнение**:

```text
Hello World
```

<details>

<summary>Решение</summary>

{% code title="01_hello.cpp" lineNumbers="true" %}
```cpp
// Библиотека за вход и изход (cin, cout)
#include<iostream>
// Позволява да пишем cout вместо std::cout
using namespace std;
// Главна функция: оттук започва изпълнението на програмата
int main()
{
    // Извеждаме текст; endl преминава на нов ред
    cout << "Hello World" << endl;
    // Връщаме 0 на операционната система: програмата завърши успешно
    return 0; 
}
```
{% endcode %}

</details>

## 02. Сума на две цели числа <a href="#upr-02" id="upr-02"></a>

**Вход:** две цели числа a и b.

**Изход:** сумата a+b.

**Примерно изпълнение**:

```text
a=5
b=7
a+b=12
```

<details>

<summary>Решение</summary>

{% code title="02_sum.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Променливи за двете цели числа
    int a,b;

    // Въвеждане на първото число
    cout << "a=";
    cin >> a;

    // Въвеждане на второто число
    cout << "b=";
    cin >> b;

    // Пресмятане и извеждане на сумата
    cout << "a+b=" << a+b << endl;

    return 0;
}
```
{% endcode %}

</details>

## 03. Периметър и лице на правоъгълник <a href="#upr-03" id="upr-03"></a>

**Вход:** страните a и b (цели числа).

**Изход:** периметър p и лице s.

**Примерно изпълнение**:

```text
a=3
b=4
p=14
s=12
```

<details>

<summary>Решение</summary>

{% code title="03_rectangle.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Страни на правоъгълника
    int a,b;

    // Въвеждане на страните
    cout << "a=";
    cin >> a;
    cout << "b=";
    cin >> b;

    // Периметър: P = 2(a + b)
    int p = 2 * (a+b);
    // Лице: S = a * b
    int s = a * b;

    // Извеждане на резултатите
    cout << "p=" << p << endl;
    cout << "s=" << s << endl;
    
    return 0;
}
```
{% endcode %}

</details>
