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
    * { box-sizing: border-box; }
    body {
      margin: 0;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 24px;
      font-family: "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
      color: #3d4b45;
      background: linear-gradient(135deg, #ffe3ee 0%, #fff0f5 45%, #dff5e8 100%);
    }
    .card {
      width: 100%;
      max-width: 640px;
      text-align: center;
      padding: 48px 40px;
      background: rgba(255, 255, 255, 0.85);
      border-radius: 24px;
      border: 2px solid #ffd0e0;
      box-shadow: 0 12px 32px rgba(214, 140, 170, 0.25);
    }
    .tag {
      display: inline-block;
      padding: 6px 16px;
      margin-bottom: 18px;
      font-size: 13px;
      font-weight: 600;
      letter-spacing: 1px;
      text-transform: uppercase;
      color: #2f7a57;
      background: #d4f1e1;
      border-radius: 999px;
    }
    h1 {
      margin: 0 0 12px;
      font-size: 32px;
      line-height: 1.25;
      color: #d6618f;
    }
    p { margin: 8px 0; font-size: 17px; line-height: 1.5; }
    .env {
      display: inline-block;
      margin: 18px 0 8px;
      padding: 8px 20px;
      font-weight: 700;
      color: #2f7a57;
      background: #d4f1e1;
      border: 2px solid #b5e5ca;
      border-radius: 999px;
    }
    .chips {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      justify-content: center;
      margin: 22px 0 8px;
    }
    .chip {
      padding: 7px 16px;
      font-size: 14px;
      font-weight: 600;
      border-radius: 999px;
    }
    .pink  { color: #b4457a; background: #ffdceb; }
    .green { color: #2f7a57; background: #d9f3e5; }
    .footer {
      margin-top: 22px;
      font-size: 15px;
      color: #7d8f87;
    }
  </style>
</head>
<body>
  <div class="card">
    <span class="tag">Project-03</span>
    <h1>Deployed with Terraform and GitHub Actions</h1>
    <p>Served by Nginx on Amazon EC2 through an Elastic IP</p>
    <span class="env">Environment: ${environment}</span>
    <div class="chips">
      <span class="chip pink">Terraform</span>
      <span class="chip green">GitHub Actions</span>
      <span class="chip pink">AWS</span>
      <span class="chip green">Nginx</span>
    </div>
    <p class="footer">Built by Malashca Fernandes</p>
  </div>
</body>
</html>
HTML

systemctl enable --now nginx