# Modelos Ollama - Especificações e Recomendações

## Especificações da Máquina

### Hardware
- **CPU:** AMD Ryzen 7 5800X (8 cores, 16 threads)
- **RAM:** 31GB total (~21GB disponível)
- **GPU:** NVIDIA GeForce RTX 3060 Ti (8GB VRAM, ~7.2GB livre)
- **Driver:** 580.119.02
- **CUDA:** 13.0
- **Arquitetura:** x86_64

### Capacidades
- ✅ Aceleração GPU disponível
- ✅ 8GB VRAM para modelos (com offload para RAM se necessário)
- ✅ ~21GB RAM disponível para modelos
- ✅ Modelos até 14B cabem totalmente na GPU
- ✅ Modelos maiores (32B+) podem usar GPU + RAM

---

## Modelos Recomendados

### 🥇 Para Codificação com Thinking (Recomendado)

#### 1. DeepSeek R1 14B
**Melhor equilíbrio qualidade/performance**

- **VRAM necessária:** ~8GB (cabe na GPU)
- **RAM necessária:** ~16GB (com GPU offload)
- **Thinking:** ✅ Completo
- **Código:** ⭐⭐⭐⭐⭐
- **Velocidade:** ⭐⭐⭐⭐⭐ (com GPU)
- **Status:** ✅ Compatível - Otimizado para GPU

**Instalação:**
```bash
# Iniciar Ollama
make up

# Baixar modelo
docker exec -it ollama ollama pull deepseek-r1:14b

# Testar
docker exec -it ollama ollama run deepseek-r1:14b
```

**Uso via API:**
```bash
curl http://localhost:11434/api/generate -d '{
  "model": "deepseek-r1:14b",
  "prompt": "Crie uma função Python para calcular fibonacci com memoização",
  "stream": false
}'
```

---

#### 2. DeepSeek R1 8B
**Melhor para velocidade**

- **VRAM necessária:** ~5GB (cabe na GPU)
- **RAM necessária:** ~8GB
- **Thinking:** ✅ Completo
- **Código:** ⭐⭐⭐⭐
- **Velocidade:** ⭐⭐⭐⭐⭐ (muito rápido com GPU)
- **Status:** ✅ Compatível - Excelente para GPU

**Instalação:**
```bash
docker exec -it ollama ollama pull deepseek-r1:8b
docker exec -it ollama ollama run deepseek-r1:8b
```

---

#### 3. Qwen3 14B
**Alternativa com thinking**

- **VRAM necessária:** ~8GB (cabe na GPU)
- **RAM necessária:** ~16GB
- **Thinking:** ✅ Completo
- **Código:** ⭐⭐⭐⭐⭐
- **Contexto:** 256K tokens
- **Velocidade:** ⭐⭐⭐⭐⭐ (com GPU)
- **Status:** ✅ Compatível - Otimizado para GPU

**Instalação:**
```bash
docker exec -it ollama ollama pull qwen3:14b
docker exec -it ollama ollama run qwen3:14b
```

---

### 🥈 Para Codificação Pura (Sem Thinking)

#### 4. Qwen2.5-Coder 14B
**Especializado em código**

- **VRAM necessária:** ~8GB (cabe na GPU)
- **RAM necessária:** ~12GB
- **Thinking:** ❌ Não
- **Código:** ⭐⭐⭐⭐⭐
- **Contexto:** 32K tokens
- **Velocidade:** ⭐⭐⭐⭐⭐ (com GPU)
- **Status:** ✅ Compatível - Excelente para GPU

**Instalação:**
```bash
docker exec -it ollama ollama pull qwen2.5-coder:14b
docker exec -it ollama ollama run qwen2.5-coder:14b
```

---

#### 5. DeepSeek-Coder 6.7B
**Leve e rápido**

- **RAM necessária:** ~6GB
- **Thinking:** ❌ Não
- **Código:** ⭐⭐⭐⭐
- **Velocidade:** ⭐⭐⭐⭐⭐
- **Status:** ✅ Compatível

**Instalação:**
```bash
docker exec -it ollama ollama pull deepseek-coder:6.7b
docker exec -it ollama ollama run deepseek-coder:6.7b
```

---

### ⚠️ Modelos no Limite

#### 6. DeepSeek R1 32B
**Máxima qualidade**

- **VRAM necessária:** ~16GB (usa GPU + RAM)
- **RAM necessária:** ~20GB
- **Thinking:** ✅ Completo
- **Código:** ⭐⭐⭐⭐⭐
- **Velocidade:** ⭐⭐⭐⭐ (com GPU offload)
- **Status:** ✅ Compatível - Usa GPU + RAM

**Instalação:**
```bash
docker exec -it ollama ollama pull deepseek-r1:32b
```

**Nota:** Com GPU, o modelo usa offload automático (parte na GPU, parte na RAM) para melhor performance.

---

## Comparação de Modelos

| Modelo | VRAM | RAM | Thinking | Código | Velocidade | Recomendação |
|--------|------|-----|----------|--------|------------|--------------|
| **DeepSeek R1 14B** | 8GB | 16GB | ✅ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | 🥇 Melhor equilíbrio |
| **DeepSeek R1 8B** | 5GB | 8GB | ✅ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | 🥈 Mais rápido |
| **Qwen3 14B** | 8GB | 16GB | ✅ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | 🥈 Alternativa |
| **Qwen2.5-Coder 14B** | 8GB | 12GB | ❌ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | 🥉 Melhor código |
| **DeepSeek-Coder 6.7B** | 4GB | 6GB | ❌ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | 🥉 Mais leve |
| **DeepSeek R1 32B** | 16GB* | 20GB | ✅ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | 🥉 Máxima qualidade |

*Usa GPU + RAM com offload automático

---

## Instalação Completa no Docker

### Passo 1: Verificar suporte GPU no Docker
```bash
# Verificar se nvidia-container-toolkit está instalado
docker run --rm --gpus all nvidia/cuda:13.0-base-ubuntu22.04 nvidia-smi
```

### Passo 2: Iniciar Ollama
```bash
make up
```

### Passo 3: Verificar se está rodando e usando GPU
```bash
docker ps | grep ollama
curl http://localhost:11434/api/tags
# Verificar uso de GPU
nvidia-smi
```

### Passo 4: Baixar modelo recomendado
```bash
# Opção 1: DeepSeek R1 14B (recomendado)
docker exec -it ollama ollama pull deepseek-r1:14b

# Opção 2: Para velocidade
docker exec -it ollama ollama pull deepseek-r1:8b

# Opção 3: Para código puro
docker exec -it ollama ollama pull qwen2.5-coder:14b
```

### Passo 5: Listar modelos instalados
```bash
docker exec -it ollama ollama list
```

### Passo 6: Testar modelo
```bash
docker exec -it ollama ollama run deepseek-r1:14b
```

---

## Uso Prático

### Via CLI (interativo)
```bash
docker exec -it ollama ollama run deepseek-r1:14b
```

### Via API (programático)
```bash
curl http://localhost:11434/api/generate -d '{
  "model": "deepseek-r1:14b",
  "prompt": "Escreva uma função Python para validar CPF",
  "stream": false
}'
```

### Via API (streaming)
```bash
curl http://localhost:11434/api/generate -d '{
  "model": "deepseek-r1:14b",
  "prompt": "Explique o padrão Strategy em Python",
  "stream": true
}'
```

### Chat via API
```bash
curl http://localhost:11434/api/chat -d '{
  "model": "deepseek-r1:14b",
  "messages": [
    {
      "role": "user",
      "content": "Crie uma classe Python para gerenciar cache"
    }
  ],
  "stream": false
}'
```

---

## Gerenciamento

### Ver modelos instalados
```bash
docker exec -it ollama ollama list
```

### Remover modelo
```bash
docker exec -it ollama ollama rm nome-do-modelo
```

### Ver informações do modelo
```bash
docker exec -it ollama ollama show deepseek-r1:14b
```

### Ver logs do Ollama
```bash
# Via Makefile (recomendado)
make logs

# Ou diretamente
docker logs -f ollama
```

Os logs mostram em tempo real:
- Requisições recebidas
- Respostas do agente/modelo
- Processo de thinking (se o modelo suportar)
- Erros e avisos
- Uso de GPU/CPU

---

## Recomendações Finais

### Para desenvolvimento diário:
**DeepSeek R1 14B** - Melhor equilíbrio entre qualidade de código, thinking e performance.

### Para velocidade:
**DeepSeek R1 8B** - Mais rápido, ainda com thinking completo.

### Para código puro (sem thinking):
**Qwen2.5-Coder 14B** - Especializado em código, excelente performance.

### Para projetos leves:
**DeepSeek-Coder 6.7B** - Mais leve, rápido, bom para tarefas simples.

---

## Notas Importantes

1. **GPU:** Com RTX 3060 Ti (8GB), modelos até 14B cabem totalmente na GPU para máxima velocidade.
2. **Offload:** Modelos maiores (32B+) usam offload automático (GPU + RAM) para melhor performance.
3. **RAM:** Deixe sempre ~3-5GB livres para o sistema operacional.
4. **Thinking:** Modelos com thinking mostram o processo de raciocínio, útil para debugging e aprendizado.
5. **Contexto:** Modelos maiores geralmente têm contexto maior, útil para código complexo.
6. **Primeira execução:** O primeiro uso pode ser mais lento enquanto o modelo carrega na memória.
7. **Docker GPU:** Certifique-se de que o Docker está configurado para usar GPU (nvidia-container-toolkit instalado).
