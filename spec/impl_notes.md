# GNU MARST 2.8: implementation notes

MARST translates an ALGOL 60 program to C, which is then compiled and run. A program is a single plain ASCII text file. The program's standard output is what counts.

## Language level

MARST implements the 1976 "Modified Report on the Algorithmic Language ALGOL 60", which is the Revised Report with the official IFIP Supplement applied. Differences from the Revised Report that MARST enforces:

- Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name.
- Labels must be identifiers; unsigned integers cannot be used as labels.
- The bounds of an own array must be constants.
- The source file must end with a newline character.

## How the basic symbols are typed

Basic symbols that are words (printed in bold in the report, e.g. **begin**) are typed as lowercase words: `begin`, `end`, `if`, `then`, `else`, `for`, `do`, `step`, `until`, `while`, `comment`, `own`, `integer`, `real`, `array`, `switch`, `procedure`, `string`, `label`, `value`, `true`, `false`. **Boolean** is typed `Boolean` (or `boolean`); **go to** is typed `go to` or `goto`. A word is recognized as a basic symbol only if no letter or digit immediately precedes or follows it. These words cannot be used as identifiers.

Letters are case-sensitive: `abc` and `ABC` are different identifiers. Spaces and line breaks are not significant, except inside strings.

The other symbols of the report are typed as follows:

| Report | Typed as |
|---|---|
| × | `*` |
| ÷ | `%` |
| ↑ | `^` (or `**`) |
| ≤ | `<=` |
| ≥ | `>=` |
| ≠ | `!=` |
| ≡ | `==` |
| ⊃ | `->` |
| ∨ | `\|` |
| ∧ | `&` |
| ¬ | `!` |
| ₁₀ | `#` |
| string quotes ‘ ’ | `"` and `"` |

All other symbols (`+ - / < = > , . : ; := ( ) [ ]`) are typed as they appear in the report. Inside strings, C-style escape sequences are used: `\n` (new line), `\t` (tab), `\"` and `\\`.

## Standard procedures

Available without declaration: the standard functions of the report (`abs`, `sign`, `sqrt`, `sin`, `cos`, `arctan`, `ln`, `exp`, `entier`), plus `iabs` (absolute value of an integer).

Input and output use channel numbers: channel 0 is standard input, channel 1 is standard output.

- `outinteger(channel, i)`: writes the value of the integer expression i, followed by a space.
- `outreal(channel, x)`: writes the value of the real expression x (up to 12 significant digits), followed by a space.
- `outstring(channel, s)`: writes the string s (for a line break, write a string containing `\n`).
- `outchar(channel, s, i)`: writes the i-th character of the string s.
- `outterminator(channel)`: writes a space.
- `ininteger(channel, i)`, `inreal(channel, x)`: read a number from the channel and assign it to the variable i or x.
- `inchar(channel, s, i)`: reads one character and assigns to i its position in the string s (0 if it does not occur in s).
- `length(s)`: the number of characters in the string s.
- `stop`: terminates the program.
- `fault(s, x)`: writes the string s and the real value x to standard error and terminates the program.
- `maxint`, `maxreal`, `minreal`, `epsilon`: the largest integer, the largest and smallest positive reals, and the machine epsilon.

Integers are 32-bit; reals are double precision.
