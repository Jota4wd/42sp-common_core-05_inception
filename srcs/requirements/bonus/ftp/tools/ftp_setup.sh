#!/bin/bash
set -e

# Create FTP user if it doesn't exist
if ! id "${FTP_USER}" &>/dev/null; then
    echo "[Inception] Creating FTP user: ${FTP_USER}"
    useradd -m -d /var/www/html -s /bin/bash "${FTP_USER}"
    echo "${FTP_USER}:${FTP_PASSWORD}" | chpasswd
    chown -R "${FTP_USER}:${FTP_USER}" /var/www/html
    echo "[Inception] FTP user created successfully."
else
    echo "[Inception] FTP user ${FTP_USER} already exists."
fi

echo "[Inception] Starting vsftpd..."
exec vsftpd /etc/vsftpd.conf
