---
description: Упражнения 04–10
---

# Пресмятания

Теорията към тези упражнения е в [глава 3](../lectures/03-calculations.md). Опитайте първо сами: условието и примерът са достатъчни, а решението е скрито под тях.

## 04. Дължина на окръжност, лице на кръг и обем на сфера <a href="#upr-04" id="upr-04"></a>

**Вход:** радиус r.

**Изход:** дължина p, лице s и обем v.

**Уточнение:** Използвайте π = 3.14. Формули: p = 2πr, s = πr², v = 4/3·πr³.

**Примерно изпълнение**:

```text
r=2
p=12.56
s=12.56
v=33.4933
```

<details>

<summary>Решение</summary>

{% code title="04_circle.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Радиус (дробно число)
    float r;

    // Въвеждане на радиуса
    cout << "r=";
    cin >> r;

    // Дължина на окръжността: 2 * pi * r
    float p = 2 * 3.14 * r;
    // Лице на кръга: pi * r^2
    float s = 3.14 * r * r;
    // Обем на сфера: 4/3 * pi * r^3
    // Пишем 4.0 / 3, защото 4 / 3 е целочислено деление и дава 1
    float v = 4.0 / 3 * 3.14 * r * r * r;

    // Извеждане на резултатите
    cout << "p=" << p << endl;
    cout << "s=" << s << endl;
    cout << "v=" << v << endl;
    
    return 0;
}
```
{% endcode %}

</details>

## 05. Монети в джоба <a href="#upr-05" id="upr-05"></a>

**Вход:** броят на монетите от всеки вид (евро и евроцентове).

**Изход:** обща сума в евро и общ брой монети.

**Примерно изпълнение**:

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

<summary>Решение</summary>

{% code title="05_pocket_money.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Брой монети от всеки вид: m01 е за 1 цент, m1 е за 1 евро, m2 е за 2 евро
    int m01, m02, m05, m10, m20, m50, m1, m2;

    // Въвеждане на броя монети от всеки вид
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

    // Сума: броят по стойността на монетата в евро
    float sum = m01*0.01+m02*0.02+m05*0.05+m10*0.1+m20*0.2+m50*0.5+m1+m2*2;
    // Общ брой монети
    float count = m01+m02+m05+m10+m20+m50+m1+m2;

    // Извеждане на резултатите
    cout << "Total = " << sum << " EUR" << endl;
    cout << "Count = " << count << endl;

    return 0;
}
```
{% endcode %}

</details>

## 06. Отделяне на цифрите на трицифрено число <a href="#upr-06" id="upr-06"></a>

**Вход:** трицифрено число, например 123.

**Изход:** цифрите в обратен ред, например 321.

**Примерно изпълнение**:

```text
123
321
```

<details>

<summary>Решение</summary>

{% code title="06_reverse_number.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Въвеждане на числото
    int a;
    cin >> a;

    // Делението на 100 и 10 премахва последните цифри,
    // а остатъкът при деление на 10 дава последната цифра
    // Стотици
    int a1 = (a/100)%10;
    // Десетици
    int a2 = (a/10)%10;
    // Единици
    int a3 = (a/1)%10;

    // Извеждане в обратен ред: единици, десетици, стотици
    cout << a3 << a2 << a1 << endl;
    return 0;
}
```
{% endcode %}

</details>

## 07. Сума и произведение от цифрите на четирицифрено число <a href="#upr-07" id="upr-07"></a>

**Вход:** четирицифрено число, например 1234.

**Изход:** сумата и произведението на цифрите, например 10 24.

**Примерно изпълнение**:

```text
1234
10 24
```

<details>

<summary>Решение</summary>

{% code title="07_sumpro.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Въвеждане на числото
    int a;
    cin >> a;

    // Отделяне на цифрите: a4 са хилядите, a1 са единиците
    int a4 = (a/1000)%10;
    int a3 = (a/100)%10;
    int a2 = (a/10)%10;
    int a1 = (a/1)%10;

    // Сума на цифрите
    cout << a1 + a2 + a3 + a4 << " ";
    // Произведение на цифрите
    cout << a1 * a2 * a3 * a4 << endl;

    return 0;
}
```
{% endcode %}

</details>

## 08. Сума от цифрите на нечетни позиции в петцифрено число <a href="#upr-08" id="upr-08"></a>

**Вход:** петцифрено число, например 12345.

**Изход:** сумата на цифрите на позиции 1, 3 и 5, например 9.

**Примерно изпълнение**:

```text
12345
9
```

<details>

<summary>Решение</summary>

{% code title="08_oddsum.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Въвеждане на числото
    int a;
    cin >> a;

    // Отделяне на цифрите; позициите се броят отдясно наляво
    int a5 = (a/10000)%10;
    int a4 = (a/1000)%10;
    int a3 = (a/100)%10;
    int a2 = (a/10)%10;
    int a1 = (a/1)%10;

    // Сума на цифрите на нечетни позиции
    cout << a1 + a3 + a5 << endl;

    return 0;
}
```
{% endcode %}

</details>

## 09. Произведение от цифрите на четни позиции в шестцифрено число <a href="#upr-09" id="upr-09"></a>

**Вход:** шестцифрено число, например 123456.

**Изход:** произведението на цифрите на позиции 2, 4 и 6, например 15.

**Примерно изпълнение**:

```text
123456
15
```

<details>

<summary>Решение</summary>

{% code title="09_evenpro.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // Въвеждане на числото
    int a;
    cin >> a;

    // Отделяне на цифрите; позициите се броят отдясно наляво
    int a6 = (a/100000)%10;
    int a5 = (a/10000)%10;
    int a4 = (a/1000)%10;
    int a3 = (a/100)%10;
    int a2 = (a/10)%10;
    int a1 = (a/1)%10;

    // Произведение на цифрите на четни позиции
    cout << a2 * a4 * a6 << endl;

    return 0;
}
```
{% endcode %}

</details>

## 10. Квадратно уравнение <a href="#upr-10" id="upr-10"></a>

Решава a\*x^2 + b\*x + c = 0.

**Вход:** цели коефициенти a, b, c (a е различно от 0).

**Изход:** дискриминанта d и корени x1, x2.

**Уточнение:** Коренът x1 е със знак + пред квадратния корен: x1 = (−b + √d) / (2a), x2 = (−b − √d) / (2a).

**Примерно изпълнение**:

```text
a b c
1 -5 6
d=1
x1=3
x2=2
```

<details>

<summary>Решение</summary>

{% code title="10_sqeq.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
// Математически функции: pow и sqrt
#include<cmath>
using namespace std;
int main()
{
    // Коефициенти на уравнението
    int a,b,c;

    // Въвеждане на коефициентите
    cout << "a b c" << endl;
    cin >> a >> b >> c;

    // Дискриминанта: d = b^2 - 4ac
    float d = pow(b,2) - 4*a*c;

    // Корени по формулата (-b +/- sqrt(d)) / (2a)
    float x1 = ((-b) + sqrt(d)) / (2*a);
    float x2 = ((-b) - sqrt(d)) / (2*a);

    // Извеждане на резултатите
    cout << "d=" << d << endl;
    cout << "x1=" << x1 << endl;
    cout << "x2=" << x2 << endl;

    return 0;
}
```
{% endcode %}

</details>
