FROM php:8.2-apache

# Εγκατάσταση drivers για PostgreSQL και MySQL Στο παράδειγμα μας μπορεί και να παρακαμφθεί 
RUN apt-get update && apt-get install -y libpq-dev \
    && docker-php-ext-install pdo pdo_pgsql pgsql mysqli pdo_mysql
    
# Απαραίτητο για να μπει στο internet
COPY . /var/www/html/

# Δημιουργία φακέλου uploads και παροχή δικαιωμάτων στον Apache ώστε να γίνεται το upload.
RUN mkdir -p /var/www/html/uploads\ && chmod -R www-data/var/www/html/uploads \  && chmod  -R 775 /var/www/html/uploads

# Αύξηση ορίου upload  από 2MB σε 10MB 
RUN echo "upload_max_filesize = 10M\npost_max_size =12M" > usr/local/etc/php.conf.d/uploads.ini



# Ενεργοποίηση θύρας 
RUN sed -i 's/80/${PORT}/g' /etc/apache2/sites-available/000-default.conf /etc/apache2/ports.conf
