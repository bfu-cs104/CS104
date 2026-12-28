---
description: >-
  A file keeps the data after the program ends. We read and write it with the familiar input and output operators.
layout:
  width: wide
---

# Working with Files

## Learning Objectives

* Write data to a file and read it back
* Handle input and output errors

After this chapter, the reader:

* lists the stream classes and the opening modes
* writes and reads a text file
* processes CSV data line by line
* detects errors: missing file, corrupted data
* chooses between a text and a binary format
* creates a program that preserves its state

{% hint style="info" %}
**Prerequisites.** Lectures 5, 7 and 8 – loops, vectors and strings.
{% endhint %}

## File Streams

### Why files?

<figure><img src="../assets/l09-03-1.png" alt="The program reads from the keyboard or a file and writes to the screen or to a file"><figcaption><p>The program reads from the keyboard or a file and writes to the screen or to a file</p></figcaption></figure>

* Variables disappear when the program ends, but the file remains: preserving data is called **persistence**
* A file is processed as a **stream** – with the same `<<` and `>>` known from `cout` and `cin`

### Classes for working with files

| Class | Purpose | Default mode |
| --- | --- | --- |
| `ofstream` | Writing to a file (output file stream) | `ios::out`: creates the file or **erases** the old content |
| `ifstream` | Reading from a file (input file stream) | `ios::in`: the file must exist |
| `fstream` | Reading and writing | `ios::in \| ios::out`: the file must exist |

{% code title="Required libraries" %}
```cpp
#include <fstream>      // one library for all three classes
#include <string>       // for std::string and getline
```
{% endcode %}

### Opening modes

| Mode | Description |
| --- | --- |
| `ios::in` | Opens for reading |
| `ios::out` | Opens for writing |
| `ios::app` | Every write goes to the end of the file |
| `ios::trunc` | Erases the existing content |
| `ios::ate` | Opens and moves to the end; the position can be changed |
| `ios::binary` | Binary mode – no conversion of new lines |
| `ios::noreplace` | Fails if the file already exists (C++23) |

{% code title="Appending to the end of a file" %}
```cpp
ofstream log("log.txt", ios::app);
log << "Program started\n";
```
{% endcode %}

* The modes are combined with `|`

{% hint style="danger" %}
**Warning.** `ofstream f("data.txt");` erases the existing data as soon as it is opened. For appending, `ios::app` is mandatory.
{% endhint %}

## Writing and Reading

### Writing to a file

```cpp
#include <iostream>
#include <fstream>
using namespace std;

int main()
{
    ofstream file("readme.txt");
    if (!file)
    {
        cerr << "Unable to open file." << endl;
        return 1;
    }
    file << "This is a line.\n";
    file << "This is another line.\n";
    cout << "Done" << endl;
    return 0;
}                // the file is closed automatically
```

**Output:**

```text
Done
```

1. Opening: an object of type `ofstream` is created
2. Checking: `if (!file)` detects a failure
3. Writing: with `<<`, as with `cout`
4. Closing: automatically at the end of the block

{% hint style="success" %}
**Good practice.** Error messages are printed to `cerr`, and `return 1` tells the operating system that there is a problem.
{% endhint %}

### Closing a file

* When writing, the data is first collected in a **buffer** in memory
* `close()` writes the buffer and releases the file for other programs
* The destructor of the stream does the same automatically – the **RAII** principle, which we will examine in Lectures 10 and 11

{% hint style="info" %}
**RAII.** A resource is acquired when the object is created and released when it is destroyed, even if an error occurs.
{% endhint %}

```cpp
{
    ofstream out("a.txt");
    out << 42;
}                       // closed automatically
ifstream in("a.txt");
int x = 0;
in >> x;
in.close();             // explicit closing
cout << x << endl;
```

**Output:**

```text
42
```

{% hint style="info" %}
**When to write close().** If the same file will be opened again in the same block, or if you need to check whether writing succeeded.
{% endhint %}

### Reading line by line

```cpp
#include <iostream>
#include <fstream>
#include <string>
using namespace std;

int main()
{
    ifstream file("readme.txt");
    if (!file)
    {
        cerr << "Unable to open file.\n";
        return 1;
    }
    string line;
    int n = 0;
    while (getline(file, line))
        cout << ++n << ": " << line << endl;
}
```

**Output:**

```text
1: This is a line.
2: This is another line.
```

* `getline` returns the stream, which is “true” as long as reading succeeds

{% hint style="danger" %}
**Warning.** Do not use `while (!file.eof())`. The end is detected only **after** an unsuccessful read, and the last line is processed twice.
{% endhint %}

The program was tested together with the program for writing.

### Reading numbers

```cpp
ofstream("numbers.txt") << "12 7 25\n3 18\n";

ifstream in("numbers.txt");
vector<int> v;
int x = 0;
while (in >> x)
    v.push_back(x);

if (!in.eof())
    cerr << "Bad data in file\n";

cout << v.size() << " numbers, sum = "
     << accumulate(v.begin(), v.end(), 0);
```

**Output:**

```text
5 numbers, sum = 65
```

* `in >> x` skips spaces and new lines
* The loop stops at the end of the file **or** at invalid data
* After the loop, `eof()` shows which of the two reasons applies

| Check | Means |
| --- | --- |
| `file.is_open()` | the file is open |
| `if (file)` | no error so far |
| `file.eof()` | the end has been reached |
| `file.fail()` | the last operation was unsuccessful |

## Structured Data

### CSV: a table in a text file

```cpp
struct Student { string name; int points = 0; };

vector<Student> load(istream& in)
{
    vector<Student> r;
    string line;
    getline(in, line);              // header row
    while (getline(in, line))
    {
        stringstream ss(line);
        Student s;
        string pts;
        if (getline(ss, s.name, ',') && getline(ss, pts))
        {
            s.points = stoi(pts);
            r.push_back(s);
        }
    }
    return r;
}
```

{% code title="students.csv" %}
```text
name,points
Ana,85
Boris,62
```
{% endcode %}

* Every line is a record, and a comma separates the fields
* `stringstream` allows a string to be read as a stream
* The parameter `istream&` accepts a file, the keyboard or a test string

{% hint style="danger" %}
**Warning.** This simple version does not handle commas inside quotes. For real data and for formats such as JSON, ready-made libraries are used.
{% endhint %}

### When something goes wrong

{% code title="Exceptions: try / catch" %}
```cpp
int parsePoints(const string& text)
{
    try
    {
        int p = stoi(text);
        if (p < 0 || p > 100) return -1;
        return p;
    }
    catch (const exception&)     // not a number
    {
        return -1;
    }
}
```
{% endcode %}

| Possible problem | Reaction |
| --- | --- |
| The file is missing | A message and exit, or default values |
| No write permission | Check after opening |
| Corrupted line | Skip it and record it in a log |
| The disk is full | Check after writing |

{% hint style="success" %}
**Modern alternative.** `std::expected<int, string>` (C++23) returns either a result or a description of the error, without a special value such as −1.
{% endhint %}

### Text and binary files

|   | Text | Binary |
| --- | --- | --- |
| Content | readable characters | bytes as in memory |
| Human-readable | yes | no |
| Size and speed | larger, slower | smaller, faster |
| Portability | high | depends on the types and the byte order |
| Examples | .txt .csv .json .cpp | .png .mp3 .exe .zip |

{% code title="4 bytes instead of 9 characters" %}
```cpp
int32_t a = 123456789, b = 0;
{
    ofstream f("n.bin", ios::binary);
    f.write(reinterpret_cast<char*>(&a), sizeof a);
}
ifstream f("n.bin", ios::binary);
f.read(reinterpret_cast<char*>(&b), sizeof b);
cout << b << " " << filesystem::file_size("n.bin");
```
{% endcode %}

**Output:**

```text
123456789 4
```

{% hint style="success" %}
**Good practice.** Start with a text format: it is easy to check and is tracked well by Git.
{% endhint %}

### The filesystem library

```cpp
#include <filesystem>
#include <fstream>
#include <iostream>
namespace fs = std::filesystem;

int main()
{
    fs::create_directories("data/2026");
    std::ofstream(fs::path("data") / "a.txt") << "abc";

    for (const auto& e : fs::directory_iterator("data"))
        if (e.is_regular_file())
            std::cout << e.path().filename() << " "
                      << e.file_size() << "\n";

    std::cout << fs::exists("data/b.txt") << "\n";
}
```

**Output:**

```text
"a.txt" 3
0
```

* Since C++17: folders, paths, sizes, copying, deleting
* The `/` operator composes a path regardless of the operating system
* It works the same way on Windows, Linux and macOS

{% hint style="danger" %}
**Security.** A file name entered by a user may contain `../` and leave the permitted folder (CWE-22, 7th place in the CWE Top 25 for 2026). Accept only names from an allowed list.
{% endhint %}

### Case study: the best score in a game

{% columns %}
{% column width="50%" %}
* The game must remember the record between runs
* On the first run the file does not exist yet
* It is written only if there is a new record
{% endcolumn %}

{% column width="50%" %}
<figure><img src="../assets/l09-14-1.png" alt="Flowchart: writing only when there is a new record"><figcaption><p>Flowchart: writing only when there is a new record</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

```cpp
int loadBest()
{
    ifstream f("best.txt");
    int best = 0;
    f >> best;     // stays 0 if the file is missing
    return best;
}
void saveBest(int s) { ofstream("best.txt") << s; }
int main()
{
    for (int score : {120, 90, 150})
    {
        if (score <= loadBest()) continue;
        saveBest(score);
        cout << "New record: " << score << endl;
    }
}
```

**Output:**

```text
New record: 120
New record: 150
```

## Exercises

### Extend earlier exercises

| No. | Exercise | What should you change? |
| :---: | --- | --- |
| 05 | Pocket money | Read the number of coins from a file instead of the keyboard |
| 39 | The first n Fibonacci numbers | Write the sequence to a file, one number per line |
| 45 | Sorting an array | Read the numbers from `input.txt` and write them sorted to `output.txt` |
| 50 | Matrix product | Read the two matrices from a file, preceded by their dimensions |

{% hint style="warning" %}
**Question.** What check is needed before reading starts?
{% endhint %}

<details>

<summary>Answer</summary>

Whether the file was opened successfully, and after reading – whether the data is sufficient and valid.

</details>

## Knowledge Check

### Review Questions

1. Which library contains `ofstream` and `ifstream`?
2. What happens to an existing file with `ofstream f("a.txt");`?
3. Why is `while (!file.eof())` the wrong approach?
4. When is the file closed if we do not call `close()`?
5. When would you choose a binary format?
6. How do you add a line without erasing the old content?

<details>

<summary>Answers</summary>

1. \<fstream>.
2. Its content is erased.
3. eof becomes true after an unsuccessful read – the last line is processed twice.
4. When the object is destroyed at the end of the block.
5. For large volumes and when speed is needed – images, sound, scientific data.
6. With the ios::app mode.

</details>

### Independent Work and Discussion

**Independent work**

* Count the lines, words and characters in a text file.
* Read a matrix from a file and write the transposed matrix to another file.
* A report from `students.csv`: the average number of points and a list of those who failed.
* Add a log with date and time to a program of your choice.

**Discussion questions**

* What personal data must not be stored in a plain text file?
* When is a file no longer enough and a database needed?

## Summary

* **Streams** – `ofstream`, `ifstream`, `fstream` from `<fstream>`.
* **Checking** – After opening and after reading; never `while (!eof())`.
* **Formats** – Text and CSV for exchange, binary for speed.
* **Modern** – Automatic closing, `std::filesystem`, checking of paths.

{% hint style="info" %}
**Next.** Lecture 10 – pointers and dynamic memory.
{% endhint %}

## References

1. ISO/IEC 14882:2024. Programming languages – C++ (C++23). ISO, 2024.
2. Stroustrup, B., Sutter, H. (eds.). C++ Core Guidelines. https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines
3. cppreference.com. C++ reference. https://en.cppreference.com/w/cpp
4. MITRE. 2026 CWE Top 25 Most Dangerous Software Weaknesses. https://cwe.mitre.org/top25/
5. Lippman, S., Lajoie, J., Moo, B. C++ Primer, 5th ed. Addison-Wesley, 2012.
