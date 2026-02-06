# OpenClaw - Clawdbot

Container Docker para o projeto OpenClaw com suporte a GPU NVIDIA.

## Pré-requisitos

- Docker instalado
- Docker Compose instalado
- **GPU:** NVIDIA com nvidia-container-toolkit (opcional, mas recomendado)
  - Verificar: `docker run --rm --gpus all nvidia/cuda:base nvidia-smi`
- Rede Docker `network_ai` criada (criada automaticamente pelo `make up`)

## Instalação e Uso

### Construir a imagem

```bash
make build
```

### Iniciar o container

```bash
make up
```

Isso cria automaticamente a rede `network_ai` (se não existir) e inicia o clawdbot na porta `18790` com acesso público.

### Parar o container

```bash
make down
```

### Destruir container e imagem

```bash
make destroy
```

Remove o container e a imagem Docker completamente.

### Ver logs em tempo real

```bash
make logs
```

### Acessar o shell do container

```bash
make exec
```

Ou diretamente:

```bash
docker exec -it clawdbot bash
```

## Gerenciamento de Dispositivos

### Listar dispositivos conectados

Para ver dispositivos pendentes e pareados:

```bash
docker exec -it clawdbot clawdbot devices list
```

Isso mostra:
- **Pending**: Requisições de pareamento aguardando aprovação
- **Paired**: Dispositivos já aprovados e conectados

### Aprovar dispositivo pendente

Quando há requisições pendentes, você precisa aprová-las manualmente:

```bash
docker exec -it clawdbot clawdbot devices approve <request-id>
```

O `request-id` pode ser encontrado na coluna "Request" ao executar `devices list`.

**Exemplo:**
```bash
# Listar dispositivos
docker exec -it clawdbot clawdbot devices list

# Aprovar dispositivo pendente (use o ID da coluna Request)
docker exec -it clawdbot clawdbot devices approve 20514791-f6ca-43ce-bce3-d69d23c20812
```

**Nota:** Dispositivos precisam ser aprovados antes de poderem usar o OpenClaw. Isso é uma medida de segurança do gateway.

## Verificação

### Verificar se está rodando:

```bash
docker ps | grep clawdbot
docker network inspect network_ai
```

### Verificar status do container:

```bash
docker ps -a | grep clawdbot
```

## Configuração

- **Porta:** `18790` (host) → `18789` (container)
- **Rede:** `network_ai` (compartilhada com outros serviços)
- **GPU:** Suporte automático quando NVIDIA está disponível
- **Restart:** Manual (não reinicia automaticamente)

## Estrutura

- `Dockerfile` - Imagem base NVIDIA CUDA 12.0 com Ubuntu 22.04
- `docker-compose.yml` - Configuração do serviço
- `Makefile` - Comandos de gerenciamento

## Comandos Disponíveis

| Comando | Descrição |
|---------|-----------|
| `make build` | Constrói a imagem Docker |
| `make up` | Inicia o container |
| `make down` | Para o container |
| `make logs` | Mostra logs em tempo real |
| `make exec` | Acessa o shell do container |
| `make destroy` | Remove container e imagem |
| `make validate-network` | Valida rede Docker entre serviços |

### Comandos OpenClaw (dentro do container)

| Comando | Descrição |
|---------|-----------|
| `clawdbot devices list` | Lista dispositivos pendentes e pareados |
| `clawdbot devices approve <id>` | Aprova um dispositivo pendente |
