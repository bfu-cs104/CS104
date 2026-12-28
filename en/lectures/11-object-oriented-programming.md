---
description: >-
  A class combines data with the actions on it. From one class we create many objects.
layout:
  width: wide
---

# Object-Oriented Programming

## Learning Objectives

* Model phenomena with classes and objects
* Master encapsulation, inheritance and polymorphism
* Solve complete problems with an object-oriented approach

After this chapter, the reader:

* explains the difference between a class and an object
* creates a class with private data, a constructor and a public interface
* overloads operators for a user-defined type
* traces the order of constructors and destructors
* chooses between inheritance and composition
* designs a hierarchy with virtual functions

{% hint style="info" %}
**Prerequisites.** Lectures 6 and 10 – functions, references, pointers and RAII.
{% endhint %}

## Classes and Objects

### From variables to objects

{% code title="Scattered data" %}
```cpp
string name1, name2;
double grade1, grade2;
// ...
print(name1,
      grade2); // mistake
```
{% endcode %}

{% code title="Structure: the data is together" %}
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

**Output:**

```text
Ana 5.5
```

{% code title="Class: data + behaviour + protection" %}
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
**struct and class.** The only language difference: in a `struct` the members are public by default, and in a `class` – private. By convention, `struct` is used for simple data, and `class` – when there are rules that must be kept.
{% endhint %}

### Class and object

{% hint style="info" %}
**Definition.** A class is a type defined by the programmer that combines data (**data members**) and functions (**member functions**, methods).
{% endhint %}

{% hint style="info" %}
**Definition.** An object is an **instance** of a class. Every object has its own data members, while the code of the methods is shared.
{% endhint %}

* The data describes the **state**, and the methods – the **behaviour**
* The class is the blueprint, and the objects are the houses built from it

<figure><img src="../assets/l11-04-1.png" alt="UML diagram of the class Point and two objects A and B"><figcaption><p>UML diagram of the class Point and two objects A and B</p></figcaption></figure>

### Encapsulation

{% hint style="info" %}
**Definition.** Encapsulation combines data with the methods that process it and hides the internal representation from the rest of the program.
{% endhint %}

* The object itself keeps its rules (**invariants**)
* The internal representation can be replaced without changing the code that uses the class
* Errors are looked for in one place – in the methods of the class

{% code title="An invalid state is impossible" %}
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

**Output:**

```text
below 0 K
```

### Access specifiers

| Specifier | From the class itself | From a derived class | From outside | Use |
| --- | :---: | :---: | :---: | --- |
| `public` | yes | yes | yes | The interface of the class |
| `protected` | yes | yes | no | Members needed by derived classes |
| `private` | yes | no | no | Data and helper functions |

* They apply from their position to the next specifier and end with a colon
* They can be repeated, but by convention each appears once, `public` first
* Data members are `private`, and the methods intended for clients are `public`
* A class with one `get` and one `set` for every field is not encapsulated: it only complicates a `struct`

### Coding conventions

| Element | Convention in the course | Example |
| --- | --- | --- |
| Class, structure | PascalCase | `BankAccount` |
| Method, function, variable | camelCase | `addPoints`, `totalSum` |
| Private field | camelCase with a trailing underscore | `balance_` |
| Constant | capital letters | `MAX_SIZE` |
| Method that does not change the object | marked with `const` | `double area() const;` |

{% hint style="success" %}
**Good practice.** What matters is not the particular style but **consistency** throughout the project. Most companies have a written document with rules, and tools such as `clang-format` apply them automatically.
{% endhint %}

## Lifetime of an Object

### Constructor

{% hint style="info" %}
**Definition.** A constructor is a special method with the name of the class and without a result type. It is executed when an object is created and brings it to a **valid** initial state.
{% endhint %}

* **Default**: without arguments; the compiler creates it only if there is no other constructor
* **Overloaded** constructors: one name, different parameters
* The fields are initialised in a **list** after the colon, before the body

{% hint style="success" %}
**Good practice.** `explicit` forbids the implicit conversion of a single argument into an object.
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

**Output:**

```text
(0, 0)
(3, 4)
(5, 6)
```

### Destructor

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
    }                    // end of the inner block
    cout << "| ";
}
```

**Output:**

```text
+A +B +C -C -B | -A
```

{% hint style="info" %}
**Definition.** The destructor `~ClassName()` is executed immediately before the object is destroyed and releases the resources it has acquired.
{% endhint %}

* Objects are destroyed in the **reverse** order of their creation
* The destructor is the heart of RAII: files, memory, network connections

{% hint style="success" %}
**Good practice.** **Rule of zero**: if the fields are `string`, `vector` or `unique_ptr`, no destructor or copy operations are written.
{% endhint %}

### Interface and implementation

{% code title="circle.h – interface" %}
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

{% code title="circle.cpp – implementation" %}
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

* Clients of the class see only the `.h` file; a change in the `.cpp` requires no change in their code
* The `::` operator shows which class a method belongs to
* **Inline** function: a method whose body is in the class, such as `radius()`. `inline` allows the definition to be present in several files; whether to actually inline it is decided by the compiler

The modern meaning of inline concerns the one-definition rule (ODR); optimisation is the compiler's decision.

## Inheritance and Polymorphism

### Inheritance

{% hint style="info" %}
**Definition.** Inheritance creates a new class (**derived**, child) on top of an existing one (**base**, parent). The derived class receives the members of the parent and adds its own.
{% endhint %}

{% columns %}
{% column width="50%" %}
```cpp
class Person { /* ... */ };
class Student : public Person { /* ... */ };
```

* “I can do these things because my parent can”
* Public inheritance means **“is a kind of”**: a student is a kind of person

{% hint style="danger" %}
**Warning.** `class Student : Person` without `public` is **private** inheritance and the “is a” relationship is lost.
{% endhint %}
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l11-11-1.png" alt="UML: Student and Teacher inherit from Person"><figcaption><p>UML: Student and Teacher inherit from Person</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

### Constructors in a hierarchy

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
        : Person(std::move(n)), fn(f)   // the parent comes first
    { cout << "Student "; }
    ~Student() { cout << "~Student "; }
    int fn;
};
int main() { Student s("Ana", 102); cout << "| "; }
```

**Output:**

```text
Person Student | ~Student ~Person
```

* The constructor of the **parent** is executed before the body of the derived class's constructor
* The arguments are passed in the initialisation list – **chaining** of constructors
* The destructors are executed in reverse order

{% hint style="info" %}
**Protecting data in a hierarchy.** The `private` fields of the parent exist in the derived class but are not directly accessible. `protected` opens them to the whole hierarchy; it is better for the data to stay `private` and for the parent to provide methods.
{% endhint %}

### Overriding and virtual functions

```cpp
class Shape
{
public:
    virtual ~Shape() = default;
    virtual double area() const = 0;   // pure virtual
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
**Definition.** **Overriding**: the derived class provides its own implementation of a virtual method of the parent.
{% endhint %}

* `virtual` – the method is chosen according to the **actual** type of the object
* `override` – the compiler checks that we really are overriding
* `= 0` makes the class **abstract**: no objects of it can be created

{% hint style="danger" %}
**Warning.** A base class with virtual functions must have a **virtual destructor**. Otherwise deleting through a pointer to the parent is undefined behaviour.
{% endhint %}

### Polymorphism in action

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

**Output:**

```text
square: 9
circle: 3.14159
```

{% hint style="info" %}
**Definition.** **Polymorphism**: the same code performs a different action depending on the type of the object.
{% endhint %}

* The loop does not know what shapes it is processing
* A new kind of shape is added **without** changing the loop

{% hint style="info" %}
**Example.** Buttons in a graphical interface, characters in a game, file formats, payment methods.
{% endhint %}

{% hint style="warning" %}
**Question.** What would the loop look like without virtual functions?
{% endhint %}

### Inheritance or composition?

|   | Inheritance | Composition |
| --- | --- | --- |
| Relationship | “is a” | “has a” |
| Example | A circle is a kind of shape | A car **has** an engine |
| Dependency | strong: a change in the parent affects everyone | weak: the part can be replaced |
| When | polymorphism is needed | reusing functionality |

{% hint style="warning" %}
**Question.** “A circle inherits from a point because it has a centre” – is it true that a circle **is a kind of** point?
{% endhint %}

### Operator overloading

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

{% code title="Problem: sum of rational numbers" %}
```cpp
Rational a(1, 2), b(1, 3);
cout << a << " + " << b
     << " = " << a + b;
```
{% endcode %}

**Output:**

```text
1/2 + 1/3 = 5/6
```

* The user-defined type is used like a built-in one
* `std::gcd` is from `<numeric>` (C++17)
* Invariant: the denominator is positive and the fraction is reduced

{% hint style="success" %}
**Good practice.** Overload an operator only when its meaning is obvious.
{% endhint %}

A friend function has access to the private members of the class without being its method.

### Don't panic!

* These features of C++ solve the problems of **large** programs
* Not every problem requires a class, and not every class – inheritance
* Start with simple functions and structures; introduce a class when a rule appears that must be kept

{% hint style="info" %}
**Connection.** “Don't panic!” is the inscription on the cover of “The Hitchhiker's Guide to the Galaxy” by Douglas Adams.
{% endhint %}

* **Encapsulation** – The object keeps its own rules
* **Abstraction** – The client sees what, not how
* **Inheritance** – What is common is described once
* **Polymorphism** – The same code, different behaviour

## Practice

### Problem: distance between two points

{% columns %}
{% column width="50%" %}
d = √((x₂ − x₁)² + (y₂ − y₁)²)

* The Pythagorean theorem applied to the differences of the coordinates
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l11-18-1.png" alt="The distance between points A and B is the hypotenuse of a right triangle"><figcaption><p>The distance between points A and B is the hypotenuse of a right triangle</p></figcaption></figure>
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

**Output:**

```text
Distance = 5
```

### Problem: microprocessor emulator

| Code | Command | Description |
| --- | --- | --- |
| `0001` | `MOV R, n` | Loads the number n into register R |
| `0010` | `CPY R, S` | Copies the content of register S into register R |
| `0011` | `SUB R, S` | Subtracts the content of S from R |
| `0100` | `ADD R, S` | Adds the content of S to R |
| `0101` | `PRN R` | Prints the content of R |

* Every instruction has 12 bits: 4 bits **command**, 4 bits **register**, 4 bits **register or number**
* Register numbers: 1010 = A, 1011 = B, 1100 = C, 1101 = D, 1110 = E, 1111 = F
* For command 0101 the last 4 bits are 0000
* Example: `000110100101` → 0001 1010 0101 → `MOV A, 5`

### Problem: microprocessor emulator – continued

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

| Input | Command | Result |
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

To read from a file: ifstream file("micro\_binary.txt"); while (file >> line) cpu.run(line); The conversion from a binary string with stoi(..., nullptr, 2) replaces the hand-written function with pow.

### Problem: big integers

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

* Addition “by hand”: from right to left, digit by digit, with a **carry**
* The length of the numbers is limited only by the memory

{% code title="A test with a carry through all the digits" %}
```text
  99999999999999999999
+                    1
----------------------
 100000000000000000000
```
{% endcode %}

{% hint style="warning" %}
**Question.** What will happen with the input `"12a"`? Where should the check be?
{% endhint %}

{% hint style="info" %}
**Application.** Cryptography (RSA) works with numbers of more than 600 decimal digits.
{% endhint %}

RSA-2048 uses a modulus of 617 decimal digits. Validating the input is left for independent work: the constructor should accept only digits.

### Problem: students

{% code title="Derived class" %}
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
**Protecting personal data.** A national identification number (EGN in Bulgaria) is personal data. We use a faculty number instead: only the data that is needed is collected (GDPR).
{% endhint %}

{% code title="Parent class" %}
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

**Output:**

```text
Ivan Ivanov 102 5.5
```

### Problem: a circle through composition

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
    Point center_;       // the circle HAS a centre
    double r_;
};
```

```cpp
Circle c(Point(0, 0), 5);
cout << c.area() << endl;
cout << c.contains(Point(3, 4))
     << c.contains(Point(4, 4));
```

**Output:**

```text
78.5398
10
```

* The class `Point` is reused without claiming that a circle is a point
* The constructor does not allow an invalid radius

{% hint style="info" %}
**Connection.** “Do two circles have common points?” (exercises 16 and 17) is solved in a similar way.
{% endhint %}

## Exercises

### Extend earlier exercises

| No. | Exercise | What should you change? |
| :---: | --- | --- |
| 10, 11 | Quadratic equation | A class `Quadratic` with a method that returns the roots |
| 12 | Personal finances | A class `Deposit` with an amount and an interest rate |
| 15 | Area and perimeter of a shape | A `Shape` hierarchy instead of `if` checks |
| 16, 17 | Two circles | A class `Circle` with a method `intersects(const Circle&)` |
| 47–50 | Matrix operations | A class `Matrix` with the operators `+` and `*` |

{% hint style="warning" %}
**Question.** Which of the exercises benefits least from classes, and why?
{% endhint %}

There is no single answer; discuss the cost of the additional code against the benefit.

## Knowledge Check

### Review Questions

1. What is the difference between a class and an object?
2. Why are data members usually `private`?
3. In what order are constructors and destructors executed in a hierarchy?
4. What does the word `virtual` change?
5. What is the difference between overloading and overriding?
6. When is composition better than inheritance?

<details>

<summary>Answers</summary>

1. A class is a type (a description), an object – a concrete instance in memory.
2. So that the class can keep its invariants.
3. Constructors: parent, derived class; destructors – the reverse.
4. The method is chosen by the actual type of the object at run time.
5. Overloading: one name with different parameters; overriding: the same signature in a derived class.
6. When the relationship is “has a” rather than “is a”.

</details>

### Independent Work and Discussion

**Independent work**

* Add the operators `-`, `*`, `/` and `==` to `Rational`.
* Add `Triangle` to the shapes without changing the printing loop.
* A class `Matrix` that checks the dimensions when multiplying.
* Extend the emulator with commands for multiplication and conditional jump; what has to change in the format?

**Discussion questions**

* When has a class become too big?
* If everything can be written without classes, why do most large systems use them?

## Summary

* **Class** – Data, behaviour and rules in one place.
* **Lifetime of an object** – The constructor creates a valid state, the destructor releases the resources.
* **Hierarchy** – Public inheritance for “is a”, composition for “has a”.
* **Polymorphism** – `virtual`, `override` and a virtual destructor.

{% hint style="info" %}
**Next.** Lecture 12 – classes that manage dynamic structures.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
3. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
4. Stroustrup, B. The C++ Programming Language, 4th ed. Addison-Wesley, 2013.
5. Lippman, S., Lajoie, J., Moo, B. C++ Primer, 5th ed. Addison-Wesley, 2012.
6. Deitel, P., Deitel, H. C++ How to Program, 10th ed. Pearson, 2017.
7. Stroustrup, B. A history of C++: 1979–1991. History of Programming Languages II, ACM, 1996, 699–769. https://doi.org/10.1145/234286.1057836
