# LAMMPS for Zed

Zed language support for LAMMPS input scripts, with basic compatibility for common LAMMPS data files.

## Included

- Language recognition for `.lmp`, `.lmps`, and `.lammps`
- Syntax highlighting for common LAMMPS commands, styles, variables, strings, numbers, operators, and comments
- Basic section recognition for LAMMPS data files such as `Masses`, `Atoms`, `Bonds`, and `Angles`
- Bracket matching and a lightweight outline
- Snippets for common setup commands

## Current Scope

This extension is tree-sitter based. It does not currently ship an LSP, so the following are not included:

- hover documentation
- diagnostics
- go to definition
- semantic rename
- semantic completion

## File Association Note

Zed extensions match LAMMPS files reliably by suffix, but `in.*` files usually need an explicit user mapping.

Add this to your Zed settings if you want files like `in.water` or `in.nvt` to open as LAMMPS:

```json
{
  "file_types": {
    "LAMMPS": ["in.*"]
  }
}
```

## Local Development

1. Keep this repo and the nested `vendor/tree-sitter-lammps` grammar repo together while developing.
2. During local iteration, you can temporarily point `[grammars.lammps].repository` to an absolute `file://` URL for your local grammar repo.
3. For GitHub-hosted use, the recommended repositories are `https://github.com/mozhemoqi269/lammps-zed` for the extension and `https://github.com/mozhemoqi269/tree-sitter-lammps` for the grammar.
4. In Zed, run `zed: install dev extension` and select this directory.

## Publishing Checklist

1. Push the grammar repo to GitHub as its own repository.
2. Replace `commit = "main"` with a pinned grammar SHA before publishing to the Zed registry.
3. Update the grammar package version when needed.
4. Submit the extension repo to GitHub, then publish to the Zed extensions registry if desired.

More detailed release notes are in `PUBLISHING.md`.
