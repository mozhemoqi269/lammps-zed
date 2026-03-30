(generic_command_line
  (general_command) @name) @item

(pair_style_line
  style: (word) @name) @item

(bond_style_line
  style: (word) @name) @item

(angle_style_line
  style: (word) @name) @item

(dihedral_style_line
  style: (word) @name) @item

(improper_style_line
  style: (word) @name) @item

(atom_style_line
  style: (word) @name) @item

(kspace_style_line
  style: (word) @name) @item

(min_style_line
  style: (word) @name) @item

(run_style_line
  style: (word) @name) @item

(units_line
  style: (word) @name) @item

(fix_line
  fix_id: (word) @name
  style: (word) @context.extra) @item

(compute_line
  compute_id: (word) @name
  style: (word) @context.extra) @item

(dump_line
  dump_id: (word) @name
  style: (word) @context.extra) @item

(region_line
  region_id: (word) @name
  style: (word) @context.extra) @item

(variable_line
  variable_name: (word) @name
  style: (word) @context.extra) @item

(section_header_line
  (section_name) @name) @item
