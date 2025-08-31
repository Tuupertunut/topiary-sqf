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
