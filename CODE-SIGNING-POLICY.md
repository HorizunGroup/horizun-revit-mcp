# Code-signing policy

Horizun Revit MCP is free and open-source software released under Apache-2.0.
This page states how its Windows releases are signed and how to check them.

## What is signed

Since **v4.0.1**, every public release is signed with **Authenticode** by
**HORIZUN GROUP S.A.S.**, with a publicly trusted code-signing certificate issued
by Certum (Asseco Data Systems) and an RFC 3161 timestamp, so the signature stays
valid after the certificate expires. Signed files:

- the Setup (`horizun-mcp-<version>-setup.exe`), its uninstaller and the
  temporary copy of itself that Setup runs from `%TEMP%`;
- the server, `horizun-mcp.exe` and `horizun-mcp.dll`;
- the Revit add-in of every supported year, `Horizun.Revit.dll`.

Third-party libraries keep the signature of their publisher (for example the
.NET runtime and Newtonsoft.Json). Some are not signed by their publisher.

Earlier history: v1.0 to v3.0.1 were published unsigned; v3.0.2 to v4.0.0 signed
only the Setup; v4.0.1 and later sign Setup and Horizun's own binaries.

## How to check a download

1. Right-click the file, **Properties → Digital Signatures**: the signer is
   `HORIZUN GROUP S.A.S.`, issued by `Certum Code Signing 2021 CA`, with a
   timestamp. In PowerShell:
   `Get-AuthenticodeSignature .\horizun-mcp-<version>-setup.exe` must report
   `Valid` and that signer.
2. Compare its SHA-256 with `SHA256SUMS.txt` from the same release
   ([installation guide](docs/INSTALL.md)). The hash proves the bytes are the
   ones published; the signature proves who published them.

A public release must never describe an invalid, expired, privately trusted or
self-signed signature as public trust. A file whose signature is not `Valid`,
not timestamped or not from HORIZUN GROUP S.A.S. is not an official release
file: do not run it, and report it as described below.

## Release controls

Every installable stable release must:

- originate at a protected `vX.Y.Z` tag matching the version in source;
- build the server and distinct add-ins against Revit 2023 through 2027;
- name one full clean commit in every owned binary and in `manifest.json`;
- build in CI without any signature: CI holds no signing key and asserts that
  every owned binary and Setup it produces is `NotSigned`. The CI record
  `package-hashes.json` says so (`authenticode = signed_after_ci`,
  `ci_build_signature = NotSigned`, `hashes_describe = ci_build_before_signing`):
  its hashes are those of the CI build, **before** the signature;
- sign after CI, outside it, with the Certum certificate: first the stage (own
  binaries), then Setup compiled from that signed stage;
- publish `SHA256SUMS.txt` computed over the signed assets exactly as attached
  to the release. That file, not `package-hashes.json`, is what checks a
  download. v6.0.0 attaches Setup, the `.mcpb`, `manifest.json` and
  `SHA256SUMS.txt`; it does not attach `package-hashes.json`, an SBOM or
  attestations;
- pass `scripts/verify-release.ps1 -RequireSigned`: every Horizun-owned PE file
  and Setup `Valid`, timestamped and signed by one certificate; and
- pass the exact installer, rollback and installed-byte verification chain and
  the live verification matrix for every supported Revit year.

The detailed mechanical gates are documented in
[`docs/RELEASE-POLICY.md`](docs/RELEASE-POLICY.md).

## The PowerShell bootstrap

`install-release.ps1` downloads Setup and `SHA256SUMS.txt` from the same release,
compares the hash, and launches Setup only when its Authenticode signature is
`Valid`, timestamped and from a certificate whose organisation (O=) is exactly
HORIZUN GROUP S.A.S.; any other state (HashMismatch, NotTrusted, another signer,
no timestamp) is refused. `-AllowUnsigned` is needed only to install an older
release whose Setup is unsigned, and it relaxes no check on a signed Setup.

## Local Revit trust

Source installs may create or reuse a local self-signing certificate only after
the machine owner explicitly chooses that workflow. Its sole purpose is to avoid
repeated Revit add-in security prompts on that machine for a build made from
source. It is local trust, is not a public publisher identity, and is never used
to build a public release.

## Team accountability

The Horizun Group organization owners are publicly accountable for releases:

- [`@pablo-horizun`](https://github.com/pablo-horizun)
- [`@isabela-horizun`](https://github.com/isabela-horizun)
- [`@daniela-horizun`](https://github.com/daniela-horizun)

All maintainers must use multi-factor authentication for GitHub. Release policy
and workflow files remain covered by repository CODEOWNERS.

## Privacy and system changes

Horizun does not collect analytics or transmit model data automatically. Network
operations happen only when the user explicitly requests them. The complete
policy is in [`docs/PRIVACY.md`](docs/PRIVACY.md).

The installer announces the paths, client configuration, scheduled completion
and uninstall behavior it changes. It never installs a trust root as part of a
public release.

## Incident response

Report a suspected release-policy violation or compromised artifact privately as
described in [`SECURITY.md`](SECURITY.md). Maintainers will suspend publication,
preserve the affected evidence and replace any compromised release assets.
