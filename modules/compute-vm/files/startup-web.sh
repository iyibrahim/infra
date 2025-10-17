#!/bin/bash
set -e
apt-get update -y
apt-get install -y apache2 git
cat <<'EOF' > /var/www/html/index.html
<html>
  <head><title>Terraform Webserver</title></head>
  <body>
    <h1>Hello from Terraform + Terragrunt!</h1>
    <p>Deployed: $(date)</p>
  </body>
</html>
EOF
systemctl enable apache2
systemctl restart apache2
