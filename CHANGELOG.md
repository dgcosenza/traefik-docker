# Changelog

All notable changes to `dgcosenza/traefik` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [3.8.2] - 2026-12-14

### Automated Daily Build
- Verified components: Traefik `3.8.2`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (13 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/traefik@sha256:120bfba221b2f6c84d73a8aafdcc3c3a8cb2e25d7af05530dbc2def74731c130` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
