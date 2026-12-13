FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV XDEBUG_MODE=off

RUN apt-get update && apt-get install -y --no-install-recommends \
    # PHP 8.3
    php8.3-cli \
    php8.3-common \
    php8.3-bcmath \
    php8.3-curl \
    php8.3-gd \
    php8.3-intl \
    php8.3-mbstring \
    php8.3-mysql \
    php8.3-pgsql \
    php8.3-redis \
    php8.3-sqlite3 \
    php8.3-xml \
    php8.3-zip \
    php8.3-opcache \
    php8.3-xdebug \
    composer \
    \
    # Python development
    python3 \
    python3-dev \
    python3-venv \
    python3-pip \
    \
    # Database clients
    default-mysql-client \
    postgresql-client \
    redis-tools \
    \
    # General development tools
    build-essential \
    autoconf \
    pkg-config \
    unzip \
    zip \
    curl \
    wget \
    jq \
    ca-certificates \
    netcat-openbsd \
    \
    # Libraries for future native extensions
    libicu-dev \
    libzip-dev \
    libpng-dev \
    libjpeg-dev \
    libfreetype-dev \
    libpq-dev \
    default-libmysqlclient-dev \
    \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

USER vscode

WORKDIR /workspaces
