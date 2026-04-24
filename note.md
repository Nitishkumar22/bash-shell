# Bash Notes

- `echo "Hello World"` => prints "Hello World" to the console
- `cat <filename>` => prints the content of the file to the console
- `vim <filename>` => opens the file in vim editor ( For detail go to vim.txt or vim docs )
- `chmod +x <filename>` => makes the file executable ( chmod = change mode )
- `pwd` => prints the current working directory


# Variables in Bash

Variables are used to store data for use in your scripts. You can assign a value to a variable using the `=` operator (no spaces around `=`).

```bash
#!/bin/bash
FIRST_NAME="Nitish"
LAST_NAME="Kumar"

echo Hello $FIRST_NAME $LAST_NAME   # Output: Hello Nitish Kumar
```

## Running the Script

```sh
➜  bash vim variable.sh          # Open file for editing
➜  bash chmod +x variable.sh    # Make the script executable
➜  bash ./variable.sh           # Run the script
Hello Nitish Kumar
```

## Viewing the Script

```sh
➜  bash cat variable.sh
#!/bin/bash               # Shebang line - tells the system which interpreter to use
FIRST_NAME="Nitish"       # Variable assignment
LAST_NAME="Kumar"         # Variable assignment

echo Hello $FIRST_NAME $LAST_NAME  # Output: Hello Nitish Kumar
```

## Taking Input from the User

You can use the `read` command to take input:

```bash
#!/bin/bash
echo "Enter your first name:"
read FIRST_NAME
echo "Enter your last name:"
read LAST_NAME

echo Hello $FIRST_NAME $LAST_NAME  # Output: Hello Nitish Kumar
```

Sample run:

```sh
➜  bash ./variable.sh
Enter your first name:
Nitish
Enter your last name:
Kumar
Hello Nitish Kumar
```

**Tip:** Variable names are case-sensitive and typically use uppercase by convention.

## Piping and Redirection in Bash

Piping and redirection are powerful features in Bash that let you combine commands and control where the output goes.

### Piping (`|`)

The pipe operator `|` takes the standard output (stdout) of one command and passes it as input (stdin) to another command.

```bash
ls -l | grep ".txt"
```
- `ls -l` lists all files and directories in long format.
- The pipe `|` sends that list to `grep ".txt"`, which filters and displays only the lines that contain `.txt` (i.e., files with a `.txt` extension).

```bash
kubectl get pods | grep "Running"
```
- `kubectl get pods` lists all pods in your Kubernetes cluster.
- The output is piped to `grep "Running"` to filter and show only pods that are currently running.

### Output Redirection (`>`, `>>`)

Redirection sends the output of a command to a file instead of the terminal.

#### Overwrite Output (`>`)

```bash
echo "Hello World" > output.txt
```
- `echo "Hello World"` prints "Hello World" to stdout.
- `>` redirects this output and writes it to `output.txt`. If the file exists, it will be overwritten.

```bash
kubectl get svc -o yaml > svc.yaml
```
- `kubectl get svc -o yaml` prints all services in YAML format.
- `>` writes the YAML output to `svc.yaml`, overwriting the file if it already exists.

#### Append Output (`>>`)

```bash
echo "Another line" >> output.txt
```
- `>>` appends the output to the end of `output.txt` without overwriting its existing contents.

---

**Summary Table**

| Symbol | Meaning                              | Example                            |
|--------|--------------------------------------|------------------------------------|
| `|`    | Pipe output to another command       | `ls -l \| grep ".txt"`             |
| `>`    | Redirect output (overwrite file)     | `echo foo > file.txt`              |
| `>>`   | Redirect output (append to file)     | `echo bar >> file.txt`             |

Piping and redirection help you chain commands efficiently and control where your output goes.



## if, elif, else in Bash

Conditional statements in Bash allow you to execute code based on certain conditions.

### Basic Syntax

```bash
if [ condition ]; then
    # commands
elif [ another_condition ]; then
    # commands
else
    # commands
fi
```

### Example 1: Number Comparison

```bash
#!/bin/bash
NUM=10

if [ $NUM -gt 20 ]; then
    echo "Number is greater than 20"
elif [ $NUM -eq 10 ]; then
    echo "Number is exactly 10"
else
    echo "Number is less than 20 and not 10"
fi
```

### Example 2: String Comparison

```bash
#!/bin/bash
echo "Enter your name:"
read NAME

if [ "$NAME" == "Alice" ]; then
    echo "Hello Alice!"
elif [ "$NAME" == "Bob" ]; then
    echo "Hi Bob!"
else
    echo "Welcome, $NAME!"
fi
```

**Tip:** Always put a space after `[` and before `]` in Bash conditions.



## Arrays in Bash

Arrays in Bash allow you to store multiple values in a single variable. Each value is identified by its index, starting from 0.

### Declaring and Using Arrays

#### Example 1: Creating and Accessing Elements

```bash
# Declare an array
FRUITS=("apple" "banana" "cherry" "date")

# Access all elements
echo "${FRUITS[@]}"        # Output: apple banana cherry date

# Access the first element
echo "${FRUITS[0]}"        # Output: apple

# Access the last element (using length)
echo "${FRUITS[${#FRUITS[@]}-1]}"   # Output: date
```

#### Example 2: Iterating Over an Array

```bash
COLORS=("red" "green" "blue")

# Print all colors using a loop
for COLOR in "${COLORS[@]}"; do
    echo "$COLOR"
done
# Output:
# red
# green
# blue
```

### Useful Tips

- To get the total number of elements: `${#ARRAY[@]}`
- To get all values: `"${ARRAY[@]}"`
- Indexing starts at 0.
- To get the last value: `"${ARRAY[${#ARRAY[@]}-1]}"`

**Summary Table**

| Task                  | Syntax                                | Example                       |
|-----------------------|---------------------------------------|-------------------------------|
| Declare array         | `ARRAY=(a b c)`                       | `FRUITS=("apple" "banana")`   |
| All values            | `"${ARRAY[@]}"`                       | `echo "${FRUITS[@]}"`         |
| First value           | `"${ARRAY[0]}"`                       | `echo "${FRUITS[0]}"`         |
| Last value            | `"${ARRAY[${#ARRAY[@]}-1]}"`          | `echo "${FRUITS[3]}"`         |
| Array length          | `${#ARRAY[@]}`                        | `echo "${#FRUITS[@]}"`        |



# Functions in Bash

Functions help you organize and reuse code in your Bash scripts.

## Defining and Using a Function

```bash
# Example 1: Simple Greeting Function
greet() {
    echo "Hello, $1!"
}

greet "Nitish"   # Output: Hello, Nitish!
```

```bash
# Example 2: Function to Add Two Numbers
add_numbers() {
    SUM=$(( $1 + $2 ))
    echo "Sum: $SUM"
}

add_numbers 5 7   # Output: Sum: 12
```

**Tip:**  
- Use `$1`, `$2`, etc., for function arguments.
- Always define functions before calling them in your script.



