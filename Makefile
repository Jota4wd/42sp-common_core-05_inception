NAME        = inception
LOGIN       = jose-cad
DATA_DIR    = /home/$(LOGIN)/data
DOCKER_CONF = srcs/docker-compose.yml
ENV_FILE    = srcs/.env

COMPOSE     = docker compose -f $(DOCKER_CONF) --env-file $(ENV_FILE)

GREEN       = \033[0;32m
RED         = \033[0;31m
RESET       = \033[0m

all: build up

build:
	@echo "$(GREEN)Preparando diretórios de dados em $(DATA_DIR)...$(RESET)"
	@mkdir -p $(DATA_DIR)/mariadb
	@mkdir -p $(DATA_DIR)/wordpress
	@$(COMPOSE) build

up:
	@echo "$(GREEN)Subindo containers do Inception...$(RESET)"
	@$(COMPOSE) up -d

down:
	@echo "$(RED)Parando e removendo containers...$(RESET)"
	@$(COMPOSE) down

stop:
	@$(COMPOSE) stop

start:
	@$(COMPOSE) start

status:
	@$(COMPOSE) ps

logs:
	@$(COMPOSE) logs -f

clean: down
	@echo "$(RED)Limpando imagens e redes não utilizadas...$(RESET)"
	@docker system prune -a --force

fclean: clean
	@echo "$(RED)Removendo volumes e dados persistentes em $(DATA_DIR)...$(RESET)"
	@docker volume rm $$(docker volume ls -q) 2>/dev/null || true
	@sudo rm -rf $(DATA_DIR)
	@echo "$(GREEN)Limpeza completa concluída.$(RESET)"

re: fclean all

.PHONY: all build up down stop start status logs clean fclean re
