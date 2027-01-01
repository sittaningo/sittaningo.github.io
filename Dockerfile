FROM rocker/rstudio

RUN apt update && apt install -y \
    openssh-client libxt-dev curl ca-certificates xz-utils

# Package Cahce & Permission
RUN cd /home/rstudio && mkdir .cache .cache/R .cache/R/renv && \
    chown rstudio:rstudio .cache .cache/R .cache/R/renv

# Typst (cv/cv.typ is compiled by pre-render in _quarto.yml)
ARG TYPST_VERSION=0.10.0
RUN set -e; \
    case "$(dpkg --print-architecture)" in \
        arm64) target=aarch64-unknown-linux-musl; \
               sha=eba563cc1bc7da756e5d77ccf5a9e2c1345463143737bb80d94b4b7d15a7625f ;; \
        amd64) target=x86_64-unknown-linux-musl; \
               sha=d3e1f266186f9a130762283bc8907abebc63267f08bd03a3366f79527ba95ad9 ;; \
        *) echo "unsupported architecture" >&2; exit 1 ;; \
    esac; \
    curl -fsSL -o /tmp/typst.tar.xz \
        "https://github.com/typst/typst/releases/download/v${TYPST_VERSION}/typst-${target}.tar.xz"; \
    echo "${sha}  /tmp/typst.tar.xz" | sha256sum -c -; \
    tar -xJf /tmp/typst.tar.xz -C /tmp; \
    install -m 0755 "/tmp/typst-${target}/typst" /usr/local/bin/typst; \
    rm -rf /tmp/typst*; \
    typst --version

# Claude Code (signed apt repository) and its sandbox dependencies
RUN set -e; \
    apt-get update; \
    apt-get install -y gnupg bubblewrap socat; \
    install -d -m 0755 /etc/apt/keyrings; \
    curl -fsSL https://downloads.claude.ai/keys/claude-code.asc -o /etc/apt/keyrings/claude-code.asc; \
    gpg --show-keys --with-colons /etc/apt/keyrings/claude-code.asc \
        | grep -q '^fpr:.*:31DDDE24DDFAB679F42D7BD2BAA929FF1A7ECACE:'; \
    echo "deb [signed-by=/etc/apt/keyrings/claude-code.asc] https://downloads.claude.ai/claude-code/apt/stable stable main" \
        > /etc/apt/sources.list.d/claude-code.list; \
    apt-get update; \
    apt-get install -y claude-code; \
    install -d -o rstudio -g rstudio -m 0700 /home/rstudio/.claude; \
    claude --version

# data/ is blocked here: root-owned managed settings override user and project settings
RUN install -d -m 0755 /etc/claude-code
COPY .devcontainer/claude/managed-settings.json /etc/claude-code/managed-settings.json
RUN chmod 0644 /etc/claude-code/managed-settings.json
