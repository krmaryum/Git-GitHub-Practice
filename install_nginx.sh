#!/bin/bash


sudo apt-get update -y

sudo install nginx -y

sudo systemctl start nginx

sudo systemctl enable nginx

echo "NGINX Installed"
