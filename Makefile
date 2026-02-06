.PHONY: up down destroy logs build

# Inicia Ollama via Docker
up:
	@docker network create network_ai 2>/dev/null || true
	@if command -v nvidia-smi >/dev/null 2>&1; then \
		echo "GPU detectada - iniciando com suporte GPU"; \
		docker run -d --name ollama --network network_ai \
			-p 0.0.0.0:11434:11434 \
			-v ollama:/root/.ollama \
			--gpus all \
			-e OLLAMA_HOST=0.0.0.0:11434 \
			--restart unless-stopped \
			ollama/ollama:latest || docker compose up -d; \
	else \
		echo "Iniciando sem GPU (CPU-only)"; \
		docker compose up -d; \
	fi
	@echo "Ollama rodando via Docker na porta 11434"

# Para Ollama via Docker
down:
	@docker stop ollama 2>/dev/null || true
	@docker rm ollama 2>/dev/null || true
	@docker compose down 2>/dev/null || true

# Destrói Ollama e remove volumes
destroy:
	@docker stop ollama 2>/dev/null || true
	@docker rm ollama 2>/dev/null || true
	@docker compose down -v 2>/dev/null || true
	@docker volume rm ollama 2>/dev/null || true
	@echo "Ollama destruído completamente"

# Ver logs do Ollama em tempo real
logs:
	@docker logs -f ollama 2>/dev/null || docker compose logs -f ollama


# Acessa o shell do container Ollama
exec:
	@until docker ps --filter "name=ollama" --filter "status=running" --format "{{.Names}}" | grep -q "^ollama$$"; do \
		echo "Aguardando container Ollama estar rodando..."; \
		sleep 1; \
	done
	@docker exec -it ollama bash