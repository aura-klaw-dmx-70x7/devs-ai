FROM nvidia/cuda:12.0.0-runtime-ubuntu22.04

# Evita prompts interativos
ENV DEBIAN_FRONTEND=noninteractive

# Atualiza e instala dependências básicas
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    git \
    bash \
    nano \
    python3 \
    && rm -rf /var/lib/apt/lists/*

# Instala Node.js 22 (requerido pelo OpenClaw)
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && \
    apt-get install -y nodejs

# Instala OpenClaw globalmente via npm
RUN npm install -g openclaw@latest

# Cria alias clawdbot -> openclaw
RUN ln -sf /usr/bin/openclaw /usr/local/bin/clawdbot

# Diretório de trabalho
WORKDIR /app

# Script de inicialização do gateway
RUN echo '#!/bin/bash\n\
# Inicia o gateway do OpenClaw em background\n\
openclaw gateway start &\n\
# Mantém o container rodando\n\
wait' > /start.sh && chmod +x /start.sh

# Expor a porta da Web UI
EXPOSE 18789

# Inicia o gateway do OpenClaw
CMD ["/start.sh"]
