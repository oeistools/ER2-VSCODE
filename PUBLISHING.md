# Publishing the extension

How the maintainer releases ER2's extension. It is **not** published on
any extension store (the maintainer, 2026-12-09): Microsoft's
[Visual Studio Marketplace](https://marketplace.visualstudio.com/) and
[Open VSX](https://open-vsx.org/) both ask for too much personal data
(a Microsoft account and an Azure DevOps organization; an Eclipse
account). Each version is a `.vsix` attached to its GitHub release, which
users install by hand (README, *Install*).

## 1. Build and check

```bash
make check     # grammar tests and lint
make build     # dist/er2-vscode-<version>.vsix
```

To try the package before releasing it: *Extensions* → `…` → *Install
from VSIX…*, in VS Code or Positron.

## 2. Release

1. Move the *Unreleased* section of the [CHANGELOG](CHANGELOG.md) under
   the new version and date, and commit.
2. `make release VERSION=x.y.z`: checks, sets the version, commits and
   tags (for the first version, 0.1.0, already set, the tag was made by
   hand: `git tag -a v0.1.0 -m v0.1.0`).
3. Push the commit and the tag.
4. `make build`, then create the GitHub release with the `.vsix` and the
   version's CHANGELOG section as its notes:

```bash
V=$(node -p "require('./package.json').version") && \
gh release create "v$V" "dist/er2-vscode-$V.vsix" --title "v$V" \
  --notes-file <(awk -v v="$V" '$0 ~ "^## \\[" v "\\]" {f=1; next} /^## \[/ {f=0} f' CHANGELOG.md)
```

If a store is ever wanted, the history of this file has the steps for
the Marketplace and Open VSX (until 2026-12-09).
