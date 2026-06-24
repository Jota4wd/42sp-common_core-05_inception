# Inception

> Um exercício de Administração de Sistemas usando Docker para criar uma infraestrutura virtualizada completa.

## 📋 Visão Geral

Este projeto configura uma infraestrutura com 3 containers Docker interconectados:

| Serviço | Função | Porta |
|---------|--------|-------|
| **NGINX** | Reverse proxy + TLS termination | 443 |
| **WordPress** | CMS + PHP-FPM | 9000 (interna) |
| **MariaDB** | Banco de dados | 3306 (interna) |

## 🏗️ Arquitetura

```
                 Internet
                    │
                    ▼
             ┌──────────────┐
             │    NGINX      │ :443 (TLSv1.2/1.3)
             │  (SSL/HTTPS)  │
             └──────┬───────┘
                    │ FastCGI :9000
                    ▼
             ┌──────────────┐
             │  WordPress   │
             │  + PHP-FPM   │
             └──────┬───────┘
                    │ TCP :3306
                    ▼
             ┌──────────────┐
             │   MariaDB    │
             │  (Database)  │
             └──────────────┘
```

## 🚀 Como Usar

### Pré-requisitos
- Docker e Docker Compose instalados
- Máquina Virtual (recomendado)

### Setup Inicial

1. **Configurar o domínio** (adicionar ao `/etc/hosts`):
   ```bash
   sudo sh -c 'echo "127.0.0.1 jose-cad.42.fr" >> /etc/hosts'
   ```

2. **Configurar credenciais** — editar `srcs/.env` com suas senhas.

3. **Build e start:**
   ```bash
   make
   ```

4. **Acessar:** https://jose-cad.42.fr

### Comandos Disponíveis

| Comando | Descrição |
|---------|-----------|
| `make` | Build + start de todos os containers |
| `make up` | Start dos containers |
| `make down` | Stop e remoção dos containers |
| `make stop` | Pausa os containers |
| `make start` | Resume os containers pausados |
| `make restart` | Reinicia os containers |
| `make logs` | Exibe os logs em tempo real |
| `make status` | Status dos containers |
| `make clean` | Para containers + limpa imagens |
| `make fclean` | Limpeza total (imagens, volumes, dados) |
| `make re` | Rebuild completo do zero |

---

## 🔒 Segurança

- TLS v1.2/v1.3 obrigatório (sem HTTP puro)
- Senhas em arquivo `.env` (excluído do Git)
- Containers isolados em rede Docker bridge
- Sem `network: host` ou `--link`
- Certificados SSL auto-gerados

## 📊 Comparações Técnicas

### Docker vs. Máquinas Virtuais

| Aspecto | Docker | VM |
|---------|--------|----|
| **Isolamento** | Nível de processo (namespaces) | Nível de hardware (hypervisor) |
| **Overhead** | Mínimo (compartilha kernel) | Significativo (OS completo) |
| **Startup** | Segundos | Minutos |
| **Tamanho** | MBs | GBs |
| **Portabilidade** | Imagens universais | Arquivos de disco grandes |
| **Segurança** | Menor isolamento | Isolamento mais forte |

### Volumes vs. Bind Mounts

| Aspecto | Volumes | Bind Mounts |
|---------|---------|-------------|
| **Gerenciamento** | Docker gerencia | Usuário gerencia |
| **Localização** | `/var/lib/docker/volumes/` | Qualquer path do host |
| **Portabilidade** | Alta (nomeados) | Depende do path |
| **Backup** | Via `docker volume` | Direto no filesystem |
| **Performance** | Otimizada pelo Docker | Direto no FS do host |
| **Uso neste projeto** | Sim (com driver_opts bind) | — |

### Rede de Container vs. Rede Host

| Aspecto | Container Network | Host Network |
|---------|-------------------|--------------|
| **Isolamento** | Rede isolada por bridge | Compartilha rede do host |
| **Segurança** | Mais seguro (sem exposição) | Menos seguro |
| **Comunicação** | Por nome do serviço (DNS) | localhost direto |
| **Portas** | Mapeamento explícito | Usa portas do host |
| **Uso neste projeto** | ✅ (bridge customizada) | ❌ (proibido) |
