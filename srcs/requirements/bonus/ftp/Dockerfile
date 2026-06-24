FROM debian:bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    vsftpd \
    && rm -rf /var/lib/apt/lists/*

# Copy vsftpd configuration
COPY conf/vsftpd.conf /etc/vsftpd.conf

# Copy setup script
COPY tools/ftp_setup.sh /usr/local/bin/ftp_setup.sh
RUN chmod +x /usr/local/bin/ftp_setup.sh

# Create necessary directories
RUN mkdir -p /var/www/html \
    && mkdir -p /var/run/vsftpd/empty

EXPOSE 21 30000-30009

ENTRYPOINT ["ftp_setup.sh"]
