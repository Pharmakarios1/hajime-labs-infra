
#!/bin/bash
set -eux

apt-get update -y
apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>DevOps Infrastructure</title>
</head>
<body>
    <h1>Welcome to the DevOps Infrastructure</h1>
    <h2>Server: $${HOSTNAME}</h2>
    <p>Served successfully through the Application Load Balancer.</p>
</body>
</html>
EOF
