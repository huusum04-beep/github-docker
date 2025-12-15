# Dùng PHP kèm sẵn Apache (Web server)
FROM php:8.1-apache

# Cài đặt các thư viện cần thiết cho Laravel
RUN apt-get update && apt-get install -y \
    zip \
    unzip \
    git \
    libonig-dev \
    libxml2-dev

# Cài đặt extension PHP để nối database
RUN docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath opcache

# Bật tính năng Rewrite của Apache (để Laravel chạy URL đẹp)
RUN a2enmod rewrite

# Cài đặt Composer (Công cụ quản lý thư viện PHP)
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Thiết lập thư mục làm việc
WORKDIR /var/www/html

# Chỉnh cấu hình Apache trỏ vào thư mục public của Laravel
ENV APACHE_DOCUMENT_ROOT /var/www/html/public
RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/sites-available/*.conf
RUN sed -ri -e 's!/var/www/!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/apache2.conf