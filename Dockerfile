# syntax=docker/dockerfile:1.7

ARG GO_BASE=golang:1.27.5-trixie@sha256:0927a69e8e51ee2a7c8a9eebd81faf0dc9b363f3192a7e84f8c9b41635565f3c
ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG TRAEFIK_VERSION=3.8.2
ARG TRAEFIK_SHA256=279b51c2a98afc5eb2abf25809e23b061d879ee93b74c606ea5f9bb262d9f4ad

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/traefik-docker"

# ---- Stage 1: compile Traefik v3 OSS from verified official src tarball ----
FROM ${GO_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TRAEFIK_VERSION
ARG TRAEFIK_SHA256
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

# hadolint ignore=DL3062
RUN set -eux; \
    curl -fsSL --retry 3 \
        "https://github.com/traefik/traefik/releases/download/v${TRAEFIK_VERSION}/traefik-v${TRAEFIK_VERSION}.src.tar.gz" \
        -o /tmp/traefik.src.tar.gz; \
    printf '%s  /tmp/traefik.src.tar.gz\n' "${TRAEFIK_SHA256}" | sha256sum -c -; \
    tar -xzf /tmp/traefik.src.tar.gz -C /src; \
    rm -f /tmp/traefik.src.tar.gz; \
    go get \
        golang.org/x/net@v0.65.0 \
        golang.org/x/crypto@v0.62.0 \
        golang.org/x/sys@v0.51.0 \
        go.opentelemetry.io/otel@v1.48.0 \
        go.opentelemetry.io/otel/log@v1.48.0 \
        go.opentelemetry.io/otel/metric@v1.48.0 \
        go.opentelemetry.io/otel/sdk@v1.48.0 \
        go.opentelemetry.io/otel/sdk/log@v1.48.0 \
        go.opentelemetry.io/otel/sdk/metric@v1.48.0 \
        go.opentelemetry.io/otel/trace@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlplog/otlploggrpc@v0.24.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlplog/otlploghttp@v0.24.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlpmetric/otlpmetricgrpc@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlpmetric/otlpmetrichttp@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlptrace@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracehttp@v1.48.0; \
    go mod tidy; \
    CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath \
        -ldflags="-s -w -X github.com/traefik/traefik/v3/pkg/version.Version=${TRAEFIK_VERSION} -X github.com/traefik/traefik/v3/pkg/version.Codename=cheddar" \
        -o /out/traefik ./cmd/traefik; \
    install -d /opt/notices; \
    install -m 0644 LICENSE.md /opt/notices/LICENSE.md

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        tini \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    groupadd --gid 1000 traefik; \
    useradd --uid 1000 --gid 1000 --home-dir /data --create-home --shell /usr/sbin/nologin traefik; \
    install -d -m 0755 /etc/traefik /etc/traefik/dynamic

COPY --from=builder /out/traefik /usr/local/bin/traefik
COPY --from=builder /opt/notices/ /usr/share/doc/traefik-notices/
COPY traefik.yml /etc/traefik/traefik.yml

RUN /usr/local/bin/traefik version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG TRAEFIK_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC

WORKDIR /data
VOLUME ["/data"]
EXPOSE 80/tcp 443/tcp 8000/tcp 8080/tcp

USER traefik

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["/usr/local/bin/traefik", "healthcheck", "--ping"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/traefik"]

LABEL org.opencontainers.image.title="Traefik v3 OSS (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Traefik v3 open-source reverse proxy compiled from official source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/traefik" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${TRAEFIK_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.traefik.upstream_version="${TRAEFIK_VERSION}"
