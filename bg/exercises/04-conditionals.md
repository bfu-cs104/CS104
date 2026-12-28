---
description: Упражнения 11–13
---

# Проверки

Теорията към тези упражнения е в [глава 4](../lectures/04-conditionals.md). Опитайте първо сами: условието и примерът са достатъчни, а решението е скрито под тях.

## 11. Квадратно уравнение: подобрено решение <a href="#upr-11" id="upr-11"></a>

Решава a\*x^2 + b\*x + c = 0, като разглежда трите случая за d.

**Вход:** цели коефициенти a, b, c (a е различно от 0).

**Изход:** корените или съобщение, че няма реални решения.

**Уточнение:** При отрицателна дискриминанта изведете `No Real Solutions`; при d = 0 – `d=0, x=…`; иначе d, x1 и x2 като в упражнение 10.

**Примерно изпълнение**:

```text
a b c
4 4 1
d=0, x=-0.5
```

<details>

<summary>Решение</summary>

{% code title="11_sqeq2.cpp" lineNumbers="true" %}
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

    // Отрицателна дискриминанта: няма реални корени
    if(d<0) cout << "No Real Solutions" << endl;
    // Един двоен корен. Делим на 2.0, за да не е делението целочислено:
    // при 4 4 1 отговорът е -0.5
    if(d==0) cout << "d=0, x=" << (-b)/(2.0*a) << endl;
    // Два различни реални корена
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

## 12. Персонални финанси <a href="#upr-12" id="upr-12"></a>

**Вход:** избор на лихвен процент (1-6) и сума за инвестиране.

**Изход:** крайната сума и печалбата след един период.

**Уточнение:** Лихвите са 1 – 2.3%, 2 – 2.6%, 3 – 2.9%, 4 – 3.3%, 5 – 3.5%, 6 – 3.8%. При друг избор изведете `Invalid choice`.

**Примерно изпълнение**:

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

<summary>Решение</summary>

{% code title="12_finances.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
    // n е избраната оферта, sum е вложената сума
    int n,sum;
    // Крайна сума
    float total = 0;

    // Меню с лихвените проценти
    cout << "1. Interest rate 2.3%" << endl;
    cout << "2. Interest rate 2.6%" << endl;
    cout << "3. Interest rate 2.9%" << endl;
    cout << "4. Interest rate 3.3%" << endl;
    cout << "5. Interest rate 3.5%" << endl;
    cout << "6. Interest rate 3.8%" << endl;
    // Въвеждане на избора и на сумата
    cout << "Please select [1-6]: ";
    cin >> n;
    cout << "Enter amount to invest: ";
    cin >> sum;
    // Избор на формула според номера: сума + лихва.
    // break прекратява switch; без него се изпълнява и следващият случай
    switch(n)
    {
        case 1: total = sum + (sum*2.3)/100; break;
        case 2: total = sum + (sum*2.6)/100; break;
        case 3: total = sum + (sum*2.9)/100; break;
        case 4: total = sum + (sum*3.3)/100; break;
        case 5: total = sum + (sum*3.5)/100; break;
        case 6: total = sum + (sum*3.8)/100; break;
        // Всеки друг избор е невалиден: съобщаваме и спираме програмата
        default: cout << "Invalid choice" << endl; return 1;
    }
    // Извеждане на крайната сума (вложеното плюс лихвата) и на печалбата
    cout << "Total amount: " << total << endl;
    cout << "Profit: " << total - sum << endl;
    return 0;
}
```
{% endcode %}

</details>

## 13. Дължим данък за 2016 г. <a href="#upr-13" id="upr-13"></a>

**Вход:** доход.

**Изход:** дължим данък, пресметнат по таблица с прагове.

**Забележка:** праговете и ставките са условие на учебната задача, а не действащи данъчни правила.

**Уточнение:** До 2160 не се дължи данък. От 2160 до 3000 данъкът е 18% от частта над 2160; от 3000 до 7200 – 168 плюс 20% от частта над 3000; от 7200 нагоре – 1072 плюс 22% от частта над 7200.

**Примерно изпълнение**:

```text
Please enter income for 2016: 5000
Your tax is 568
```

<details>

<summary>Решение</summary>

{% code title="13_nap_2016.cpp" lineNumbers="true" %}
```cpp
#include<iostream>
using namespace std;
int main()
{
   // Доход и данък
   float income, tax = 0;
   
   // Вход
   cout << "Please enter income for 2016: ";
   cin >> income;

   // Пресмятане: проверките вървят от най-ниския праг нагоре
   // До 2160 не се дължи данък
   if(income < 2160) tax = 0;
   // 18% върху частта над 2160
   else if(income < 3000) tax = (income - 2160) * 0.18;
   // 168 плюс 20% върху частта над 3000
   else if(income < 7200) tax = 168 + (income - 3000) * 0.2;
   // 1072 плюс 22% върху частта над 7200
   else tax = 1072 + (income - 7200) * 0.22;

   // Изход
   cout << "Your tax is " << tax << endl;
   return 0;
}
```
{% endcode %}

</details>
