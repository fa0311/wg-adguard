FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
ENV USER=root

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl iptables  \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /opt/adguard-cli \
    && touch /opt/adguard-cli/.nosymlink \
    && curl -fsSL https://raw.githubusercontent.com/AdguardTeam/AdGuardCLI/release/install.sh -o /tmp/install.sh \
    && sh /tmp/install.sh -v -o /opt/adguard-cli \
    && ln -sf /opt/adguard-cli/adguard-cli /usr/local/bin/adguard-cli

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["sh", "/entrypoint.sh"]