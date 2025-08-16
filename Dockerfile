FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies
RUN apt-get update && apt-get install -y \
  curl wget ca-certificates openssl jq libleveldb-dev libssl-dev \
  && rm -rf /var/lib/apt/lists/*

# Working directory and TMPDIR fix
WORKDIR /app
ENV TMPDIR=/app/.tmp
RUN mkdir -p /app/.tmp

# Download Datagram binary
RUN curl -L -o datagram https://github.com/Datagram-Group/datagram-cli-release/releases/latest/download/datagram-cli-x86_64-linux && \
    chmod +x datagram

# Copy entrypoint
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

# Optional: Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD pgrep datagram || exit 1

ENTRYPOINT ["/app/entrypoint.sh"]

