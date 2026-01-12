FROM php:8.1-apache

# Enable Apache mod_rewrite
RUN a2enmod rewrite

# Copy project files to the Apache document root
COPY . /var/www/html/

# Set permissions for the document root
RUN chown -R www-data:www-data /var/www/html/

# Expose port 80
EXPOSE 80
