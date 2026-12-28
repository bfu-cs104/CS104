---
description: Упражнения 34–38
---

# Подпрограми

Теорията към тези упражнения е в [глава 6](../lectures/06-subprograms.md). Опитайте първо сами: условието и примерът са достатъчни, а решението е скрито под тях.

## 34. Рекурсивен факториел <a href="#upr-34" id="upr-34"></a>

**Вход:** n (от 0 до 12).

**Изход:** n!

**Забележка:** при n > 12 резултатът не се побира в int.

**Примерно изпълнение**:

```text
Enter max number:
5
120
```

<details>

<summary>Решение</summary>

{% code title="34_fak.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Рекурсивна функция: извиква сама себе си
int fak(int n)
{
    // База: 0! = 1 и 1! = 1
    if(n<=1) return 1;
    // Стъпка: n! = n * (n-1)!
    else return n*fak(n-1);
}

int main()
{
    // Вход
    int n;
    cout << "Enter max number: " << endl;
    cin >> n;
    // Извикване на функцията и извеждане на резултата
    cout << fak(n) << endl;
    return 0;
}
```
{% endcode %}

</details>

## 35. Комбинации C(n, k) чрез рекурсивен факториел <a href="#upr-35" id="upr-35"></a>

**Вход:** k и n, където 0 \<= k \<= n (например 6 и 49 за тото 6 от 49).

**Изход:** броят на комбинациите n! / (k! \* (n-k)!).

**Уточнение:** Първо се въвежда k, след това n.

**Примерно изпълнение**:

```text
k=6
n=49
1.39838e+07
```

<details>

<summary>Решение</summary>

{% code title="35_combinations.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Рекурсивен факториел; double побира много по-големи стойности от int
double fak(double n)
{
    // База: 0! = 1 и 1! = 1; нужна е при k = 0 и при k = n
    if(n<=1) return 1;
    // Стъпка: n! = n * (n-1)!
    else return n*fak(n-1);
}

int main()
{
    // k: брой избрани елементи; n: общ брой елементи
    double n,k;
    cout << "k=";
    cin >> k;
    cout << "n=";
    cin >> n;
    // Формула за броя на комбинациите
    cout << fak(n) / (fak(k) * fak(n-k)) << endl;
    return 0;
}
```
{% endcode %}

</details>

## 36. Степен на двойката чрез рекурсия <a href="#upr-36" id="upr-36"></a>

**Вход:** n (от 0 до 30).

**Изход:** 2^n.

**Уточнение:** Използвайте рекурсия.

**Примерно изпълнение**:

```text
Enter n:
10
pow(2,n)= 1024
```

<details>

<summary>Решение</summary>

{% code title="36_power.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Рекурсивна функция за 2^n
int power(int n)
{
    // База: 2^0 = 1
    if(n==0) return 1;
    // Стъпка: 2^n = 2 * 2^(n-1)
    return 2 * power(n-1);
}

int main()
{   
    // Вход
    int n;
    cout << "Enter n: " << endl;
    cin >> n;
    // Изход
    cout << "pow(2,n)= " << power(n) << endl;
    return 0;
}
```
{% endcode %}

</details>

## 37. Степен на произволно число чрез рекурсия <a href="#upr-37" id="upr-37"></a>

**Вход:** основа a и степен n (n >= 0).

**Изход:** a^n.

**Уточнение:** Първо се въвежда основата a, след това степента n.

**Примерно изпълнение**:

```text
Enter a, n:
3 4
3^4= 81
```

<details>

<summary>Решение</summary>

{% code title="37_step.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Рекурсивна функция за a^n
int power(int a, int n)
{
    // База: a^0 = 1
    if(n==0) return 1;
    // Стъпка: a^n = a * a^(n-1)
    return a * power(a, n-1);
}

int main()
{   
    // Вход
    int n, a;
    cout << "Enter a, n: " << endl;
    cin >> a >> n;
    // Изход
    cout << a <<"^" << n <<"= " << power(a,n) << endl;
    return 0;
}
```
{% endcode %}

</details>

## 38. Двоично представяне на числата от 1 до 1000 <a href="#upr-38" id="upr-38"></a>

**Изход:** по едно число на ред, записано в двоична бройна система.

**Примерно изпълнение** (съкратено):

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

<summary>Решение</summary>

{% code title="38_binary.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;

// Рекурсивно извежда number в двоичен вид
void binary(int number) 
{
    // Остатък при деление на 2, т.е. последната двоична цифра
    int remainder;
 
    // База: 0 и 1 се записват по един и същ начин
    if(number <= 1) {
        cout << number;
        return;
    }

    // Запомняме последната цифра
    remainder = number%2;
    // Първо извеждаме останалите цифри; number >> 1 е деление на 2
    binary(number >> 1);
    // Накрая извеждаме последната цифра, затова редът е правилен
    cout << remainder;
}

int main()
{
	// Горна граница
	int N=1000; 
	// Обхождаме всички числа от 1 до N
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
