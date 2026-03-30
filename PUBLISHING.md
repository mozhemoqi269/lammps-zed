# Publishing Notes

This project is organized as two repositories:

- `lammps-zed`: the Zed extension
- `tree-sitter-lammps`: the grammar repository under `vendor/tree-sitter-lammps`

## Why Two Repositories

Zed language extensions pin tree-sitter grammars by Git revision. That means the grammar must live in its own Git repository.

## Before First Publish

1. Push `vendor/tree-sitter-lammps` to a real GitHub repository.
2. Copy the resulting grammar repository URL.
3. Create at least one commit in the grammar repository.
4. Record the grammar commit SHA.
5. Update `extension.toml` to pin a real grammar commit:

```toml
authors = ["mozhemoqi269 <2107357099@qq.com>"]
repository = "https://github.com/mozhemoqi269/lammps-zed"

[grammars.lammps]
repository = "https://github.com/mozhemoqi269/tree-sitter-lammps"
commit = "YOUR_GRAMMAR_COMMIT_SHA"
```

6. Update `vendor/tree-sitter-lammps/package.json` if the grammar repository location changes.
7. Update `extension.toml` away from `commit = "main"` before Zed registry submission.

## Suggested Repository Layout

- GitHub repo 1: `lammps-zed`
- GitHub repo 2: `tree-sitter-lammps`

The nested local directory is just a development convenience. Once both are pushed, keep them synchronized by updating the pinned grammar commit in `extension.toml` whenever the grammar changes.

## Optional Zed Marketplace Publish

If you want to publish through the Zed extensions registry later:

1. Ensure the extension repo contains an accepted license.
2. Ensure `extension.toml` uses real metadata.
3. Submit the extension through the `zed-industries/extensions` process.
