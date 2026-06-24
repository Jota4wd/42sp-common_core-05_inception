FROM debian:bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    redis-server \
    && rm -rf /var/lib/apt/lists/*

# Copy custom Redis configuration
COPY conf/redis.conf /etc/redis/redis.conf

# Create redis data directory
RUN mkdir -p /data && chown redis:redis /data

EXPOSE 6379

CMD ["redis-server", "/etc/redis/redis.conf"]
