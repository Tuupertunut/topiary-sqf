# Topiary-sqf

Arma SQF language formatter using [Topiary](https://github.com/tweag/topiary) and [tree-sitter-sqf](https://github.com/Tuupertunut/tree-sitter-sqf). Topiary is a formatter tool based on [tree-sitter](https://github.com/tree-sitter/tree-sitter) queries. Tree-sitter-sqf provides a tree-sitter grammar for SQF and this repository contains the formatting queries and configuration Topiary uses.

This formatter has been used to completely reformat the [Overthrow](https://github.com/rekterakathom/Overthrow) mod, see commit [005b8ad](https://github.com/rekterakathom/Overthrow/pull/133/changes/005b8ade2120c0785e6a68f58cffe7e68f429f48).

## How to use

1. Install Topiary

2. Ensure you have a C compiler installed so Topiary can compile tree-sitter-sqf for you

    - (You could also edit `languages.ncl` to point to an existing `sqf.so` file)

3. To format `file.sqf`, run command

   Linux bash
   ```bash
   (export TOPIARY_CONFIG_FILE=path/to/languages.ncl TOPIARY_LANGUAGE_DIR=path/to/queries; topiary format -s file.sqf && topiary format file.sqf)
   ```
   or equivalent on Windows

   (Yes it needs to be run two times with `-s` enabled on the first run because of a Topiary bug [#1073](https://github.com/tweag/topiary/issues/1073))

## How to test

Run command

Linux bash
```bash
(export TOPIARY_CONFIG_FILE=./languages.ncl TOPIARY_LANGUAGE_DIR=./queries; topiary format -l sqf -s < tests/input.sqf | topiary format -l sqf) | diff --color -s tests/expected.sqf -
```
or equivalent on Windows

This formats `tests/input.sqf` and compares the output to `tests/expected.sqf`. If formatting differs, a diff will be printed.

## Features

Topiary-sqf is what is called an opinionated formatter. Topiary doesn't allow configurable style parameters so all style choices are hard coded into the query file (except indent which is configured in the config file). The default style choices try to follow the [ACE3 code style guidelines](https://ace3.acemod.org/wiki/development/coding-guidelines#5-code-style). If you want to use a different style, you need to edit the formatting queries yourself.

Style choices:

- Indent is 4 spaces.

- Opening braces are on same line as a preceding command (such as `if`).
  ```sqf
  if (condition) {

  } else {

  };
  ```

- Statements are always on separate lines and have a single semicolon after them. An exception is single statement code blocks which are allowed to be on a single line.
  ```sqf
  {
      multiple;
      statements;
  };
  { single };
  ```

- There are spaces between any command and their parameters, except for special unary commands such as `!bool` and `-number`.

- Line breaks are not allowed in a chain of commands, except for `||`, `&&`, `and` and `or` commands which can span multiple lines.
  ```sqf
  condition1
      || condition2
      || condition3;
  ```

- Arrays are either on a single line and have spaces between the elements or all elements are on separate lines.
  ```sqf
  [1, 2];
  [
      1,
      2
  ]
  ```

- Single empty lines are allowed between any lines but not more.

- Macros and comments are not otherwise formatted but they are indented along with the rest of the code (for macros indentation is not intentional).

To see more examples of formatting and edge cases check the test files.

## Known issues

- Comments between rows of multiline `||` and `&&` chains are not indented. This is because it is technically very difficult to define an indented block for the additional lines correctly.
  ```sqf
  condition1
      || condition2
  // wrong indent
      || condition3;
  ```

- Macros are indented with the rest of the code. This is caused by a Topiary bug [#1062](https://github.com/tweag/topiary/issues/1062). I as the author think macros should not be indented to highlight that they are purely text based directives that are expanded before the SQF gets parsed.
  ```sqf
  {
      multiple;
      #define macro wrong indent
      statements;
  };
  ```

- All the language features [tree-sitter-sqf does not support](https://github.com/Tuupertunut/tree-sitter-sqf?tab=readme-ov-file#what-language-features-it-does-not-support) are also not supported by Topiary-sqf.
