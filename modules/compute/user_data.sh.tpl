#!/bin/bash
set -euxo pipefail

# Install and start Nginx
dnf install -y nginx

# Write the custom landing page
cat > /usr/share/nginx/html/index.html <<'HTML'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Project-03 | Terraform and GitHub Actions</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #0f172a;
      color: #e2e8f0;
      display: flex;
      align-items: center;
      justify-content: center;
      min-height: 100vh;
      margin: 0;
    }
    .card {
      text-align: center;
      padding: 40px 60px;
      background: #1e293b;
      border-radius: 12px;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
    }
    h1 { color: #38bdf8; }
    .badge {
      display: inline-block;
      margin-top: 10px;
      padding: 6px 14px;
      background: #0ea5e9;
      color: #0f172a;
      border-radius: 20px;
      font-weight: bold;
    }
  </style>
</head>
<body>
  <div class="card">
    <h1>Deployed with Terraform and GitHub Actions</h1>
    <p>Served by Nginx on Amazon EC2 through an Elastic IP</p>
    <span class="badge">Environment: ${environment}</span>
    <p>Your Real Name | Project-03</p>
  </div>
</body>
</html>
HTML

systemctl enable --now nginx
