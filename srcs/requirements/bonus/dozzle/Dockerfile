# Estágio 1: Extrair o executável da imagem oficial do Dozzle
FROM amir20/dozzle:latest AS builder

# Estágio 2: A imagem real que a 42 vai avaliar, baseada estritamente em Debian
FROM debian:bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Copia O BINÁRIO já compilado do estágio 1 para a nossa imagem Debian
COPY --from=builder /dozzle /usr/local/bin/dozzle

EXPOSE 8082

CMD ["dozzle", "--addr", "0.0.0.0:8082", "--base", "/dozzle"]
