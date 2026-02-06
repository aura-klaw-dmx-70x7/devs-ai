.PHONY: build up down logs destroy exec validate-network

# Cria imagem Docker do clawdbot
build:
	@docker build -t clawdbot .
	@echo "Imagem clawdbot criada com sucesso"

# Inicia container do clawdbot
up:
	@docker network create network_ai 2>/dev/null || true
	@docker stop clawdbot 2>/dev/null || true
	@docker rm clawdbot 2>/dev/null || true
	@docker compose down 2>/dev/null || true
	@docker compose up -d --build
	@echo "Clawdbot rodando na porta 18790"

# Para o container do clawdbot
down:
	@docker compose down
	@echo "Clawdbot parado"

# Ver logs do clawdbot em tempo real
logs:
	@docker compose logs -f

# Destrói container e imagem do clawdbot
destroy:
	@docker compose down -v
	@docker rmi clawdbot 2>/dev/null || true
	@echo "Clawdbot destruído completamente"

# Acessa o shell do container
exec:
	@until docker ps --filter "name=clawdbot" --filter "status=running" --format "{{.Names}}" | grep -q "^clawdbot$$"; do \
		echo "Aguardando container estar rodando..."; \
		sleep 1; \
	done
	@docker exec -it clawdbot bash

# Valida rede Docker entre Ollama e OpenClaw
validate-network:
	@./validate-network.sh
