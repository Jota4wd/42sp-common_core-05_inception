FROM debian:bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    && rm -rf /var/lib/apt/lists/*

# Copy static site files
COPY site/ /var/www/static/

WORKDIR /var/www/static

EXPOSE 8081

CMD ["python3", "-m", "http.server", "8081", "--bind", "0.0.0.0"]
