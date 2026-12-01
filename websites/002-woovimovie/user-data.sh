#!/bin/bash

set -euxo pipefail

echo "========================================="
echo "Starting Laravel server setup"
echo "========================================="

# ------------------------------------------------------------
# System update
# ------------------------------------------------------------

dnf update -y

# ------------------------------------------------------------
# Basic packages
# DO NOT install curl - AL2023 already has curl-minimal
# ------------------------------------------------------------

dnf install -y \
    wget \
    unzip \
    git \
    tar \
    gzip \
    vim \
    policycoreutils-python-utils

# ------------------------------------------------------------
# Nginx
# ------------------------------------------------------------

dnf install -y nginx

# ------------------------------------------------------------
# PHP 8.1
# Amazon Linux 2023 uses php8.1-* package names
# ------------------------------------------------------------

dnf install -y \
    php8.1 \
    php8.1-cli \
    php8.1-common \
    php8.1-fpm \
    php8.1-mysqlnd \
    php8.1-pdo \
    php8.1-gd \
    php8.1-mbstring \
    php8.1-xml \
    php8.1-bcmath \
    php8.1-zip \
    php8.1-opcache \
    php8.1-intl

# ------------------------------------------------------------
# Verify PHP installation
# ------------------------------------------------------------

php -v
php -m

# ------------------------------------------------------------
# Composer
# ------------------------------------------------------------

cd /tmp

curl -fsSL https://getcomposer.org/installer -o composer-setup.php

php composer-setup.php \
    --install-dir=/usr/local/bin \
    --filename=composer

rm -f composer-setup.php

composer --version

# ------------------------------------------------------------
# PHP-FPM configuration
# ------------------------------------------------------------

sed -i 's/^user = .*/user = nginx/' /etc/php-fpm.d/www.conf
sed -i 's/^group = .*/group = nginx/' /etc/php-fpm.d/www.conf

sed -i 's|^listen = .*|listen = /run/php-fpm/www.sock|' \
    /etc/php-fpm.d/www.conf

sed -i 's/^;listen.owner = .*/listen.owner = nginx/' \
    /etc/php-fpm.d/www.conf

sed -i 's/^;listen.group = .*/listen.group = nginx/' \
    /etc/php-fpm.d/www.conf

# ------------------------------------------------------------
# Laravel directories
# ------------------------------------------------------------

mkdir -p /var/www
mkdir -p /var/www/deploy
mkdir -p /var/www/laravel

# ------------------------------------------------------------
# Nginx configuration
# ------------------------------------------------------------

cat > /etc/nginx/conf.d/laravel.conf <<'NGINX'
server {
    listen 80;
    listen [::]:80;

    server_name _;

    root /var/www/laravel/public;
    index index.php index.html;

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    location ~ \.php$ {
        try_files $uri =404;

        include fastcgi_params;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;

        fastcgi_pass unix:/run/php-fpm/www.sock;
    }

    location ~ /\.(?!well-known).* {
        deny all;
    }

    client_max_body_size 100M;
}
NGINX

# Remove default configuration if present
rm -f /etc/nginx/conf.d/default.conf

# ------------------------------------------------------------
# Permissions
# ------------------------------------------------------------

chown -R nginx:nginx /var/www

chmod 755 /var/www
chmod 755 /var/www/deploy
chmod 755 /var/www/laravel

# ------------------------------------------------------------
# Start services
# ------------------------------------------------------------

systemctl enable php-fpm
systemctl enable nginx

systemctl restart php-fpm
systemctl restart nginx

# ------------------------------------------------------------
# Verification
# ------------------------------------------------------------

echo "----- PHP -----"
php -v

echo "----- PHP-FPM -----"
systemctl --no-pager status php-fpm

echo "----- Nginx -----"
systemctl --no-pager status nginx

echo "----- Listening ports -----"
ss -lntp

echo "----- HTTP test -----"
curl -I http://localhost/ || true

echo "========================================="
echo "Laravel server preparation completed"
echo "========================================="