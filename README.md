# javarun ☕

A lightweight Bash script designed to automate the compilation and execution of Java files. Instead of typing `javac FileName.java` followed by `java FileName`, this script handles the process in a single command, including automatic file detection and environment cleanup.

## ✨ Features

* **Smart Detection:** Automatically finds the `.java` file containing the `main` method in your directory.
* **Recursive Search:** If no file is found in the current folder, it searches subdirectories.
* **Auto-Compile & Run:** Compiles the source code and immediately executes the resulting class.
* **Cleanup Tool:** Easily remove all compiled `.class` files with a single flag.
* **Verbose Mode:** Detailed output for debugging your environment or script flow.
* **Visual Feedback:** Color-coded status messages for success, warnings, and errors.

## 🚀 Installation

To use `javarun` from any directory, follow these steps:

1. **Move the script** to a local bin directory:
```bash
mv javarun ~/.local/bin/

```


*(Note: Ensure `~/.local/bin` is in your `$PATH`. Alternatively, use `/usr/local/bin` for system-wide access).*
2. **Make it executable**:
```bash
chmod +x ~/.local/bin/javarun

```



## 🛠 Usage

The script is flexible. You can specify a file or let it guess:

### 1. Run a specific file

```bash
javarun MyProgram.java

```

### 2. Auto-detect and run

If you are inside a project folder with one main Java file, simply run:

```bash
javarun

```

### 3. Cleanup `.class` files

To delete all compiled files in the current directory and subdirectories:

```bash
javarun --clean

```

## 📋 Options

| Flag | Long Flag | Description |
| --- | --- | --- |
| `-h` | `--help` | Show the help menu and exit. |
| `-v` | `--verbose` | Show detailed compilation and execution steps. |
| `-c` | `--clean` | Delete all `.class` files in the directory. |

## 💡 Example

```bash
$ javarun --verbose
File found: ./Main.java
Compiling ./Main.java...
✓ Compilation successful
Running Main...
------------------------------
Hello, World!
✓ Program executed successfully

```

---

### Author

**Programming Assistant** (Customized by you!)

---

