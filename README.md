# Traefik for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/traefik-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/traefik-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/traefik-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/traefik-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/traefik-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/traefik-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/traefik-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/traefik-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/traefik-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/traefik-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/traefik-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/traefik-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18139/badge)](https://www.bestpractices.dev/projects/18139)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ftraefik%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/traefik-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ftraefik%2Fsupply-chain.json)](https://github.com/dgcosenza/traefik-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ftraefik%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/traefik-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/traefik-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/traefik-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/traefik-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/traefik-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/traefik-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/traefik-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/traefik-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/traefik-docker?label=version&logo=github)](https://github.com/dgcosenza/traefik-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/traefik-docker?label=released&logo=github)](https://github.com/dgcosenza/traefik-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/traefik-docker?logo=github)](https://github.com/dgcosenza/traefik-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/traefik?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/traefik)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/traefik/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/traefik)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/traefik-docker/pkgs/container/traefik)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/traefik-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/traefik/traefik/blob/master/LICENSE.md)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/traefik-docker?logo=github)](https://github.com/dgcosenza/traefik-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Web & Reverse Proxy):** Cloud-native edge router and dynamic reverse proxy (Traefik v3) that auto-discovers Docker and Kubernetes services, routes HTTP/TCP traffic, and provisions automatic TLS.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Traefik v3 OSS](https://traefik.io/traefik/) compiled from official source tarballs with embedded WebUI assets. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/traefik`](https://hub.docker.com/r/dgcosenza/traefik)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/traefik`](https://github.com/dgcosenza/traefik-docker/pkgs/container/traefik) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/traefik`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/traefik-docker`](https://github.com/dgcosenza/traefik-docker)
- **Upstream Application:** [`traefik/traefik`](https://traefik.io/traefik/) (`MIT`)

---

## Overview

`dgcosenza/traefik` compiles official SHA-256-verified Traefik v3 OSS source archives on `linux/amd64` and `linux/arm64`:

- **Secure-by-default config:** `api.insecure: false` by default, `ping` enabled on `:8080`, file provider watching `/etc/traefik/dynamic`, running as `USER traefik` (`1000:1000`) under `tini`.
- **Rootless & read-only rootfs ready:** Verified natively under `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Traefik | `3.8.3` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 97.6 MB, arm64: 91.7 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/traefik@sha256:a401147fdfae881408ce280d3ca58989fb1e886004cea4a688313d6bf311c1b0` |
| GHCR mirror | `ghcr.io/dgcosenza/traefik@sha256:a401147fdfae881408ce280d3ca58989fb1e886004cea4a688313d6bf311c1b0` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/traefik@sha256:a401147fdfae881408ce280d3ca58989fb1e886004cea4a688313d6bf311c1b0` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (22 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-12064`, `CVE-2026-137717`, `CVE-2026-144713`, `CVE-2026-144715`, `CVE-2026-146838` (+12 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/traefik`), **GHCR** (`ghcr.io/dgcosenza/traefik`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/traefik`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/traefik-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `3.8.2-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `3.8.2`) | Moving | Latest Debian 13 rebuild of that Traefik release. |
| `3` | Moving | Latest verified Traefik v3 build. |
| `latest` | Moving | Latest verified Traefik build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/traefik:3.8.2@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/traefik:3.8.2@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/traefik:3.8.2@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (`traefik healthcheck --ping` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (`traefik healthcheck --ping` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name traefik \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -v traefik_data:/data \
  -p 8000:8000 \
  dgcosenza/traefik:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/traefik-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8000/tcp` | Default unprivileged HTTP | Default sample `web` entryPoint |
| `8080/tcp` | Internal ping entryPoint | `/ping` healthcheck endpoint (`api.insecure: false`) |
| `80/tcp`, `443/tcp` | Standard HTTP/HTTPS | Mount custom `traefik.yml` + `--cap-add NET_BIND_SERVICE` |
| `/etc/traefik/traefik.yml` | Read-only static config | Main Traefik configuration |
| `/etc/traefik/dynamic` | Read-only dynamic config | Hot-reloaded routers, services, and middlewares |
| `/data` | Owner `traefik:traefik` (`1000:1000`) | ACME storage (`acme.json`) |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["/usr/local/bin/traefik", "healthcheck", "--ping"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/traefik-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/traefik:latest

gh attestation verify oci://ghcr.io/dgcosenza/traefik:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/traefik-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/traefik-docker.git
cd traefik-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/traefik:local \
  .

./tests/smoke.sh dgcosenza/traefik:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/traefik-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (Traefik):** `MIT` - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/traefik-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/traefik/traefik/blob/master/LICENSE.md).
