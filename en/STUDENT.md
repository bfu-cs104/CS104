---
description: Accepting an assignment, submitting and results in Classroom 50
---

# How to submit solutions

The CS104 problems are solved on GitHub through Classroom 50. For every assignment you receive your own private repository. Each time you submit, the programs are checked automatically.

## One-time setup

1. Create a free account at [github.com](https://github.com/signup) and send your username to the lecturer.
2. Accept the invitation to the course organisation. It arrives by e-mail and can also be seen at `https://github.com/bfu-cs104`.
3. Sign in to [classroom50.org](https://classroom50.org) with the **Sign in with GitHub** button.
4. Install Git and a C++ environment (Visual Studio, or Visual Studio Code with g++). See [chapter 1](lectures/01-source-control.md) and [chapter 2](lectures/02-first-steps.md).

## Working on an assignment

1. Open the assignment link you received from the lecturer and click **Accept assignment**.
2. Open the repository that was created, copy its address from the **Code** button and clone it:

   ```bash
   git clone REPOSITORY-ADDRESS
   ```

3. Read the problem statements in `README.md` and solve the problems in the prepared `.cpp` files. The files must stay in the root folder and their names must start with the same number.
4. Compile the program and test it with the examples from the problem statement.
5. Submit the solution:

   ```bash
   git add .
   git commit -m "Solve problems 1-3"
   git push
   ```

You can submit as many times as you like. The last submission is graded.

## Where to find the result

After a few minutes open your repository on GitHub and choose **Releases** on the right. The topmost entry contains the points and a table with all the tests. For a wrong answer in the exercises, the homework and the course problems, the input, the expected output and the actual output are shown.

There is also a mark next to every submission (commit): green when all the tests pass, and red when at least one fails. A red mark on a partially solved assignment is normal.

## Common problems

| Message (printed in Bulgarian) or problem | What to do |
| --- | --- |
| „решението още не е написано“ (*the solution has not been written yet*) | The file is still the initial one. Check that you have saved your changes and run `git push`. |
| „не се компилира“ (*does not compile*) | Read the first error. The check uses g++; `#include <windows.h>` and `conio.h` do not work there. |
| „програмата не завърши за 3 секунди“ (*the program did not finish within 3 seconds*) | An infinite loop, or reading more numbers than were entered. |
| „Не извеждайте подсказки“ (*do not print prompts*) | In the homework, the course problems, the test and the exam only the answer is printed. In the exercises prompts are allowed. |
| „Очаква се точно един файл“ (*exactly one file is expected*) | The file has been renamed or moved, or there are two copies of it. |
| Nothing appears in Releases | Wait a few minutes and look at the **Actions** section. If it is empty, open the assignment in classroom50.org and choose **Having trouble? → Re-run setup**. |
| The invitation has expired | Ask the lecturer to send it again. |

Do not rename the repository, do not make it public and do not change the `.github` folder: the automatic check will stop working.

## Test and exam

* Sign in to your account and check `git push` and your environment **before** the start.
* The assignment link is given at the start. Accept it immediately.
* After you submit, only the examples from the problem statements are checked, for 0 points. The points are calculated after the end with additional tests.
* At the exam the answers to the questions are written in the file `answers.txt`, one digit from 1 to 4 per line: `Q07: 3`.
* Submit often. After the end the repository becomes read-only and new changes are not accepted.
