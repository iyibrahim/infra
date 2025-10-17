#!/bin/bash
set -e
apt-get update -y
apt-get install -y openjdk-17-jdk wget unzip
# Download SonarQube Community
cd /opt
wget https://binaries.sonarsource.com/Distribution/sonarqube/sonarqube-9.9.0.65466.zip -O sonarqube.zip
unzip sonarqube.zip
mv sonarqube-9.9.0.65466 sonarqube
useradd -m -d /opt/sonarqube sonarqube
chown -R sonarqube:sonarqube /opt/sonarqube
# start with bundled scripts (for demo only)
su - sonarqube -c "/opt/sonarqube/bin/linux-x86-64/sonar.sh start"
