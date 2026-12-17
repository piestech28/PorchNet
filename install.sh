#!/bin/bash
sudo apt update
sudo apt install tinyproxy -y
sudo apt install apache2 -y
sudo ufw allow 8888/tcp
sudo cp tinyproxy/tinyproxy.conf /etc/tinyproxy -f
sudo cp tinyproxy/filter /etc/tinyproxy -f
sudo tar -xvzf www/front.tar.gz --overwrite -C /var/www/html
sudo mkdir /var/www/html/headlines
sudo cp sites/headlines.conf /etc/apache2/sites-available/ -f
sudo a2ensite headlines.conf
echo "127.0.0.1 headlines.net" | sudo tee -a /etc/hosts
sudo tar -xvzf www/headlines.tar.gz --overwrite -C /var/www/html/headlines
sudo mkdir /var/www/html/roots
sudo cp sites/roots.conf /etc/apache2/sites-available/ -f
sudo a2ensite roots.conf
echo "127.0.0.1 roots.com" | sudo tee -a /etc/hosts
sudo tar -xvzf www/roots.tar.gz --overwrite -C /var/www/html/roots
sudo mkdir /var/www/html/time
sudo cp sites/time.conf /etc/apache2/sites-available/ -f
sudo a2ensite time.conf
echo "127.0.0.1 time.org" | sudo tee -a /etc/hosts
sudo tar -xvzf www/time.tar.gz --overwrite -C /var/www/html/time
sudo mkdir /var/www/html/forecast
sudo cp sites/forecast.conf /etc/apache2/sites-available/ -f
sudo a2ensite forecast.conf
echo "127.0.0.1 forecast.net" | sudo tee -a /etc/hosts
sudo tar -xvzf www/forecast.tar.gz --overwrite -C /var/www/html/forecast
sudo systemctl reload apache2
sudo systemctl restart tinyproxy
