FROM php:8.2-apache

# 1. Εγκατάσταση drivers για PostgreSQL και MySQL
RUN apt-get update && apt-get install -y libpq-dev \
    && docker-php-ext-install pdo pdo_pgsql pgsql mysqli pdo_mysql \
    && rm -rf /var/lib/apt/lists/*

# 2. Αντιγραφή των αρχείων σου στο container
COPY . /var/www/html/

# 3. Δημιουργία φακέλου uploads & παροχή δικαιωμάτων στον Apache (ΝΕΟ)
RUN mkdir -p /var/www/html/uploads \
    && chown -R www-data:www-data /var/www/html/uploads \
    && chmod -R 775 /var/www/html/uploads

# 4. Αύξηση ορίου upload από 2MB σε 10MB (ΝΕΟ)
RUN echo "upload_max_filesize = 10M\npost_max_size = 12M" > /usr/local/etc/php/conf.d/uploads.ini

# 5. Ενεργοποίηση δυναμικής θύρας του Render
RUN sed -i 's/80/${PORT}/g' /etc/apache2/sites-available/000-default.conf /etc/apache2/ports.conf
