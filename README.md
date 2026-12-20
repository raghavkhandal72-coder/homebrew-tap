# Homebrew tap — raghavkhandal72-coder

Open-source AI-agent / PQC developer tools by
[Raghav Khandal](https://github.com/raghavkhandal72-coder).

## Install

```sh
brew tap raghavkhandal72-coder/tap
brew install pqc-ast
brew install mcp-keepalive
brew install agent-security-suite
```

Until the first tagged releases are published, install from HEAD:

```sh
brew install --HEAD raghavkhandal72-coder/tap/pqc-ast
```

## Formulae

| Formula | What it is |
|---|---|
| `pqc-ast` | Tree-sitter AST scanner for quantum-vulnerable / weak crypto (SARIF + CycloneDX CBOM, MCP server mode) |
| `mcp-keepalive` | Crash-restart + session-rehydration proxy for MCP servers |
| `agent-security-suite` | `mcp-lock`, `pii-shield`, `env-ghost`, `slop-guard` |

## Maintainer notes

- Each formula's `sha256` is marked `TODO-REPLACE-AFTER-RELEASE`
  until the corresponding release tag exists; replace it with the
  real tarball hash (`shasum -a 256 <tag>.tar.gz`) and run
  `brew audit --strict --online` + `brew test` before announcing.
- Bump the `url` tag and `sha256` together on every release.
- Release artifacts themselves are attested; see "Verify a release"
  in each upstream repo README (`gh attestation verify`).
