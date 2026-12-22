
#!/bin/bash

set -euxo pipefail

dnf update -y

dnf install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /usr/share/nginx/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Enterprise AWS Application</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7fb;
            text-align: center;
            padding-top: 100px;
        }

        .container {
            background: white;
            padding: 40px;
            margin: auto;
            max-width: 650px;
            border-radius: 12px;
        }

        h1 {
            color: #1565c0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Enterprise AWS Application</h1>
        <h2>Terraform Deployment Successful!</h2>
        <p>Application hosted on Amazon EC2.</p>
        <p>Managed by Auto Scaling Group.</p>
        <p>Load balanced using AWS Application Load Balancer.</p>
        <p>Environment: Development</p>
    </div>
</body>
</html>
EOF

systemctl restart nginx

echo "Nginx installation completed."
