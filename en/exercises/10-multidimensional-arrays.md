---
description: Exercises 46–50
---

# Multidimensional Arrays

The theory for these exercises is in [chapter 8](../lectures/08-multidimensional-arrays-and-strings.md). Try on your own first: the problem statement and the example are enough, and the solution is hidden below them.

## 46. Sorting a 3 x 3 matrix <a href="#upr-46" id="upr-46"></a>

**Input:** 9 numbers, entered row by row.

**Output:** the matrix with its elements in ascending order, row by row.

**Sample run**:

```text
9 8 7
6 5 4
3 2 1
1	2	3
4	5	6
7	8	9
```

<details>

<summary>Solution</summary>

{% code title="46_bubble_sort_v2.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Input
    int a[3][3];
    for (int i = 0; i < 3; i++) 
        for (int j = 0; j < 3; j++) 
            cin >> a[i][j];
    // For every position [i][j]...
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            // ...go through all the elements [k][l]
            for (int k = 0; k < 3; k++)
                for (int l = 0; l < 3; l++)
                    // Swap when they are in the wrong order. The condition looks reversed,
                    // but after going through all the pairs the order is ascending
                    if(a[i][j] < a[k][l])
                    {
                        // Swap using an auxiliary variable
                        int temp = a[i][j];
                        a[i][j] = a[k][l];
                        a[k][l] = temp;
                     }
    // Output; \t aligns the columns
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

## 47. Multiplying a matrix by a number <a href="#upr-47" id="upr-47"></a>

**Input:** a 3 x 3 matrix and a number n.

**Output:** the matrix in which every element is multiplied by n.

**Sample run**:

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

<summary>Solution</summary>

{% code title="47_matrix_number.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // The number to multiply by
    int n;

    // Input: the outer loop is over the rows, the inner one over the columns
    int matrix[3][3];
    cout << "Enter matrix values: " << endl;
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> matrix[i][j];

    // Read the multiplier
    cout << "n=" << endl;
    cin >> n;

    // Multiply and print
    for (int i = 0; i < 3; i++)
    {
        for (int j = 0; j < 3; j++)
        {
            // Short for matrix[i][j] = matrix[i][j] * n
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

## 48. Sum of two matrices <a href="#upr-48" id="upr-48"></a>

**Input:** two 3 x 3 matrices.

**Output:** a matrix whose elements are the sums of the corresponding elements.

**Sample run**:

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

<summary>Solution</summary>

{% code title="48_sum_of_matrix.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // Input: first matrix a, then matrix b
    int a[3][3], b[3][3];
    cout << "Enter matrix values: " << endl;
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> a[i][j];
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> b[i][j];
        
    // Add the elements in the same positions and print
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

## 49. Hadamard (element-wise) product of matrices <a href="#upr-49" id="upr-49"></a>

**Input:** two 3 x 3 matrices.

**Output:** a matrix whose elements are the products of the corresponding elements.

**Remark:** the ordinary matrix product is in exercise 50.

**Sample run**:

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

<summary>Solution</summary>

{% code title="49_adamar.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
// Instead of the whole std namespace we include only the names we need
using std::cout;
using std::cin;
int main()
{
    // Input: first matrix a, then matrix b
    int a[3][3], b[3][3];
    cout << "Enter matrix values:\n";
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> a[i][j];
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> b[i][j];
        
    // Multiply the elements in the same positions and print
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

## 50. Matrix product <a href="#upr-50" id="upr-50"></a>

**Input:** two 3 x 3 matrices.

**Output:** the matrix c = a \* b.

**Sample run**:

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

<summary>Solution</summary>

{% code title="50_matrix_multiplication.cpp" lineNumbers="true" %}
```cpp
#include <iostream>
using namespace std;
int main()
{
    // c starts from zeros because we accumulate sums in it
    int a[3][3], b[3][3], c[3][3] = {0};
    cout << "Enter matrix values: " << endl;

    // Read matrix a
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> a[i][j];

    // Read matrix b
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++) 
            cin >> b[i][j];

    // The element c[i][j] is the sum of the products of row i of a
    // and column j of b
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            for (int k = 0; k < 3; k++)
                c[i][j] += a[i][k] * b[k][j];

    // Print the result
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
