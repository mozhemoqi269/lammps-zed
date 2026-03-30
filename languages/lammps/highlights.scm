(comment) @comment

[
  (double_string)
  (single_string)
] @string

(escape_sequence) @string.escape
(number) @number
(variable_reference) @variable
(function_call function: (function_name) @function)
(boolean) @boolean
(special_constant) @constant.builtin
(operator) @operator
(section_name) @title

(word) @text.literal

; Common boolean and special constants
((word) @constant.builtin
  (#match? @constant.builtin "^(yes|no|on|off|true|false|NULL|EDGE|PI|INF)$"))

; Variable references like v_name, f_name, c_name
((word) @variable.special
  (#match? @variable.special "^[vcf]_[A-Za-z0-9_]+(?:\[[^\]]+\])?$"))

; General commands (keywords)
((generic_command_line
  (general_command) @keyword))

; Style commands - keyword + style type
((pair_style_line "pair_style" @keyword)
 (pair_style_line style: (word) @type))

((bond_style_line "bond_style" @keyword)
 (bond_style_line style: (word) @type))

((angle_style_line "angle_style" @keyword)
 (angle_style_line style: (word) @type))

((dihedral_style_line "dihedral_style" @keyword)
 (dihedral_style_line style: (word) @type))

((improper_style_line "improper_style" @keyword)
 (improper_style_line style: (word) @type))

((atom_style_line "atom_style" @keyword)
 (atom_style_line style: (word) @type))

((kspace_style_line "kspace_style" @keyword)
 (kspace_style_line style: (word) @type))

((min_style_line "min_style" @keyword)
 (min_style_line style: (word) @type))

((run_style_line "run_style" @keyword)
 (run_style_line style: (word) @type))

((units_line "units" @keyword)
 (units_line style: (word) @type.builtin))

; Commands with IDs
((fix_line "fix" @keyword)
 (fix_line fix_id: (word) @label)
 (fix_line group: (word) @variable.parameter)
 (fix_line style: (word) @type))

((compute_line "compute" @keyword)
 (compute_line compute_id: (word) @label)
 (compute_line group: (word) @variable.parameter)
 (compute_line style: (word) @type))

((dump_line "dump" @keyword)
 (dump_line dump_id: (word) @label)
 (dump_line group: (word) @variable.parameter)
 (dump_line style: (word) @type))

((region_line "region" @keyword)
 (region_line region_id: (word) @label)
 (region_line style: (word) @type))

((variable_line "variable" @keyword)
 (variable_line variable_name: (word) @label)
 (variable_line style: (word) @type.builtin))

; Punctuation
[
  "("
  ")"
] @punctuation.bracket

[
  ","
] @punctuation.delimiter
