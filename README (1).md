# Calculator (x86 Assembly)

A command-line calculator written in x86 assembly (NASM syntax).

## What it does

The program asks for two whole numbers and one symbol (`+`, `-`, `*` or `/`),
then prints the answer. It also handles mistakes:

- dividing by zero prints `Error: Cannot divide by 0`
- a symbol that isn't one of the four prints `Error: Not a valid operation`

## How it works

1. Reads the first number, then the second number, then the operation symbol.
2. Compares the symbol against `+`, `-`, `*`, `/` and jumps to the matching
   piece of code (`add_function`, `sub_function`, `mul_function`,
   `div_function`).
3. Each piece uses the matching CPU instruction (`add`, `sub`, `mul`, `div`)
   on the two numbers.
4. Division checks for zero first, and clears the `edx` register before using
   `div` so the CPU divides correctly.
5. The answer is printed as a decimal number.

## Files

| File | What it is |
| --- | --- |
| `Calculator.asm` | The whole program |

## Running it

The program uses the `io.inc` helper library, so the easiest way to run it is
in **SASM** (https://sasm.de/Plus.html):

1. Open SASM and paste the contents of `Calculator.asm`.
2. Set the assembler to **NASM** and the project type to **Console**.
3. Press **Run**.
