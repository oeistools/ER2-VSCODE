# Publishing the extension

How the maintainer publishes ER2's extension so that it shows up when
searching extensions. It is published on [Open VSX](https://open-vsx.org/),
which Positron, VSCodium, Cursor and other editors built on VS Code search.

It is **not** published on Microsoft's
[Visual Studio Marketplace](https://marketplace.visualstudio.com/), the one
Microsoft's VS Code searches (the maintainer, 2026-12-09: Microsoft asks for
too much personal data). VS Code users install the `.vsix` attached to each
GitHub release (README, *Install*).

The Open VSX namespace is `oeistools`, the `publisher` field of
`package.json`. Publishing is irreversible: a version, once published,
cannot be published again with other contents.

## 1. Account (once)

1. **Open VSX account.** Sign in at <https://open-vsx.org> with GitHub and
   accept the publisher agreement (it asks for an Eclipse account).
2. **Open VSX token.** Your profile → *Access Tokens* → *Generate New
   Token*.

Keep the token in a file of its own outside the repository, readable only
by you; never commit a token. This saves it without showing it on screen
or leaving it in the shell history (`SECRETS` is a folder of your choice):

```bash
SECRETS=/path/to/a/private/folder && \
read -rsp "Open VSX token: " T && echo && printf '%s\n' "$T" > "$SECRETS/openvsx-token" && \
unset T && chmod 600 "$SECRETS/openvsx-token"
```

## 2. Build and check

```bash
make check     # grammar tests and lint
make build     # dist/er2-vscode-<version>.vsix
```

To try the package before publishing it: *Extensions* → `…` → *Install
from VSIX…*, in VS Code or Positron.

## 3. Publish

```bash
SECRETS=/path/to/a/private/folder && \
VSIX=dist/er2-vscode-$(node -p "require('./package.json').version").vsix && \
{ OVSX_PAT=$(cat "$SECRETS/openvsx-token") npx ovsx create-namespace oeistools || true; } && \
OVSX_PAT=$(cat "$SECRETS/openvsx-token") npx ovsx publish "$VSIX" && \
echo "Published $VSIX"
```

`create-namespace` fails once the namespace exists, which is why its
failure is ignored; the block can be run again for every release.

After a few minutes, search for "ER2" in the extensions view of Positron.
Open VSX shows the namespace as unverified until its owner claims it
([namespace access](https://github.com/EclipseFdn/open-vsx.org/wiki/Namespace-Access)).

Then attach the same `.vsix` to the version's GitHub release, for VS Code
users.

## 4. Later releases

1. `make release VERSION=x.y.z`: checks, sets the version, commits and
   tags.
2. Push the commit and the tag.
3. `make build`, the block of step 3, and the `.vsix` on the release.

The [CHANGELOG](CHANGELOG.md) section of the version is what Open VSX
shows under *Changelog*.
