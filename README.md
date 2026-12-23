# A catalog of cans

This repository publishes [cans](https://cantainer.github.io/cantainer/) (programs packaged to
run sandboxed by Cantainer's `cant`) and a **catalog** of them, which anyone can add to their
`cant`:

```sh
cant source add arieradle https://arieradle.github.io/cans-template/index.json \
  --identity https://github.com/arieradle/cans-template/.github/workflows/publish.yml@refs/heads/main
cant search --source arieradle
cant info arieradle/jq
```

It's also a **template**: press *Use this template* to publish your own. The guide is
[Publishing cans](https://cantainer.github.io/cantainer/dev/guides/publishing-cans/).

## What's here

| Path | What |
|---|---|
| `recipes/NAME/Canfile` | One can each: what it's built from and what it may do. `jq` is the example. |
| `.github/workflows/publish.yml` | On every push to `main`: build each can for Linux (amd64, arm64) and macOS (Apple silicon), push it to `ghcr.io/OWNER/NAME`, sign it, make the catalog, sign it, check it, publish it on Pages. |
| `.github/get-cant.sh` | Installs `cant` from a cantainer commit, until the `cant` this needs (0.0.51) is released. |

## Make it yours

1. *Use this template*, then in the new repository's **Settings → Pages**, set the source to
   **GitHub Actions**.
2. Replace `recipes/jq` with your own recipes (the
   [Canfile reference](https://cantainer.github.io/cantainer/latest/reference/canfile/)), and
   lock each one: `cant build --lock recipes/NAME/Canfile`. Commit the Canfile with its lock.
3. Set `CATALOG_NAME` in `publish.yml`, and push.
4. After the first run, make each package public (**Packages → NAME → Package settings →
   Change visibility**), so anyone can pull it without a token.

## Running its cans

A catalog only helps people find cans: adding a source trusts nothing. To run these cans, a
user trusts their signer in `~/.config/cantainer/policy.toml`:

```toml
[[trust]]
match    = "ghcr.io/arieradle/*"
identity = "https://github.com/arieradle/cans-template/.github/workflows/publish.yml@refs/heads/main"
issuer   = "https://token.actions.githubusercontent.com"
```

Then `canx arieradle/jq --version` pulls the can, checks its signature, asks to approve what
it may do, and runs it.

Signing happens in this repository's own workflow file on purpose: a keyless signature names
the workflow that ran the job, so a shared reusable workflow would sign everyone's cans with
the same name.

The recipes' programs keep their own licenses (jq: MIT). This repository's own files are
under MIT OR Apache-2.0, like Cantainer.
