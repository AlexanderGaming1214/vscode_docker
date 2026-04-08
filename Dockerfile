FROM codercom/code-server:latest

USER root

# Tools installieren
RUN apt-get update && apt-get install -y \
    git \
    python3 \
    python3-pip \
    curl \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Workspace
RUN mkdir -p /home/coder/workspace
WORKDIR /home/coder/workspace

# Kein Passwort (für Render)
ENV PASSWORD=""

EXPOSE 8080

CMD ["dumb-init", "code-server", "--bind-addr", "0.0.0.0:8080", "--auth", "none", "/home/coder/workspace"]
