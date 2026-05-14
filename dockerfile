# PHP 8.2 Apache version use kar rahe hain jo light aur fast hai
FROM php:8.2-apache

# SQLite aur zaroori extensions install karne ke liye
RUN apt-get update && apt-get install -y \
    libsqlite3-dev \
    && docker-php-ext-install pdo pdo_sqlite

# Apache ki configuration: default port 80 hoti hai
COPY . /var/www/html/

# Database file banane ke liye permissions set karna zaroori hai
RUN chown -R www-data:www-data /var/www/html/ && chmod -R 777 /var/www/html/

# Port 80 ko expose karna
EXPOSE 80

# Apache server start karne ki command
CMD ["apache2-foreground"]