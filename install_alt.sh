#!/bin/bash

sudo dnf install tinyproxy httpd -y
sudo systemctl enable --now httpd tinyproxy
sudo firewall-cmd --add-port=8888/tcp --permanent
sudo firewall-cmd --add-service=http --permanent
sudo firewall-cmd --reload
sudo cp -f tinyproxy/tinyproxy.conf /etc/tinyproxy/
sudo cp -f tinyproxy/filter /etc/tinyproxy/
sudo tar -xvzf www/front.tar.gz --overwrite -C /var/www/html
sudo mkdir -p /var/www/html/headlines
sudo cp -f sites/headlines.conf /etc/httpd/conf.d/
echo "127.0.0.1 headlines.net" | sudo tee -a /etc/hosts
sudo tar -xvzf www/headlines.tar.gz --overwrite -C /var/www/html/headlines
sudo mkdir -p /var/www/html/roots
sudo cp -f sites/roots.conf /etc/httpd/conf.d/
echo "127.0.0.1 roots.com" | sudo tee -a /etc/hosts
sudo tar -xvzf www/roots.tar.gz --overwrite -C /var/www/html/roots
sudo mkdir -p /var/www/html/time
sudo cp -f sites/time.conf /etc/httpd/conf.d/
echo "127.0.0.1 time.org" | sudo tee -a /etc/hosts
sudo tar -xvzf www/time.tar.gz --overwrite -C /var/www/html/time
sudo mkdir -p /var/www/html/forecast
sudo cp -f sites/forecast.conf /etc/httpd/conf.d/
echo "127.0.0.1 forecast.net" | sudo tee -a /etc/hosts
sudo tar -xvzf www/forecast.tar.gz --overwrite -C /var/www/html/forecast
sudo restorecon -Rv /var/www/html /etc/tinyproxy
sudo systemctl reload httpd
sudo systemctl restart tinyproxy
