---
description: >-
  Класът обединява данните и действията с тях. От един клас създаваме много обекти.
layout:
  width: wide
---

# Обектно-ориентирано програмиране

## Учебни цели

* Да се моделират явления чрез класове и обекти
* Да се усвоят капсулиране, наследяване и полиморфизъм
* Да се решават цялостни задачи с обектно-ориентиран подход

След тази глава читателят:

* обяснява разликата между клас и обект
* създава клас с частни данни, конструктор и публичен интерфейс
* предефинира оператори за собствен тип
* проследява реда на конструкторите и деструкторите
* избира между наследяване и композиция
* проектира йерархия с виртуални функции

{% hint style="info" %}
**Предпоставки.** Лекции 6 и 10 – функции, референции, указатели и RAII.
{% endhint %}

## Класове и обекти

### От променливи към обекти

{% code title="Разпилени данни" %}
```cpp
string name1, name2;
double grade1, grade2;
// ...
print(name1,
      grade2); // грешка
```
{% endcode %}

{% code title="Структура: данните са заедно" %}
```cpp
struct Student
{
    string name;
    double grade = 2;
};
Student s{"Ana", 5.5};
cout << s.name << " " << s.grade;
```
{% endcode %}

**Изход:**

```text
Ana 5.5
```

{% code title="Клас: данни + поведение + защита" %}
```cpp
class Account
{
public:
    void deposit(double x)
    { if (x > 0) balance += x; }
    double get() const
    { return balance; }
private:
    double balance = 0;
};
```
{% endcode %}

{% hint style="info" %}
**struct и class.** Единствената езикова разлика: в `struct` членовете са публични по подразбиране, а в `class` – частни. Прието е `struct` да се ползва за прости данни, а `class` – когато има правила, които трябва да се пазят.
{% endhint %}

### Клас и обект

{% hint style="info" %}
**Определение.** Класът е тип, дефиниран от програмиста, който обединява данни (**член данни**) и функции (**член функции**, методи).
{% endhint %}

{% hint style="info" %}
**Определение.** Обектът е екземпляр (**инстанция**) на клас. Всеки обект има собствени член данни, а кодът на методите е общ.
{% endhint %}

* Данните описват **състоянието**, а методите – **поведението**
* Класът е чертежът, а обектите са построените по него къщи

<figure><img src="../assets/l11-04-1.png" alt="UML диаграма на клас Point и два обекта A и B"><figcaption><p>UML диаграма на клас Point и два обекта A и B</p></figcaption></figure>

### Капсулиране

{% hint style="info" %}
**Определение.** Капсулирането обединява данните с методите, които ги обработват, и скрива вътрешното представяне от останалата програма.
{% endhint %}

* Обектът сам пази своите правила (**инварианти**)
* Вътрешното представяне може да се смени, без да се променя кодът, който ползва класа
* Грешките се търсят на едно място – в методите на класа

{% code title="Невалидно състояние е невъзможно" %}
```cpp
class Temperature
{
public:
    void set(double c)
    {
        if (c < -273.15)
            throw invalid_argument("below 0 K");
        celsius = c;
    }
    double get() const { return celsius; }
private:
    double celsius = 0;
};
int main()
{
    try { Temperature t; t.set(-300); }
    catch (const exception& e) { cout << e.what(); }
}
```
{% endcode %}

**Изход:**

```text
below 0 K
```

### Спецификатори за достъп

| Спецификатор | От самия клас | От наследник | Отвън | Употреба |
| --- | :---: | :---: | :---: | --- |
| `public` | да | да | да | Интерфейсът на класа |
| `protected` | да | да | не | Членове, нужни на наследниците |
| `private` | да | не | не | Данни и помощни функции |

* Действат от мястото си до следващия спецификатор и завършват с двоеточие
* Могат да се повтарят, но е прието всеки да се появи веднъж, първо `public`
* Член данните са `private`, а методите, предназначени за клиентите, са `public`
* Клас с по един `get` и `set` за всяко поле не е капсулиран: той само усложнява `struct`

### Кодови конвенции

| Елемент | Конвенция в курса | Пример |
| --- | --- | --- |
| Клас, структура | PascalCase | `BankAccount` |
| Метод, функция, променлива | camelCase | `addPoints`, `totalSum` |
| Частно поле | camelCase с долна черта накрая | `balance_` |
| Константа | главни букви | `MAX_SIZE` |
| Метод, който не променя обекта | маркира се с `const` | `double area() const;` |

{% hint style="success" %}
**Добра практика.** Важен е не конкретният стил, а **последователността** в целия проект. Повечето фирми имат писмен документ с правила, а инструменти като `clang-format` ги прилагат автоматично.
{% endhint %}

## Живот на обекта

### Конструктор

{% hint style="info" %}
**Определение.** Конструкторът е специален метод с името на класа, без тип на резултата. Изпълнява се при създаването на обект и го привежда в **валидно** начално състояние.
{% endhint %}

* **По подразбиране**: без аргументи; компилаторът го създава само ако няма друг конструктор
* **Претоварени** конструктори: едно име, различни параметри
* Полетата се инициализират в **списък** след двоеточието, преди тялото

{% hint style="success" %}
**Добра практика.** `explicit` забранява неявното превръщане на един аргумент в обект.
{% endhint %}

```cpp
class Point
{
public:
    Point() = default;
    Point(double x, double y) : x_(x), y_(y) {}

    void print() const
    {
        cout << "(" << x_ << ", " << y_ << ")\n";
    }
private:
    double x_ = 0, y_ = 0;
};
int main()
{
    Point a, b(3, 4), c{5, 6};
    a.print();  b.print();  c.print();
}
```

**Изход:**

```text
(0, 0)
(3, 4)
(5, 6)
```

### Деструктор

```cpp
struct Trace
{
    string id;
    explicit Trace(string s) : id(std::move(s))
    { cout << "+" << id << " "; }
    ~Trace() { cout << "-" << id << " "; }
};
int main()
{
    Trace a("A");
    {
        Trace b("B");
        Trace c("C");
    }                    // край на вътрешния блок
    cout << "| ";
}
```

**Изход:**

```text
+A +B +C -C -B | -A
```

{% hint style="info" %}
**Определение.** Деструкторът `~ИмеНаКлас()` се изпълнява непосредствено преди унищожаването на обекта и освобождава заетите от него ресурси.
{% endhint %}

* Обектите се унищожават в ред, **обратен** на създаването
* Деструкторът е сърцето на RAII: файлове, памет, мрежови връзки

{% hint style="success" %}
**Добра практика.** **Правило на нулата**: ако полетата са `string`, `vector` или `unique_ptr`, деструктор и копиране не се пишат.
{% endhint %}

### Интерфейс и имплементация

{% code title="circle.h – интерфейс" %}
```cpp
#pragma once
class Circle
{
public:
    explicit Circle(double r);
    double area() const;
    double radius() const { return r_; }
private:
    double r_;
};
```
{% endcode %}

{% code title="circle.cpp – имплементация" %}
```cpp
#include "circle.h"
#include <numbers>

Circle::Circle(double r)
    : r_(r > 0 ? r : 0) {}

double Circle::area() const
{
    return std::numbers::pi * r_ * r_;
}
```
{% endcode %}

* Клиентите на класа виждат само `.h` файла; промяна в `.cpp` не изисква промяна в техния код
* Операторът `::` показва към кой клас принадлежи методът
* **Вградена** (inline) функция: метод, чието тяло е в класа, като `radius()`. `inline` позволява дефиницията да присъства в няколко файла; дали ще я вгради, решава компилаторът

Съвременното значение на inline е за правилото за единствена дефиниция (ODR); оптимизацията е решение на компилатора.

## Наследяване и полиморфизъм

### Наследяване

{% hint style="info" %}
**Определение.** Наследяването създава нов клас (**производен**, наследник) върху съществуващ (**базов**, родител). Наследникът получава членовете на родителя и добавя свои.
{% endhint %}

{% columns %}
{% column width="50%" %}
```cpp
class Person { /* ... */ };
class Student : public Person { /* ... */ };
```

* „Мога да правя тези неща, защото моят родител може“
* Публичното наследяване означава **„е вид“**: студентът е вид човек

{% hint style="danger" %}
**Внимание.** `class Student : Person` без `public` е **частно** наследяване и връзката „е вид“ се губи.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l11-11-1.png" alt="UML: Student и Teacher наследяват Person"><figcaption><p>UML: Student и Teacher наследяват Person</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### Конструктори в йерархия

```cpp
struct Person
{
    explicit Person(string n) : name(std::move(n))
    { cout << "Person "; }
    ~Person() { cout << "~Person "; }
    string name;
};
struct Student : Person
{
    Student(string n, int f)
        : Person(std::move(n)), fn(f)   // родителят е пръв
    { cout << "Student "; }
    ~Student() { cout << "~Student "; }
    int fn;
};
int main() { Student s("Ana", 102); cout << "| "; }
```

**Изход:**

```text
Person Student | ~Student ~Person
```

* Преди тялото на конструктора на наследника се изпълнява конструкторът на **родителя**
* Аргументите се подават в списъка за инициализация – **верижно свързване** на конструктори
* Деструкторите се изпълняват в обратен ред

{% hint style="info" %}
**Защита на данните в йерархия.** `private` полетата на родителя съществуват в наследника, но не са достъпни пряко. `protected` ги отваря за цялата йерархия; по-добре е данните да останат `private`, а родителят да предостави методи.
{% endhint %}

### Припокриване и виртуални функции

```cpp
class Shape
{
public:
    virtual ~Shape() = default;
    virtual double area() const = 0;   // чисто виртуална
    virtual string name() const { return "shape"; }
};
class Square : public Shape
{
public:
    explicit Square(double a) : a_(a) {}
    double area() const override { return a_ * a_; }
    string name() const override { return "square"; }
private:
    double a_;
};
```

{% hint style="info" %}
**Определение.** **Припокриване** (overriding): наследникът дава своя реализация на виртуален метод на родителя.
{% endhint %}

* `virtual` – изборът на метод се прави по **действителния** тип на обекта
* `override` – компилаторът проверява, че наистина припокриваме
* `= 0` прави класа **абстрактен**: обекти от него не се създават

{% hint style="danger" %}
**Внимание.** Базов клас с виртуални функции трябва да има **виртуален деструктор**. Иначе изтриването през указател към родителя е недефинирано поведение.
{% endhint %}

### Полиморфизъм в действие

```cpp
class Circle : public Shape
{
public:
    explicit Circle(double r) : r_(r) {}
    double area() const override
    { return numbers::pi * r_ * r_; }
    string name() const override { return "circle"; }
private:
    double r_;
};
int main()
{
    vector<unique_ptr<Shape>> shapes;
    shapes.push_back(make_unique<Square>(3));
    shapes.push_back(make_unique<Circle>(1));
    for (const auto& s : shapes)
        cout << s->name() << ": " << s->area() << endl;
}
```

**Изход:**

```text
square: 9
circle: 3.14159
```

{% hint style="info" %}
**Определение.** **Полиморфизъм**: един и същ запис извършва различно действие според типа на обекта.
{% endhint %}

* Цикълът не знае какви фигури обработва
* Нов вид фигура се добавя, **без** да се променя цикълът

{% hint style="info" %}
**Пример.** Бутони в графичен интерфейс, герои в игра, формати на файлове, начини на плащане.
{% endhint %}

{% hint style="warning" %}
**Въпрос.** Как би изглеждал цикълът без виртуални функции?
{% endhint %}

### Наследяване или композиция?

|   | Наследяване | Композиция |
| --- | --- | --- |
| Връзка | „е вид“ (is-a) | „има“ (has-a) |
| Пример | Кръгът е вид фигура | Колата **има** двигател |
| Зависимост | силна: промяна в родителя засяга всички | слаба: частта може да се смени |
| Кога | нужен е полиморфизъм | преизползване на функционалност |

{% hint style="warning" %}
**Въпрос.** „Окръжността наследява точка, защото има център“ – вярно ли е, че окръжността **е вид** точка?
{% endhint %}

### Предефиниране на оператори

```cpp
class Rational
{
public:
    Rational(int n, int d)
    {
        if (d == 0) throw invalid_argument("zero");
        if (d < 0) { n = -n; d = -d; }
        int g = gcd(n, d);
        num_ = n / g;  den_ = d / g;
    }
    friend Rational operator+(const Rational& a,
                              const Rational& b)
    {
        return Rational(a.num_ * b.den_ + b.num_ * a.den_,
                        a.den_ * b.den_);
    }
    friend ostream& operator<<(ostream& o, const Rational& r)
    { return o << r.num_ << "/" << r.den_; }
private:
    int num_, den_;
};
```

{% code title="Задача: сума на рационални числа" %}
```cpp
Rational a(1, 2), b(1, 3);
cout << a << " + " << b
     << " = " << a + b;
```
{% endcode %}

**Изход:**

```text
1/2 + 1/3 = 5/6
```

* Собственият тип се ползва като вграден
* `std::gcd` е от `<numeric>` (C++17)
* Инвариант: знаменателят е положителен, а дробта – съкратена

{% hint style="success" %}
**Добра практика.** Предефинирайте оператор само когато смисълът му е очевиден.
{% endhint %}

friend функцията има достъп до частните членове на класа, без да е негов метод.

### Не изпадайте в паника!

* Тези възможности на C++ решават проблеми на **големи** програми
* Не всяка задача изисква клас, а не всеки клас – наследяване
* Започнете с прости функции и структури; въведете клас, когато се появи правило, което трябва да се пази

{% hint style="info" %}
**Връзка.** „Не изпадайте в паника!“ е надписът върху корицата на „Пътеводител на галактическия стопаджия“ от Дъглас Адамс.
{% endhint %}

* **Капсулиране** – Обектът пази своите правила
* **Абстракция** – Клиентът вижда какво, а не как
* **Наследяване** – Общото се описва веднъж
* **Полиморфизъм** – Еднакъв запис, различно поведение

## Практика

### Задача: разстояние между две точки

{% columns %}
{% column width="50%" %}
d = √((x₂ − x₁)² + (y₂ − y₁)²)

* Теоремата на Питагор върху разликите по координати
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l11-18-1.png" alt="Разстоянието между точки A и B е хипотенуза на правоъгълен триъгълник"><figcaption><p>Разстоянието между точки A и B е хипотенуза на правоъгълен триъгълник</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

```cpp
class Point
{
public:
    Point(double x, double y) : x_(x), y_(y) {}
    double x() const { return x_; }
    double y() const { return y_; }
    double distanceTo(const Point& p) const
    {
        return hypot(p.x_ - x_, p.y_ - y_);
    }
private:
    double x_, y_;
};
int main()
{
    Point a(1, 1), b(4, 5);
    cout << "Distance = " << a.distanceTo(b) << endl;
}
```

**Изход:**

```text
Distance = 5
```

### Задача: емулатор на микропроцесор

| Код | Команда | Описание |
| --- | --- | --- |
| `0001` | `MOV R, n` | Зарежда числото n в регистър R |
| `0010` | `CPY R, S` | Копира съдържанието на регистър S в регистър R |
| `0011` | `SUB R, S` | Изважда съдържанието на S от R |
| `0100` | `ADD R, S` | Добавя съдържанието на S към R |
| `0101` | `PRN R` | Отпечатва съдържанието на R |

* Всяка инструкция е от 12 бита: 4 бита **команда**, 4 бита **регистър**, 4 бита **регистър или число**
* Номера на регистрите: 1010 = A, 1011 = B, 1100 = C, 1101 = D, 1110 = E, 1111 = F
* При команда 0101 последните 4 бита са 0000
* Пример: `000110100101` → 0001 1010 0101 → `MOV A, 5`

### Задача: емулатор на микропроцесор – продължение

```cpp
class Cpu
{
public:
    void run(const string& code)
    {
        if (code.size() != 12) return;
        int op = bits(code, 0), r = bits(code, 4);
        int v = bits(code, 8);
        switch (op)
        {
            case 1: reg_[r] = v;         break;
            case 2: reg_[r] = reg_[v];   break;
            case 3: reg_[r] -= reg_[v];  break;
            case 4: reg_[r] += reg_[v];  break;
            case 5: cout << reg_[r] << endl; break;
        }
    }
private:
    static int bits(const string& s, int from)
    { return stoi(s.substr(from, 4), nullptr, 2); }
    array<int, 16> reg_{};
};
```

| Вход | Команда | Резултат |
| --- | --- | --- |
| `000110100101` | `MOV A, 5` | A = 5 |
| `000111000111` | `MOV C, 7` | C = 7 |
| `001110101100` | `SUB A, C` | A = −2 |
| `000111010011` | `MOV D, 3` | D = 3 |
| `010010101101` | `ADD A, D` | A = 1 |
| `001011011100` | `CPY D, C` | D = 7 |
| `010110100000` | `PRN A` | 1 |
| `010111000000` | `PRN C` | 7 |
| `010111010000` | `PRN D` | 7 |

За четене от файл: ifstream file("micro\_binary.txt"); while (file >> line) cpu.run(line); Преобразуването от двоичен низ с stoi(..., nullptr, 2) замества ръчната функция с pow.

### Задача: големи цели числа

```cpp
class BigInt
{
public:
    explicit BigInt(const string& s) : d_(s) {}
    friend BigInt operator+(const BigInt& a, const BigInt& b)
    {
        string r;
        int i = int(a.d_.size()) - 1, carry = 0;
        int j = int(b.d_.size()) - 1;
        while (i >= 0 || j >= 0 || carry > 0)
        {
            int s = carry;
            if (i >= 0) s += a.d_[i--] - '0';
            if (j >= 0) s += b.d_[j--] - '0';
            r.push_back(char('0' + s % 10));
            carry = s / 10;
        }
        return BigInt(string(r.rbegin(), r.rend()));
    }
    const string& str() const { return d_; }
private:
    string d_;
};
```

* Събиране „на ръка“: отдясно наляво, цифра по цифра, с **пренос**
* Дължината на числата е ограничена само от паметта

{% code title="Проверка с пренос през всички цифри" %}
```text
  99999999999999999999
+                    1
----------------------
 100000000000000000000
```
{% endcode %}

{% hint style="warning" %}
**Въпрос.** Какво ще се случи при вход `"12a"`? Къде трябва да е проверката?
{% endhint %}

{% hint style="info" %}
**Приложение.** Криптографията (RSA) работи с числа от над 600 десетични цифри.
{% endhint %}

RSA-2048 използва модул от 617 десетични цифри. Проверката за валиден вход е за самостоятелна работа: конструкторът трябва да приема само цифри.

### Задача: студенти

{% code title="Наследник" %}
```cpp
class Student : public Person
{
public:
    Student(string n, int fn, vector<double> g)
      : Person(std::move(n)), fn_(fn), g_(std::move(g)) {}
    double average() const
    {
        double sum = 0;
        for (double x : g_) sum += x;
        return g_.empty() ? 0 : sum / g_.size();
    }
    void print() const override
    { Person::print(); cout << " " << fn_ << " " << average(); }
private:
    int fn_;
    vector<double> g_;
};
```
{% endcode %}

{% hint style="danger" %}
**Защита на личните данни.** ЕГН е лични данни. Ползваме факултетен номер: събират се само нужните данни (GDPR).
{% endhint %}

{% code title="Родител" %}
```cpp
class Person
{
public:
    explicit Person(string n)
        : name_(std::move(n)) {}
    virtual ~Person() = default;
    virtual void print() const
    { cout << name_; }
private:
    string name_;
};
```
{% endcode %}

```cpp
Student s("Ivan Ivanov", 102,
          {5, 6, 5.5});
s.print();
```

**Изход:**

```text
Ivan Ivanov 102 5.5
```

### Задача: окръжност чрез композиция

```cpp
class Circle
{
public:
    Circle(Point center, double r)
        : center_(center), r_(r)
    {
        if (r <= 0)
            throw invalid_argument("radius");
    }
    double area() const
    { return numbers::pi * r_ * r_; }

    bool contains(const Point& p) const
    { return center_.distanceTo(p) <= r_; }

private:
    Point center_;       // окръжността ИМА център
    double r_;
};
```

```cpp
Circle c(Point(0, 0), 5);
cout << c.area() << endl;
cout << c.contains(Point(3, 4))
     << c.contains(Point(4, 4));
```

**Изход:**

```text
78.5398
10
```

* Преизползва се класът `Point`, без да се твърди, че окръжността е точка
* Конструкторът не допуска невалиден радиус

{% hint style="info" %}
**Връзка.** Аналогично се решава „Имат ли две окръжности общи точки?“ (упражнения 16 и 17).
{% endhint %}

## Упражнения

### Надградете предишни упражнения

| № | Упражнение | Какво да промените? |
| :---: | --- | --- |
| 10, 11 | Квадратно уравнение | Клас `Quadratic` с метод, който връща корените |
| 12 | Персонални финанси | Клас `Deposit` със сума и лихвен процент |
| 15 | Лице и периметър на фигура | Йерархия `Shape` вместо проверки с `if` |
| 16, 17 | Две окръжности | Клас `Circle` с метод `intersects(const Circle&)` |
| 47–50 | Действия с матрици | Клас `Matrix` с оператори `+` и `*` |

{% hint style="warning" %}
**Въпрос.** Кое от упражненията печели най-малко от класове и защо?
{% endhint %}

Няма единствен отговор; обсъдете цената на допълнителния код спрямо ползата.

## Проверка на знанията

### Контролни въпроси

1. Каква е разликата между клас и обект?
2. Защо член данните обикновено са `private`?
3. В какъв ред се изпълняват конструкторите и деструкторите в йерархия?
4. Какво променя думата `virtual`?
5. Каква е разликата между претоварване и припокриване?
6. Кога композицията е по-добра от наследяване?

<details>

<summary>Отговори</summary>

1. Класът е тип (описание), обектът – конкретен екземпляр в паметта.
2. За да може класът да пази своите инварианти.
3. Конструктори: родител, наследник; деструктори – обратно.
4. Методът се избира по действителния тип на обекта по време на изпълнение.
5. Претоварване: едно име с различни параметри; припокриване: същата сигнатура в наследник.
6. Когато връзката е „има“, а не „е вид“.

</details>

### Самостоятелна работа и дискусия

**Задачи за самостоятелна работа**

* Добавете към `Rational` операторите `-`, `*`, `/` и `==`.
* Добавете `Triangle` към фигурите, без да променяте цикъла за извеждане.
* Клас `Matrix` с проверка на размерностите при умножение.
* Разширете емулатора с команди за умножение и за условен преход; какво трябва да се промени във формата?

**Въпроси за дискусия**

* Кога един клас е станал твърде голям?
* Ако всичко може да се напише без класове, защо повечето големи системи ги използват?

## Обобщение

* **Клас** – Данни, поведение и правила на едно място.
* **Живот на обекта** – Конструкторът създава валидно състояние, деструкторът освобождава ресурсите.
* **Йерархия** – Публично наследяване за „е вид“, композиция за „има“.
* **Полиморфизъм** – `virtual`, `override` и виртуален деструктор.

{% hint style="info" %}
**Следва.** Лекция 12 – класове, които управляват динамични структури.
{% endhint %}

## Използвана литература

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. Stroustrup, B., Sutter, H. (ред.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
3. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
4. Stroustrup, B. The C++ Programming Language, 4th ed. Addison-Wesley, 2013.
5. Lippman, S., Lajoie, J., Moo, B. C++ Primer, 5th ed. Addison-Wesley, 2012.
6. Deitel, P., Deitel, H. C++ How to Program, 10th ed. Pearson, 2017.
7. Stroustrup, B. A history of C++: 1979–1991. History of Programming Languages II, ACM, 1996, 699–769. https://doi.org/10.1145/234286.1057836
