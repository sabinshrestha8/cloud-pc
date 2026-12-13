FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV XDEBUG_MODE=off

# Add PHP repository
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    lsb-release \
    apt-transport-https \
    && curl -fsSL https://packages.sury.org/php/apt.gpg \
       -o /usr/share/keyrings/deb.sury.org-php.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/deb.sury.org-php.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" \
       > /etc/apt/sources.list.d/php.list

# Install PHP versions and common extensions
RUN apt-get update && apt-get install -y --no-install-recommends \
    php8.2-cli php8.2-common \
    php8.2-bcmath php8.2-curl php8.2-gd php8.2-intl \
    php8.2-mbstring php8.2-mysql php8.2-pgsql \
    php8.2-redis php8.2-sqlite3 php8.2-xml \
    php8.2-zip php8.2-xdebug \
    \
    php8.3-cli php8.3-common \
    php8.3-bcmath php8.3-curl php8.3-gd php8.3-intl \
    php8.3-mbstring php8.3-mysql php8.3-pgsql \
    php8.3-redis php8.3-sqlite3 php8.3-xml \
    php8.3-zip php8.3-xdebug \
    \
    php8.4-cli php8.4-common \
    php8.4-bcmath php8.4-curl php8.4-gd php8.4-intl \
    php8.4-mbstring php8.4-mysql php8.4-pgsql \
    php8.4-redis php8.4-sqlite3 php8.4-xml \
    php8.4-zip php8.4-xdebug \
    \
    php8.5-cli php8.5-common \
    php8.5-bcmath php8.5-curl php8.5-gd php8.5-intl \
    php8.5-mbstring php8.5-mysql php8.5-pgsql \
    php8.5-redis php8.5-sqlite3 php8.5-xml \
    php8.5-zip php8.5-xdebug \
    \
    # PHP development tools
    php8.2-dev php8.3-dev php8.4-dev php8.5-dev \
    composer \
    \
    # Python development
    python3 python3-dev python3-venv python3-pip \
    \
    # Database clients
    default-mysql-client postgresql-client redis-tools \
    \
    # General development tools
    build-essential autoconf pkg-config \
    unzip zip wget jq netcat-openbsd \
    git make \
    \
    # Libraries for native extensions
    libicu-dev libzip-dev libpng-dev \
    libjpeg-dev libfreetype-dev libpq-dev \
    default-libmysqlclient-dev \
    \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Configure PHP alternatives
RUN update-alternatives --set php /usr/bin/php8.3 \
    && update-alternatives --set phpize /usr/bin/phpize8.3 \
    && update-alternatives --set php-config /usr/bin/php-config8.3

# Install FNM and Node.js versions as vscode
USER vscode

ENV FNM_DIR="/home/vscode/.local/share/fnm"
ENV PATH="/home/vscode/.local/bin:/home/vscode/.local/share/fnm:${PATH}"

RUN curl -fsSL https://fnm.vercel.app/install | bash -s -- --skip-shell \
    && eval "$(fnm env --shell bash)" \
    && fnm install 20 \
    && fnm install 22 \
    && fnm install 24 \
    && fnm default 22 \
    && corepack enable

# Configure FNM for Bash shells
RUN echo 'eval "$(fnm env --use-on-cd --shell bash)"' >> /home/vscode/.bashrc

WORKDIR /workspaces
