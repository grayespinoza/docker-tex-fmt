FROM alpine:3.23.4 AS base

ARG TEX_FMT_VERSION=v0.5.7

RUN apk add --no-cache curl tar

RUN \
  curl -fsSL -o \
    /tmp/tex-fmt.tar.gz \
    https://github.com/WGUNDERWOOD/tex-fmt/releases/download/${TEX_FMT_VERSION}/tex-fmt-x86_64-alpine.tar.gz && \
    tar -xzf /tmp/tex-fmt.tar.gz -C /tmp

FROM alpine:3.23.4

COPY --from=base /tmp/tex-fmt /usr/local/bin/tex-fmt
RUN chmod +x /usr/local/bin/tex-fmt
ENTRYPOINT ["tex-fmt"]
