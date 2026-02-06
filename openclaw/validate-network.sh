#!/bin/bash
# Script de validação da rede Docker entre Ollama e OpenClaw

echo "=== Validação de Rede Docker ==="
echo ""

# Verificar se os containers estão rodando
echo "1. Verificando containers:"
OLLAMA_RUNNING=$(docker ps --filter "name=ollama" --filter "status=running" --format "{{.Names}}" | grep -q "^ollama$" && echo "✅" || echo "❌")
CLAWDBOT_RUNNING=$(docker ps --filter "name=clawdbot" --filter "status=running" --format "{{.Names}}" | grep -q "^clawdbot$" && echo "✅" || echo "❌")

echo "   Ollama: $OLLAMA_RUNNING"
echo "   Clawdbot: $CLAWDBOT_RUNNING"
echo ""

# Verificar rede
echo "2. Verificando rede 'network_ai':"
if docker network inspect network_ai > /dev/null 2>&1; then
    echo "   ✅ Rede 'network_ai' existe"
    
    # Verificar se containers estão na rede
    OLLAMA_IN_NETWORK=$(docker network inspect network_ai --format '{{range .Containers}}{{.Name}} {{end}}' | grep -q "ollama" && echo "✅" || echo "❌")
    CLAWDBOT_IN_NETWORK=$(docker network inspect network_ai --format '{{range .Containers}}{{.Name}} {{end}}' | grep -q "clawdbot" && echo "✅" || echo "❌")
    
    echo "   Ollama na rede: $OLLAMA_IN_NETWORK"
    echo "   Clawdbot na rede: $CLAWDBOT_IN_NETWORK"
else
    echo "   ❌ Rede 'network_ai' não existe"
    echo "   Execute: docker network create network_ai"
fi
echo ""

# Testar conectividade
echo "3. Testando conectividade HTTP:"
if docker exec clawdbot curl -s --connect-timeout 2 http://ollama:11434/api/tags > /dev/null 2>&1; then
    echo "   ✅ Clawdbot consegue acessar Ollama via HTTP"
    echo "   📡 URL: http://ollama:11434/api/tags"
else
    echo "   ❌ Falha na conectividade HTTP"
fi
echo ""

# Verificar DNS
echo "4. Verificando resolução DNS:"
if docker exec clawdbot getent hosts ollama > /dev/null 2>&1; then
    OLLAMA_IP=$(docker exec clawdbot getent hosts ollama | awk '{print $1}')
    echo "   ✅ DNS resolvendo 'ollama' -> $OLLAMA_IP"
else
    echo "   ❌ DNS não está resolvendo 'ollama'"
fi
echo ""

# Verificar configuração do OpenClaw
echo "5. Verificando configuração do OpenClaw:"
if docker exec clawdbot test -f /root/.openclaw/openclaw.json; then
    OLLAMA_CONFIGURED=$(docker exec clawdbot cat /root/.openclaw/openclaw.json | python3 -c "import json, sys; d=json.load(sys.stdin); print('✅' if 'ollama' in d.get('models', {}).get('providers', {}) else '❌')" 2>/dev/null || echo "❌")
    echo "   Ollama configurado: $OLLAMA_CONFIGURED"
    
    BASE_URL=$(docker exec clawdbot cat /root/.openclaw/openclaw.json | python3 -c "import json, sys; d=json.load(sys.stdin); print(d.get('models', {}).get('providers', {}).get('ollama', {}).get('baseUrl', 'não configurado'))" 2>/dev/null || echo "erro")
    echo "   Base URL: $BASE_URL"
else
    echo "   ⚠️  Arquivo de configuração não encontrado"
fi
echo ""

echo "=== Validação Completa ==="
