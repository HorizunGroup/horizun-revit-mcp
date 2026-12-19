# SignPath onboarding — retired

This runbook is retained only to document a superseded release design.

> **Superseded twice.** The "remain unsigned" decision below was itself replaced:
> since v4.0.1 releases are signed with Authenticode by HORIZUN GROUP S.A.S. with a
> Certum certificate, not through SignPath. Current rules:
> [CODE-SIGNING-POLICY.md](../CODE-SIGNING-POLICY.md).

On 2026-08-25 the owner decided that Horizun public Windows releases will remain
unsigned, including version 1.0 and later. The tagged workflow no longer submits
SignPath requests, consumes SignPath credentials, or waits for a public signing
identity.

The active controls are defined in:

- [the code-signing policy](../CODE-SIGNING-POLICY.md);
- [the executable release policy](RELEASE-POLICY.md); and
- [production readiness](production-readiness.md).

Do not provision `SIGNPATH_*` variables or credentials for this repository.
Local self-signing remains an explicit machine-owner convenience for Revit trust;
it is not part of public release production.
