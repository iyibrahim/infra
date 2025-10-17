#!/bin/bash
set -e
# install java, git, docker (optional), jenkins
apt-get update -y
apt-get install -y openjdk-11-jdk wget gnupg2 git
wget -q -O - https://pkg.jenkins.io/debian-stable/jenkins.io.key | apt-key add -
sh -c 'echo deb https://pkg.jenkins.io/debian-stable binary/ > /etc/apt/sources.list.d/jenkins.list'
apt-get update -y
apt-get install -y jenkins

# create init groovy to create admin user and credentials (service account key)
mkdir -p /var/lib/jenkins/init.groovy.d

cat > /var/lib/jenkins/init.groovy.d/basic-security.groovy <<'GROOVY'
#!groovy
import jenkins.model.*
import hudson.security.*
def instance = Jenkins.getInstance()
def hudsonRealm = new HudsonPrivateSecurityRealm(false)
hudsonRealm.createAccount("admin","adminPassword123")
instance.setSecurityRealm(hudsonRealm)
def strategy = new FullControlOnceLoggedInAuthorizationStrategy()
instance.setAuthorizationStrategy(strategy)
instance.save()
GROOVY

# allow time for jenkins to start
systemctl enable jenkins
systemctl start jenkins

# wait until initial setup is done (rudimentary)
sleep 30
# Install plugins automatically: pipeline, git, credentials
JENKINS_CLI=/tmp/jenkins-cli.jar
wget http://localhost:8080/jnlpJars/jenkins-cli.jar -O $JENKINS_CLI
# Using admin:adminPassword123 for local CLI ops
java -jar $JENKINS_CLI -s http://localhost:8080/ -auth admin:adminPassword123 install-plugin workflow-aggregator git credentials
# restart jenkins to load plugins
java -jar $JENKINS_CLI -s http://localhost:8080/ -auth admin:adminPassword123 safe-restart || true

# (Optional) create credentials from object in GCS — requires gsutil; skip for demo
