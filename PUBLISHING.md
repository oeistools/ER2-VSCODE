# Publishing the extension

How the maintainer publishes ER2's extension so that it shows up when
searching extensions. Two stores, each with its own account and token:

| Store | Searched by |
| --- | --- |
| [Visual Studio Marketplace](https://marketplace.visualstudio.com/) | Microsoft's VS Code |
| [Open VSX](https://open-vsx.org/) | Positron, VSCodium, Cursor and other editors built on VS Code |

The publisher (Marketplace) and the namespace (Open VSX) are both
`oeistools`, the `publisher` field of `package.json`. Publishing is
irreversible: a version, once published, cannot be published again with
other contents.

## 1. Accounts (once)

1. **Marketplace publisher.** Sign in at
   <https://marketplace.visualstudio.com/manage> with a Microsoft account
   and create the publisher with ID `oeistools`.
2. **Marketplace token.** At <https://dev.azure.com>, your avatar →
   *Personal access tokens* → *New Token*: organization **All accessible
   organizations**, scopes *Custom defined* → **Marketplace: Manage**.
3. **Open VSX account.** Sign in at <https://open-vsx.org> with GitHub and
   accept the publisher agreement (it asks for an Eclipse account).
4. **Open VSX token.** Your profile → *Access Tokens* → *Generate New
   Token*.

Keep each token in a file of its own outside the repository, readable
only by you; never commit a token. This saves them without showing them
on screen or leaving them in the shell history (`SECRETS` is a folder of
your choice):

```bash
SECRETS=/path/to/a/private/folder && \
read -rsp "Marketplace token: " T && echo && printf '%s\n' "$T" > "$SECRETS/marketplace-token" && \
read -rsp "Open VSX token: " T && echo && printf '%s\n' "$T" > "$SECRETS/openvsx-token" && \
unset T && chmod 600 "$SECRETS"/*-token
```

Azure DevOps tokens expire (a year at most): make a new one when
publishing fails with an authentication error.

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
VSCE_PAT=$(cat "$SECRETS/marketplace-token") npx vsce publish --packagePath "$VSIX" && \
{ OVSX_PAT=$(cat "$SECRETS/openvsx-token") npx ovsx create-namespace oeistools || true; } && \
OVSX_PAT=$(cat "$SECRETS/openvsx-token") npx ovsx publish "$VSIX" && \
echo "Published $VSIX"
```

Each step runs only if the one before succeeded. `create-namespace`
fails once the namespace exists, which is why its failure is ignored; the
block can be run again for every release.

After a few minutes, search for "ER2" in the extensions view of VS Code
(Marketplace) and of Positron (Open VSX). Open VSX shows the namespace as
unverified until its owner claims it
([namespace access](https://github.com/EclipseFdn/open-vsx.org/wiki/Namespace-Access)).

## 4. Later releases

1. `make release VERSION=x.y.z`: checks, sets the version, commits and
   tags.
2. Push the commit and the tag.
3. `make build` and the block of step 3.

The [CHANGELOG](CHANGELOG.md) section of the version is what each store
shows under *Changelog*.
