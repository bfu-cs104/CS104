---
description: Упражнения 46–50
---

# Многомерни масиви

Теорията към тези упражнения е в [глава 8](../lectures/08-multidimensional-arrays-and-strings.md). Опитайте първо сами: условието и примерът са достатъчни, а решението е скрито под тях.

## 46. Сортиране на матрица 3 x 3 <a href="#upr-46" id="upr-46"></a>

**Вход:** 9 числа, въведени по редове.

**Изход:** матрицата с елементи във възходящ ред по редове.

**Примерно изпълнение**:

```text
9 8 7
6 5 4
3 2 1
1	2	3
4	5	6
7	8	9
```

<details>

<summary>Решение</summary>

{% code title="46_bubble_sort_v2.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Вход
    int a[3][3];
    for (int i = 0; i < 3; i++) 
        for (int j = 0; j < 3; j++) 
            cin >> a[i][j];
    // За всяка позиция [i][j]...
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            // ...обхождаме всички елементи [k][l]
            for (int k = 0; k < 3; k++)
                for (int l = 0; l < 3; l++)
                    // Разменяме, когато са в грешен ред. Условието изглежда обърнато,
                    // но след обхождането на всички двойки редът е възходящ
                    if(a[i][j] < a[k][l])
                    {
                        // Размяна чрез помощна променлива
                        int temp = a[i][j];
                        a[i][j] = a[k][l];
                        a[k][l] = temp;
                     }
    // Изход; \t подравнява колоните
    for (int i = 0; i < 3; i++) 
    {
        for (int j = 0; j < 3; j++) 
            cout << a[i][j] << "\t";        
        cout << "\n";
    }
    return 0;
}
```
{% endcode %}

</details>

## 47. Умножение на матрица с число <a href="#upr-47" id="upr-47"></a>

**Вход:** матрица 3 x 3 и число n.

**Изход:** матрицата, в която всеки елемент е умножен по n.

**Примерно изпълнение**:

```text
Enter matrix values:
1 2 3
4 5 6
7 8 9
n=
2
2	4	6
8	10	12
14	16	18
```

<details>

<summary>Решение</summary>

{% code title="47_matrix_number.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Число, по което умножаваме
    int n;

    // Вход: външният цикъл е по редове, вътрешният по колони
    int matrix[3][3];
    cout << "Enter matrix values: " << endl;
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> matrix[i][j];

    // Въвеждане на множителя
    cout << "n=" << endl;
    cin >> n;

    // Умножение и извеждане
    for (int i = 0; i < 3; i++)
    {
        for (int j = 0; j < 3; j++)
        {
            // Съкратен запис на matrix[i][j] = matrix[i][j] * n
            matrix[i][j] *= n;
            cout << matrix[i][j] << "\t";
        }
        cout << endl;
    }
    
    return 0;
}
```
{% endcode %}

</details>

## 48. Сума на две матрици <a href="#upr-48" id="upr-48"></a>

**Вход:** две матрици 3 x 3.

**Изход:** матрица, чиито елементи са сборове на съответните елементи.

**Примерно изпълнение**:

```text
Enter matrix values:
1 2 3
4 5 6
7 8 9
9 8 7
6 5 4
3 2 1
10	10	10
10	10	10
10	10	10
```

<details>

<summary>Решение</summary>

{% code title="48_sum_of_matrix.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Вход: първо матрицата a, след нея b
    int a[3][3], b[3][3];
    cout << "Enter matrix values: " << endl;
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> a[i][j];
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> b[i][j];
        
    // Събиране на елементите на еднакви позиции и извеждане
    for (int i = 0; i < 3; i++)
    {
        for (int j = 0; j < 3; j++)
            cout << a[i][j] + b[i][j]<< "\t";
        cout << endl;
    }
    
    return 0;
}
```
{% endcode %}

</details>

## 49. Произведение на матрици по Адамар (поелементно) <a href="#upr-49" id="upr-49"></a>

**Вход:** две матрици 3 x 3.

**Изход:** матрица, чиито елементи са произведения на съответните елементи.

**Забележка:** обикновеното произведение на матрици е в упражнение 50.

**Примерно изпълнение**:

```text
Enter matrix values:
1 2 3
4 5 6
7 8 9
9 8 7
6 5 4
3 2 1
9	16	21
24	25	24
21	16	9
```

<details>

<summary>Решение</summary>

{% code title="49_adamar.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
// Вместо цялото пространство std включваме само нужните имена
using std::cout;
using std::cin;
int main()
{
    // Вход: първо матрицата a, след нея b
    int a[3][3], b[3][3];
    cout << "Enter matrix values:\n";
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> a[i][j];
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> b[i][j];
        
    // Умножение на елементите на еднакви позиции и извеждане
    for (int i = 0; i < 3; i++)
    {
        for (int j = 0; j < 3; j++)
            cout << a[i][j] * b[i][j]<< "\t";
        cout << '\n';
    }
    return 0;
}
```
{% endcode %}

</details>

## 50. Произведение на матрици <a href="#upr-50" id="upr-50"></a>

**Вход:** две матрици 3 x 3.

**Изход:** матрицата c = a \* b.

**Примерно изпълнение**:

```text
Enter matrix values:
1 2 3
4 5 6
7 8 9
9 8 7
6 5 4
3 2 1
30	24	18
84	69	54
138	114	90
```

<details>

<summary>Решение</summary>

{% code title="50_matrix_multiplication.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // c започва от нули, защото в нея натрупваме суми
    int a[3][3], b[3][3], c[3][3] = {0};
    cout << "Enter matrix values: " << endl;

    // Въвеждане на матрицата a
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> a[i][j];

    // Въвеждане на матрицата b
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> b[i][j];

    // Елементът c[i][j] е сума от произведенията на ред i от a
    // и колона j от b
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            for (int k = 0; k < 3; k++)
                c[i][j] += a[i][k] * b[k][j];

    // Извеждане на резултата
    for (int i = 0; i < 3; i++)
    {
        for (int j = 0; j < 3; j++)
            cout << c[i][j]<< "\t";
        cout << endl;
    }
    
    return 0;
}
```
{% endcode %}

</details>
