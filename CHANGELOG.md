# Changelog

All notable changes are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow
[Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- The `er2` language for `.er2` files: Python's grammar plus the ER2 additions (`sym`, `^` as
  power, `^^` as XOR, raw literals such as `5r`), injected outside strings and comments.
- Language configuration: comments, brackets, auto-closing pairs and Python's indentation.
- Grammar tests (`tests/syntax.er2`, vscode-tmgrammar-test) and `make check` / `make build`.
