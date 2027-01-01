#!/bin/bash
# Se ejecuta UNA vez en la máquina virtual (Ubuntu 24.04): instala Jenkins y Docker
set -e

# 1. Java (lo necesita Jenkins), Docker y Git
sudo apt update
sudo apt install -y fontconfig openjdk-21-jre docker.io git curl

# 2. Jenkins, desde su repositorio oficial
sudo mkdir -p /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update
sudo apt install -y jenkins

# 3. Dar permiso a Jenkins para usar Docker
sudo usermod -aG docker jenkins
sudo systemctl restart jenkins

# 4. Mostrar la contraseña inicial de Jenkins
echo "Contraseña inicial de Jenkins:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
