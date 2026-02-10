FROM php:zts-alpine3.23

WORKDIR /app

# Устанавливаем зависимости для PHP + Composer
RUN apk add --no-cache bash git unzip curl \
    && curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Копируем весь проект сразу
COPY . .

# Устанавливаем зависимости
RUN composer install --no-dev --optimize-autoloader

EXPOSE 8000

CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]
