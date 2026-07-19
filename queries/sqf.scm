[
    (macro)
    (macro_call)
] @leaf

[
    "{"
    "["
] @append_indent_start

[
    "}"
    "]"
] @prepend_indent_end

; We would like macros to have no indent but this also forces a blank line before them, so keep it
; disabled. Topiary bug #1062
;(macro) @single_line_no_indent

(block_comment) @multi_line_indent_all

; (code) must be separately listed as a blank line may be at the beginning of the file between a
; comment/macro and the (code) node.
[
    (code)
    (statement)
    (comment)
    (macro)
] @allow_blank_line_before

(array
    (expression) @allow_blank_line_before
)

(macro) @prepend_hardline @append_hardline

(comment
    (line_comment)
) @prepend_input_softline @append_hardline

(comment
    (block_comment)
) @prepend_input_softline @append_input_softline

(source_file
    (code
        (statement) @prepend_hardline
    )
)

; Use hardlines when code block has multiple statements
(code_block
    "{" @append_hardline
    (code
        (statement) @prepend_hardline
        (statement) @prepend_hardline
    )
    "}" @prepend_hardline
)

; Use softlines when code block has only one statement
(code_block
    "{" @append_spaced_softline
    (code
        (statement)* @do_nothing
        (statement) @prepend_spaced_scoped_softline
        (statement)* @do_nothing
    )
    "}" @prepend_spaced_softline

    (#scope_id! "code_block")
) @prepend_begin_scope @append_end_scope

(array
    "[" @append_empty_softline
    (expression) @prepend_empty_softline
    (expression)* @prepend_spaced_softline
    "]" @prepend_empty_softline
)

(assignment_modifier) @append_space

"=" @prepend_space @append_space

; (special_unary_command) should not have a space appended
(alphanumeric_unary_command) @append_space

; Colon : is treated separately with no prepended space
(special_binary_command_4) @append_space

[
    (special_binary_command_9)
    (special_binary_command_8)
    (special_binary_command_7)
    (alphanumeric_binary_command_7)
    (special_binary_command_6)
    (alphanumeric_binary_command_6)
    (alphanumeric_binary_command_5)
    (alphanumeric_binary_command_4)
    (special_binary_command_3)
] @prepend_space @append_space

; && and || expressions are treated very specially. If a chain of them is multiline, every such
; command is put on a new line and the new lines are indented. If && expressions are inside a chain
; of || expressions they are indented twice (to make precedence clear). If the chain is wrapped in
; parentheses, the ending parenthesis is also on a new line but not indented.
(_
    [
        (special_binary_command_2)
        (alphanumeric_binary_command_2)
        (special_binary_command_1)
        (alphanumeric_binary_command_1)
    ]* @do_nothing
    (expression
        (binary_expression
            [
                (special_binary_command_2)
                (alphanumeric_binary_command_2)
                (special_binary_command_1)
                (alphanumeric_binary_command_1)
            ]
        )
    ) @prepend_begin_scope @append_end_scope
    [
        (special_binary_command_2)
        (alphanumeric_binary_command_2)
        (special_binary_command_1)
        (alphanumeric_binary_command_1)
    ]* @do_nothing
    ")"* @do_nothing

    (#scope_id! "and_or_expression")
)

(parentheses_expression
    (expression
        (binary_expression
            [
                (special_binary_command_2)
                (alphanumeric_binary_command_2)
                (special_binary_command_1)
                (alphanumeric_binary_command_1)
            ]
        )
    ) @prepend_begin_scope
    ")" @prepend_empty_scoped_softline @append_end_scope

    (#scope_id! "and_or_expression")
)

(binary_expression
    [
        (special_binary_command_2)
        (alphanumeric_binary_command_2)
        (special_binary_command_1)
        (alphanumeric_binary_command_1)
    ] @prepend_spaced_scoped_softline @append_space @prepend_indent_start
    (expression) @append_indent_end

    (#scope_id! "and_or_expression")
)

; Add missing semicolons after statements
(source_file
    (code
        (statement) @append_delimiter
        .
        ";"* @do_nothing
        (#delimiter! ";")
    )
)

; Add missing semicolons for multiple statement code blocks
(code_block
    (code
        (statement)
        (statement) @append_delimiter
        .
        ";"* @do_nothing
        (#delimiter! ";")
    )
)

(code_block
    (code
        (statement) @append_delimiter
        .
        ";"* @do_nothing
        (statement)
        (#delimiter! ";")
    )
)

; Add missing semicolons for multiline single statement code blocks
(code_block
    (code
        (statement)* @do_nothing
        (statement) @append_delimiter
        .
        ";"* @do_nothing
        (statement)* @do_nothing
        (#delimiter! ";")
        (#multi_line_scope_only! "code_block")
    )
)

; Remove extra semicolons that are not after statements
(
    (statement)* @do_nothing
    .
    ";" @delete
)

; Remove semicolons in single line single statement code blocks
(code_block
    (code
        ";" @delete
        (#single_line_scope_only! "code_block")
    )
)

; Remove duplicate semicolons
(
    ";"
    .
    ";" @delete
)
