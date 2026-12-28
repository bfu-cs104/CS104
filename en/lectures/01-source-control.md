---
description: >-
  Source control keeps the history of every change to the code. With Git and GitHub a team works on a shared project without losing anything.
layout:
  width: wide
---

# Source Control

## Learning Objectives

* Understand why and how versions of program code are managed
* Master the basic workflow with Git and GitHub

After this chapter, the reader:

* explains the difference between working directory, index, local and remote repository
* performs the cycle `clone`, `add`, `commit`, `pull`, `push`
* creates a branch and merges it, including when there is a conflict
* analyses the history of a project and finds out when a change was introduced
* judges which files must not end up in a repository

{% hint style="info" %}
**Prerequisites.** General computer literacy and working with files and folders.
{% endhint %}

### The problem: working without version control

* A student team of three is writing a joint course project and sends the files back and forth by e-mail
* Two different changes to the same file overwrite each other
* The program worked yesterday, it does not work today, and nobody knows what was changed
* Finding the “latest” version takes more time than the programming itself

{% code title="The project folder after one week" %}
```text
project.cpp
project_new.cpp
project_new2.cpp
project_FINAL.cpp
project_FINAL_fixed.cpp
```
{% endcode %}

{% hint style="warning" %}
**Question.** Which version should be submitted, and what has changed between them?
{% endhint %}

## Core Concepts

### Version control

* **Version control** is a discipline within software engineering
* It comprises techniques, practices and tools for working with shared files and program code
* It defines the process of managing, controlling and tracking changes
* It describes what was changed in the project, when, by whom and why
* It detects conflicting changes and helps to resolve them

{% hint style="info" %}
**Definition.** A version control system is software that records changes to files over time, so that any recorded version can be recalled later.
{% endhint %}

{% hint style="info" %}
**Example.** The code of this course, server configurations, a scientific paper in LaTeX and even teaching materials can all be managed in the same way.
{% endhint %}

### Version control in the development cycle

<figure><img src="../assets/l01-05-1.png" alt="Software development cycle: analysis, design, implementation, build, testing, release, with version control at the centre"><figcaption><p>Software development cycle: analysis, design, implementation, build, testing, release, with version control at the centre</p></figcaption></figure>

{% hint style="info" %}
**Conclusion.** Every stage creates artefacts – requirements, models, code, scripts, tests – that change and are therefore subject to version control.
{% endhint %}

### History of changes

* The system stores the **complete history** of changes (change log)
* Every record contains an author, a date, an explanation and a unique identifier
* Old versions can be viewed, compared and restored
* The history answers the question **why** the code looks the way it does

{% code title="Sample history and the difference between two versions" %}
```sh
$ git log --oneline
f3a91c2 (HEAD -> main) Check for a = 0
9d04b7e Add keyboard input
51c2ee8 First version of the program

$ git diff 9d04b7e f3a91c2
-    double x = b / a;
+    if (a != 0) x = b / a;
```
{% endcode %}

### Centralised and distributed systems

{% columns %}
{% column width="50%" %}
**Centralised** (Subversion): the history is kept only on the server

<figure><img src="../assets/l01-07-1.png" alt="Centralised system: a server and three working copies"><figcaption><p>Centralised system: a server and three working copies</p></figcaption></figure>
{% endcolumn %}

{% column width="50%" %}
**Distributed** (Git, Mercurial): every copy contains the entire history

<figure><img src="../assets/l01-07-2.png" alt="Distributed system: a server and three full repositories"><figcaption><p>Distributed system: a server and three full repositories</p></figcaption></figure>
{% endcolumn %}
{% endcolumns %}

{% hint style="danger" %}
**Common mistake.** Git does not require a central repository. GitHub is a convenient meeting point, not the only place where the code is kept.
{% endhint %}

### Glossary

| Term | Git command or name | Meaning |
| --- | --- | --- |
| Repository | Repository | The files of the project together with their entire history |
| Cloning | Clone | Creating a full local copy of a remote repository |
| Staging | Stage / Add | Selecting the changes that will go into the next record |
| Committing | Commit | Recording the selected changes in the local repository |
| Pulling | Pull | Fetching other people's changes and combining them with the local ones |
| Pushing | Push | Uploading the local commits to the remote repository |
| Branching | Branch | An independent line of development |
| Merging | Merge | Combining two lines of development |
| Synchronising | Sync | A button in editors: `pull` followed by `push` |

## How Git Works

### What is Git?

* A **distributed** version control system created by Linus Torvalds in 2005 for the Linux kernel
* Free, open-source software
* Works with local and remote repositories; most operations need no network
* Available for Linux, macOS and Windows; **Git Bash** provides a command-line interface on Windows
* Integrated into VS Code, Visual Studio and CLion

{% code title="Initial configuration (once only)" %}
```sh
$ git --version
$ git config --global user.name "Name"
$ git config --global user.email "address"
$ git config --global init.defaultBranch main
```
{% endcode %}

{% hint style="info" %}
**Download.** Install from https://git-scm.com
{% endhint %}

### The four areas of Git

<figure><img src="../assets/l01-10-1.png" alt="Working directory, index, local and remote repository, connected by add, commit, push and pull"><figcaption><p>Working directory, index, local and remote repository, connected by add, commit, push and pull</p></figcaption></figure>

{% hint style="info" %}
**Why there is an index.** The index (staging area) is an intermediate zone where the exact content of the next commit is put together. This way unrelated changes are recorded separately.
{% endhint %}

Follow a single file: editing -> modified, add -> staged, commit -> committed.

### Creating and cloning a repository

{% code title="Option A: the project already exists" %}
```sh
$ git clone https://github.com/user/project.git
$ cd project
$ git remote -v
```
{% endcode %}

<figure><img src="../assets/l01-11-1.png" alt="Cloning: from GitHub to a local repository"><figcaption><p>Cloning: from GitHub to a local repository</p></figcaption></figure>

{% code title="Option B: a new project" %}
```sh
$ mkdir project && cd project
$ git init
$ git remote add origin <address>
$ git push -u origin main
```
{% endcode %}

* `origin` is the conventional short name of the remote repository
* `-u` links the local branch to the remote one, after which plain `git push` is enough

### Commit: one logically complete record

{% code title="Sequence" %}
```sh
$ git status
$ git add main.cpp
$ git diff --staged
$ git commit -m "Add check for a = 0"
```
{% endcode %}

* `git status` shows the state of every file
* `git diff --staged` shows exactly what will be recorded
* `git add .` adds all changes – use it with care

| Unclear message | Useful message |
| --- | --- |
| changes | Add reading the input from a file |
| fix | Fix division by zero when a = 0 |
| asdf | Rename function sum to total |

{% hint style="success" %}
**Good practice.** One commit is one complete idea, and the message explains why it was made. Teams often follow the Conventional Commits format, for example `fix: division by zero`.
{% endhint %}

### Synchronisation: pull and push

* **Pull**: takes the changes from the remote repository and combines them with the local ones
* **Push**: uploads the local commits to the remote repository
* `git fetch` only downloads, without changing the working files

<figure><img src="../assets/l01-13-1.png" alt="Synchronisation between the local repository and GitHub: first pull, then push"><figcaption><p>Synchronisation between the local repository and GitHub: first pull, then push</p></figcaption></figure>

{% hint style="success" %}
**Good practice.** Before starting work – `git pull`. Before `git push` – `git pull` again. A rejected push means that somebody else pushed changes before you; it is not solved with `--force`.
{% endhint %}

### Basic commands

| Command | Action |
| --- | --- |
| `git clone <address>` | Clones an existing remote repository |
| `git init` | Creates a new local repository in the current folder |
| `git status` | Shows the modified and staged files |
| `git add <file>` | Stages a file for the next commit |
| `git commit -m "text"` | Records the staged changes in the local repository |
| `git pull` | Downloads and merges the remote changes |
| `git push` | Sends the local commits |
| `git log --oneline` | Shows a short history |
| `git remote add <name> <address>` | Links a remote repository to a short name |

## Teamwork

### Branching and merging

* A **branch** is an independent line of development
* The main branch is called `main`; in older repositories – `master`
* New functionality is developed separately and merged when it is ready

<figure><img src="../assets/l01-15-1.png" alt="Commit graph: the main branch and the feature-input branch, which are merged"><figcaption><p>Commit graph: the main branch and the feature-input branch, which are merged</p></figcaption></figure>

```sh
$ git switch -c feature-input      # creates a new branch and switches to it
$ git switch main                  # goes back to the main branch
$ git merge feature-input          # merges the changes
```

### Merge conflict

* Occurs when **the same lines** have been changed differently in the two branches
* Git marks the place, but the decision is made by a human

**Resolution:**

* Open the file and choose the correct version
* Delete the markers, then compile and check the program
* `git add` and `git commit` complete the merge

{% code title="main.cpp during a conflict" %}
```text
<<<<<<< HEAD
    int n = 100;
=======
    int n;
    cin >> n;
>>>>>>> feature-input
```
{% endcode %}

{% hint style="success" %}
**Good practice.** Conflicts become rarer with small and frequent commits, short-lived branches and splitting the tasks by file.
{% endhint %}

{% hint style="success" %}
**A way out when in doubt.** `git merge --abort` restores the state before the merge.
{% endhint %}

### GitHub

* The most widely used platform for hosting Git repositories: over **180 million** developers and **630 million** repositories (Octoverse 2025)
* The free plan includes an unlimited number of **public and private** repositories
* Alternatives: GitLab, Bitbucket, Codeberg, your own server

* **Pull request** – A proposal to merge, with review and discussion
* **Issues** – Tasks and reported bugs
* **Projects** – A Kanban-style board
* **Actions** – Automatic compilation and testing
* **Wiki and README** – Project documentation
* **Codespaces** – A development environment in the browser

### Workflow with a pull request

<figure><img src="../assets/l01-18-1.png" alt="Process: issue, branch, commits, pull request, review, merge"><figcaption><p>Process: issue, branch, commits, pull request, review, merge</p></figcaption></figure>

* **Why not straight into main?** – The main branch always stays in working order, and every change is seen by at least one other person.
* **What does the reviewer look at?** – Correctness, readability, tests, security. The code is commented on, not its author.
* **Automatic checking (CI)** – GitHub Actions compiles the project on every push and shows the result in the request.
* **In the course project** – Every team member opens at least one request and reviews at least one from somebody else.

## Good Practices

### What not to upload to a repository

{% code title=".gitignore for a C++ project" %}
```sh
# build results
*.exe
*.o
*.obj
build/
bin/

# environment settings
.vs/
.vscode/

# secrets
.env
*.key
```
{% endcode %}

* Executables and temporary files – they are created from the code
* Personal settings of the development environment
* Passwords, keys and personal data

{% hint style="danger" %}
**Warning.** Deleting a password with a new commit does not help: it stays in the history. A compromised key must be replaced immediately.
{% endhint %}

{% hint style="success" %}
**Good practice.** The `README.md` file describes what the project does, how to compile it and how to use it.
{% endhint %}

### Undoing things safely

| Situation | Command | Does it change the history? |
| --- | --- | --- |
| Discarding uncommitted changes in a file | `git restore main.cpp` | No, but the changes are lost |
| Removing a file from the index | `git restore --staged main.cpp` | No |
| Correcting the last commit, not yet pushed | `git commit --amend` | Yes, only locally |
| Undoing a commit that has been pushed | `git revert <id>` | No, it adds an inverse commit |
| Who changed a given line and when | `git blame main.cpp` | No, it only reads |

{% hint style="danger" %}
**Warning.** History that has already been pushed and is used by others must not be rewritten (`push --force`, `reset --hard`).
{% endhint %}

### Where Git is heading

* **New default names** – In Git 3.0 new repositories will start with a `main` branch. The release date has not been announced yet.
* **A stronger hash function** – A transition from SHA-1 to SHA-256 is planned for new repositories, because practical attacks against SHA-1 exist.
* **Signed commits** – `git commit -S` certifies authorship – part of the security of the software supply chain.
* **AI agents** – They propose commits and pull requests. Review and responsibility remain with the human, and Git keeps track of who accepted what.

{% hint style="info" %}
**Established and emerging.** The established core – commit, branch, merge, pull, push – remains unchanged. The changes here are planned or emerging.
{% endhint %}

Source for the first two points: the official Git BreakingChanges document. As of December 2026 the current version is 2.98.

### Case study: when did the bug appear?

* A program with 200 commits in its history gives a wrong result, yet it worked a month ago
* Checking every commit: up to **200** attempts
* Binary search with `git bisect`: about log₂200 ≈ **8** attempts

{% hint style="warning" %}
**Question.** Why does the method work well only if every commit compiles?
{% endhint %}

{% code title="Finding the commit to blame" %}
```sh
$ git bisect start
$ git bisect bad              # does not work now
$ git bisect good 51c2ee8     # it worked then
# Git picks the middle commit; we test it and answer:
$ git bisect good             # or bad
$ git bisect reset            # done
```
{% endcode %}

{% hint style="info" %}
**Connection.** We will meet the same idea – binary search – with arrays in Lecture 7.
{% endhint %}

## Knowledge Check

### Review Questions

1. How does a distributed system differ from a centralised one?
2. What is the role of the index (staging area)?
3. Which two actions does `git pull` perform?
4. When does a conflict occur and who resolves it?
5. Why are `.exe` files not uploaded to the repository?
6. A password was uploaded by mistake. Is it enough to delete it with a new commit?

<details>

<summary>Answers</summary>

1. In a distributed system every copy contains the entire history and allows work without a server.
2. It selects which changes go into the next commit.
3. fetch (downloading) and merging with the current branch.
4. When the same lines have been changed differently; a human resolves it.
5. They are created from the code, are large and cannot be compared meaningfully.
6. No – it stays in the history; it must be changed.

</details>

### Independent Work and Discussion

**Independent work**

* Create a repository `cs104` on GitHub with `README.md` and `.gitignore`. Clone it and upload your first program with at least three meaningful commits.
* Work in pairs: deliberately cause a conflict in one file and resolve it.
* Open a pull request to a colleague's repository and review theirs.
* Using `git log` and `git blame` in a public project of your choice, find out when a particular line was changed.

**Discussion questions**

* When are frequent small commits more useful than one large commit?
* Should a history with mistakes be “cleaned up” before it is shared?
* Can Git be used for texts that are not code?

## Summary

* **Why** – The history of changes makes teamwork traceable and reversible.
* **Model** – Working directory → index → local → remote repository.
* **Team** – Branches, pull requests and review; conflicts are resolved by people.
* **Hygiene** – Small commits, clear messages, `.gitignore`, no secrets in the repository.

{% hint style="info" %}
**Next.** Lecture 2 – algorithms, the first C++ program and the environment in which we will write it.
{% endhint %}

## References

1. Chacon, S., Straub, B. Pro Git, 2nd ed. Apress, 2014. https://git-scm.com/book/en/v2
2. Git. Reference documentation. https://git-scm.com/doc
3. Git. Upcoming breaking changes. https://git-scm.com/docs/BreakingChanges
4. GitHub Docs. GitHub’s plans. https://docs.github.com/en/get-started/learning-about-github/githubs-plans
5. GitHub. Octoverse 2025. https://github.blog/news-insights/octoverse/octoverse-a-new-developer-joins-github-every-second-as-ai-leads-typescript-to-1/
6. Conventional Commits 1.0.0. https://www.conventionalcommits.org/en/v1.0.0/
