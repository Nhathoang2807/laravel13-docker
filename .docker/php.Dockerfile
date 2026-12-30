FROM php:8.3-fpm
 
# 1. Cài đặt gói hệ thống và các PHP extension cần thiết cho Laravel 13
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    libzip-dev \
    libicu-dev \
    zip \
    unzip \
    default-mysql-client \
    && docker-php-ext-configure intl \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd zip intl \
    && apt-get clean && rm -rf /var/lib/apt/lists/*
 
# 2. Cài đặt Composer phiên bản 2 từ image chính thức
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
 
# 3. Đặt thư mục làm việc chuẩn bên trong container
WORKDIR /var/www/html
 
# 4. Mở cổng PHP-FPM mặc định để Nginx kết nối
EXPOSE 9000
 
CMD ["php-fpm"]