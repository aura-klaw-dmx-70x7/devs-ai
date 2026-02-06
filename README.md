# devs-ai

# Ollama via Docker

## Pré-requisitos

- Docker instalado
- Docker Compose instalado
- **GPU:** NVIDIA com nvidia-container-toolkit (se disponível)
  - Verificar: `docker run --rm --gpus all nvidia/cuda:base nvidia-smi`

## Instalação e Uso

### Subir Ollama

```bash
make up
```

Isso cria automaticamente a rede `network_ai` e inicia o Ollama na porta `11434` com acesso público.

### Parar Ollama

```bash
make down
```

### Destruir Ollama (remove volumes)

```bash
make destroy
```

### Ver logs do Ollama

```bash
make logs
```

Isso mostra os logs em tempo real, incluindo requisições, respostas do agente e erros.

## Verificação

### Verificar se está rodando:

```bash
docker ps | grep ollama
docker network inspect network_ai
```

### Testar acesso público:

```bash
curl http://localhost:11434/api/tags
```

## Acesso Público

O Ollama está configurado para aceitar conexões públicas na porta `11434`.

**Atenção:** Para acesso externo, certifique-se de:
- Configurar firewall para permitir porta 11434
- O docker-compose já está configurado com `0.0.0.0:11434`

## Modelos Recomendados

Veja [MODELOS.md](MODELOS.md) para especificações da máquina e modelos recomendados com thinking e para codificação.

## Uso

### Baixar modelos recomendados:

**Para codificação com thinking:**
```bash
docker exec -it ollama ollama pull deepseek-r1:14b
```

**Para codificação rápida:**
```bash
docker exec -it ollama ollama pull qwen2.5-coder:14b
```

**Para velocidade:**
```bash
docker exec -it ollama ollama pull deepseek-r1:8b
```

### Usar via API:

```bash
curl --location --request POST 'http://localhost:11434/api/generate' \
--header 'Content-Type: application/json' \
--data-raw '{
    "model": "qwen3:14b",
    "prompt": "Crie uma função Python para calcular fibonacci com memoização",
    "stream": false
}'
```

### Usar via CLI:

```bash
docker exec -it ollama ollama run deepseek-r1:14b
```

### Ver logs:

```bash
docker logs -f ollama
```
