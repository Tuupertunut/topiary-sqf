[
    (macro)
    (macro_call)
] @leaf

"{" @append_indent_start

"}" @prepend_indent_end

; We would like macros to have no indent but this also forces a blank line before them, so keep it
; disabled. Topiary bug #1062
;(macro) @single_line_no_indent

; (code) must be separately listed as a blank line may be at the beginning of the file between a
; comment/macro and the (code) node.
[
    (code)
    (statement)
    (comment)
    (macro)
] @allow_blank_line_before

; todo: allow block comment inline
; todo: macro must start with newline
[
    (comment)
    (macro)
] @append_hardline

; todo: inline single statement
; todo: inline comment after semicolon
";" @append_hardline

; todo: inline statements in blocks
; todo: empty blocks
"{" @append_hardline

(assignment_modifier) @append_space

"=" @prepend_space @append_space

; (special_unary_command) should not have a space appended
(alphanumeric_unary_command) @append_space

; This would be easier if there was a command field in (binary_expression)
[
    (special_binary_command_9)
    (special_binary_command_8)
    (special_binary_command_7)
    (alphanumeric_binary_command_7)
    (special_binary_command_6)
    (alphanumeric_binary_command_6)
    (alphanumeric_binary_command_5)
    (special_binary_command_4)
    (alphanumeric_binary_command_4)
    (special_binary_command_3)
    (special_binary_command_2)
    (alphanumeric_binary_command_2)
    (special_binary_command_1)
    (alphanumeric_binary_command_1)
] @prepend_space @append_space

"," @append_space

; Add missing semicolons after statements
(
    (statement) @append_delimiter @append_hardline
    .
    ";"? @do_nothing
    (#delimiter! ";")
)

; Remove extra semicolons that are not after statements
(
    (statement)? @do_nothing
    .
    ";"+ @delete
)

; Remove duplicate semicolons
(
    ";"
    .
    ";"+ @delete
)
