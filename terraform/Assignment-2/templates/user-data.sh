#!/bin/bash

set -euxo pipefail

mkdir -p /run/wp-setup
cd /run/wp-setup

# WP-CLI
curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
mv wp-cli.phar /usr/local/bin/wp

# Services
systemctl enable --now httpd
systemctl enable --now mariadb

# Public IP from IMDSv2
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
PUBLIC_IPV4=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" "http://169.254.169.254/latest/meta-data/public-ipv4")

# Database setup
mysql <<'SQL'
-- 1. Set root password (keeps unix_socket so root on the box can still log in)
ALTER USER 'root'@'localhost' IDENTIFIED VIA mysql_native_password USING PASSWORD('${db_root_password}') OR unix_socket;

-- 2. Remove anonymous users
DELETE FROM mysql.global_priv WHERE User='';

-- 3. Disable remote root login
DELETE FROM mysql.global_priv WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');

-- 4. Remove test database and its privileges
DROP DATABASE IF EXISTS test;
DELETE FROM mysql.db WHERE Db='test' OR Db='test\\_%';

-- WordPress database and user
CREATE DATABASE IF NOT EXISTS ${db_name};
CREATE USER IF NOT EXISTS '${db_user}'@'localhost' IDENTIFIED BY '${db_password}';
GRANT ALL PRIVILEGES ON ${db_name}.* TO '${db_user}'@'localhost';

-- 5. Reload privilege tables
FLUSH PRIVILEGES;
SQL


# Wordpress Files
wget https://wordpress.org/latest.tar.gz
tar -xzvf latest.tar.gz
cp -r wordpress/* /var/www/html

cd /var/www/html
cp wp-config-sample.php wp-config.php

# Database settings
sed -i "s/database_name_here/${db_name}/" wp-config.php
sed -i "s/username_here/${db_user}/" wp-config.php
sed -i "s/password_here/${db_password}/" wp-config.php


chown -R apache:apache /var/www

# Install Wordpress
sudo -u apache wp core install \
--url="http://$PUBLIC_IPV4" \
--title="Assignment 2" \
--admin_user="${wp_admin_user}" \
--admin_password="${wp_admin_password}" \
--admin_email="${wp_admin_email}" \
--skip-email
sudo -u apache wp theme install astra --activate

# Static homepage from the file cloud-init wrote
HOME_ID=$(sudo -u apache wp post create /run/wp-setup/home.html \
  --post_type=page --post_title="Home" --post_status=publish --porcelain)
sudo -u apache wp option update show_on_front page
sudo -u apache wp option update page_on_front "$HOME_ID"

# Remove default "Hello world!" post and "Sample Page"
sudo -u apache wp post delete 1 2 --force

sudo -u apache wp rewrite structure '/%postname%/'