# ER2 for VS Code

[![CI](https://github.com/oeistools/ER2-VSCODE/actions/workflows/ci.yml/badge.svg)](https://github.com/oeistools/ER2-VSCODE/actions/workflows/ci.yml)
[![VS Code](https://img.shields.io/badge/VS%20Code-%E2%89%A5%201.80-blue)](https://code.visualstudio.com/)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
<a href="https://oeistools.github.io/ER2/"><img src="https://raw.githubusercontent.com/oeistools/ER2/main/assets/er2-badge.png" alt="ER2 — mathematical Python" height="20"></a>

Syntax highlighting for [ER2](https://github.com/oeistools/ER2), mathematical Python, in
`.er2` files.

ER2 is a superset of Python, and so is this grammar: an `.er2` file is highlighted with VS Code's
own Python grammar, plus the additions of ER2's language (its
[specification](https://github.com/oeistools/ER2/blob/main/docs/LANGUAGE.md), section 3):

| ER2 | Highlighted as |
| --- | --- |
| `sym x, y` | a keyword, at the start of a statement |
| `x^2`, `a ^= 2` | the power operator (in Python `^` is XOR) |
| `a ^^ b`, `a ^^= b` | XOR |
| `5r`, `0x1Fr`, `1_000r` | a raw literal |

Inside strings and comments nothing changes, as in ER2's preparser: `"a^b"` is just text. The
rules are injected into Python's grammar, so they apply inside brackets and function bodies too.

It is the same set of rules as `examples/er2.xml`, the highlighting ER2 uses in Quarto documents.

## Install

From a release, download `er2-vscode-<version>.vsix` and run:

```sh
code --install-extension er2-vscode-0.1.0.vsix
```

## Develop

Requires Node 20 or later.

```sh
make setup    # npm ci, and Python's grammar for the tests (pinned, sha256)
make check    # JSON and Prettier, then the grammar tests (tests/*.er2)
make build    # the .vsix, in dist/
```

The tests use [vscode-tmgrammar-test](https://github.com/PanAeon/vscode-tmgrammar-test):
each assertion line in `tests/syntax.er2` names the scope expected under the `^` marks above it.

## Licence

(c) Enrique Pérez Herrero. MIT, see [`LICENSE`](LICENSE).
