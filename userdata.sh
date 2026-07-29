#!/bin/bash

dnf update -y

dnf install -y nginx

systemctl enable nginx

systemctl start nginx

cat <<'EOF' > /usr/share/nginx/html/index.html

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Terraform Infrastructure Dashboard</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
}

body{
font-family:Segoe UI,Tahoma,Geneva,Verdana,sans-serif;
background:#eef3f9;
color:#1f2937;
}

header{

background:#111827;

color:white;

padding:18px 60px;

display:flex;

justify-content:space-between;

align-items:center;

box-shadow:0 3px 12px rgba(0,0,0,.15);

}

.logo{

font-size:30px;

font-weight:700;

color:#ff9900;

}

nav a{

text-decoration:none;

color:white;

margin-left:28px;

font-weight:600;

transition:.3s;

}

nav a:hover{

color:#ff9900;

}

.hero{

background:linear-gradient(135deg,#0f172a,#1d4ed8);

color:white;

padding:70px 60px;

}

.hero h1{

font-size:48px;

margin-bottom:18px;

}

.hero p{

font-size:20px;

max-width:800px;

line-height:1.8;

opacity:.95;

}

.hero-status{

margin-top:35px;

display:flex;

gap:18px;

flex-wrap:wrap;

}

.status-card{

background:rgba(255,255,255,.12);

padding:18px 28px;

border-radius:14px;

backdrop-filter:blur(8px);

}

.status-card h3{

font-size:15px;

font-weight:500;

opacity:.85;

margin-bottom:8px;

}

.status-card p{

font-size:22px;

font-weight:700;

}

.container{

width:90%;

max-width:1300px;

margin:auto;

padding:60px 0;

}

.section-title{

font-size:34px;

margin-bottom:35px;

color:#111827;

}

.cards{

display:grid;

grid-template-columns:repeat(auto-fit,minmax(260px,1fr));

gap:24px;

}

.card{

background:white;

padding:28px;

border-radius:16px;

box-shadow:0 10px 25px rgba(0,0,0,.08);

transition:.3s;

border-top:5px solid #ff9900;

}

.card:hover{

transform:translateY(-8px);

}

.icon{

width:55px;

height:55px;

background:#ff9900;

border-radius:12px;

display:flex;

align-items:center;

justify-content:center;

font-size:28px;

margin-bottom:18px;

}

.card h3{

color:#1d4ed8;

margin-bottom:12px;

}

.card p{

color:#6b7280;

line-height:1.7;

}

.info-grid{

margin-top:60px;

display:grid;

grid-template-columns:repeat(auto-fit,minmax(320px,1fr));

gap:30px;

}

.info-box{

background:white;

padding:30px;

border-radius:16px;

box-shadow:0 10px 25px rgba(0,0,0,.08);

}

.info-box h2{

margin-bottom:20px;

color:#1d4ed8;

}

.info-box ul{

list-style:none;

}

.info-box li{

padding:12px 0;

border-bottom:1px solid #ececec;

}

.info-box li:last-child{

border-bottom:none;

}
.stats{

margin-top:60px;

display:grid;

grid-template-columns:repeat(auto-fit,minmax(220px,1fr));

gap:24px;

}

.stat{

background:#111827;

color:white;

padding:32px;

border-radius:16px;

text-align:center;

box-shadow:0 10px 25px rgba(0,0,0,.15);

}

.stat h2{

font-size:40px;

color:#ff9900;

margin-bottom:10px;

}

.stat p{

font-size:16px;

opacity:.9;

}

footer{

margin-top:70px;

background:#111827;

color:white;

padding:40px;

text-align:center;

}

footer h3{

color:#ff9900;

margin-bottom:12px;

}

@media(max-width:768px){

header{

flex-direction:column;

padding:20px;

}

nav{

margin-top:20px;

}

nav a{

display:inline-block;

margin:8px;

}

.hero{

padding:50px 25px;

}

.hero h1{

font-size:36px;

}

}

</style>

</head>

<body>

<header>

<div class="logo">Terraform Dashboard</div>

<nav>

<a href="#">Overview</a>

<a href="#">Services</a>

<a href="#">Infrastructure</a>

<a href="#">Status</a>

</nav>

</header>

<section class="hero">

<h1>Production AWS Infrastructure Dashboard</h1>

<p>

Highly Available Infrastructure provisioned using Terraform with
Application Load Balancer, Auto Scaling Group, Launch Template,
Amazon EC2 and Nginx.

</p>

<div class="hero-status">

<div class="status-card">

<h3>Environment</h3>

<p>Production</p>

</div>

<div class="status-card">

<h3>Availability</h3>

<p>99.99%</p>

</div>

<div class="status-card">

<h3>Status</h3>

<p>Healthy</p>

</div>

<div class="status-card">

<h3>IaC</h3>

<p>Terraform</p>

</div>

</div>

</section>

<div class="container">

<h2 class="section-title">

Core Services

</h2>

<div class="cards">

<div class="card">

<div class="icon">🌍</div>

<h3>Application Load Balancer</h3>

<p>

Distributes incoming traffic across healthy EC2 instances.

</p>

</div>

<div class="card">

<div class="icon">⚡</div>

<h3>Auto Scaling Group</h3>

<p>

Automatically launches and replaces EC2 instances.

</p>

</div>

<div class="card">

<div class="icon">💻</div>

<h3>Amazon EC2</h3>

<p>

Amazon Linux 2023 instances serving production traffic.

</p>

</div>

<div class="card">

<div class="icon">📦</div>

<h3>Terraform</h3>

<p>

Entire infrastructure provisioned using Infrastructure as Code.

</p>

</div>

<div class="card">

<div class="icon">🛡️</div>

<h3>Health Checks</h3>

<p>

Traffic is routed only to healthy EC2 instances.

</p>

</div>

<div class="card">

<div class="icon">🚀</div>

<h3>Nginx</h3>

<p>

High-performance web server hosting the dashboard.

</p>

</div>

</div>
<div class="info-grid">

<div class="info-box">

<h2>Infrastructure Overview</h2>

<ul>

<li><strong>Cloud Provider:</strong> Amazon Web Services</li>

<li><strong>Provisioning Tool:</strong> Terraform</li>

<li><strong>Environment:</strong> Production</li>

<li><strong>Region:</strong> us-east-1</li>

<li><strong>Operating System:</strong> Amazon Linux 2023</li>

<li><strong>Web Server:</strong> Nginx</li>

<li><strong>Availability:</strong> Multi-AZ</li>

<li><strong>Deployment:</strong> Infrastructure as Code</li>

</ul>

</div>

<div class="info-box">

<h2>Architecture Components</h2>

<ul>

<li>Application Load Balancer</li>

<li>Target Group</li>

<li>Launch Template</li>

<li>Auto Scaling Group</li>

<li>Amazon EC2</li>

<li>Default VPC</li>

<li>Public Subnets</li>

<li>Security Groups</li>

</ul>

</div>

</div>

<h2 class="section-title" style="margin-top:70px;">

Infrastructure Metrics

</h2>

<div class="stats">

<div class="stat">

<h2>99.99%</h2>

<p>Availability</p>

</div>

<div class="stat">

<h2>2 AZs</h2>

<p>High Availability</p>

</div>

<div class="stat">

<h2>100%</h2>

<p>Infrastructure as Code</p>

</div>

<div class="stat">

<h2>Healthy</h2>

<p>Deployment Status</p>

</div>

</div>

<footer>

<h3>Terraform Infrastructure Dashboard</h3>

<p>

Provisioned using Terraform on Amazon Web Services

</p>

<br>

<p>

Built by Hassan Ibrahim

</p>

</footer>

</div>

</body>

</html>

EOF