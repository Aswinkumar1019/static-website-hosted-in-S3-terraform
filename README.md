# AWS S3 Static Website Hosting using Terraform

## Project Overview

This project demonstrates how to provision and configure an Amazon S3 bucket as a static website using Terraform. The infrastructure, website configuration, bucket policy, and website files are managed entirely through Infrastructure as Code (IaC), enabling consistent and automated deployments.

---

## Technologies Used

Terraform – Infrastructure as Code (IaC) tool used to provision AWS resources.
AWS S3 – Hosts the static website and stores website assets.
AWS IAM – Manages permissions required for Terraform to create and configure AWS resources.
AWS CLI – Used to configure credentials and verify deployed resources.

---

## Features

### Static Website Hosting
Configures an Amazon S3 bucket to host a static website with a custom index page and error page.

### Custom Error Page
Implements a custom `404` error page that is displayed whenever users request a page that does not exist.

### Automatic MIME Type Detection
Automatically assigns the correct `Content-Type` (such as `text/html`, `text/css`, `application/javascript`, and `image/png`) to uploaded files so browsers render them correctly.

### Automatic File Upload
Uses Terraform's `fileset()` and `for_each` functions to automatically upload all website files, including HTML, CSS, JavaScript, and images, without manually specifying each object.

### Infrastructure as Code (IaC)
The complete infrastructure—including the S3 bucket, website configuration, bucket policy, and website content—is provisioned and managed using Terraform, making deployments repeatable and version-controlled.

---

## Project Structure

```text
.
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── README.md
└── www/
    ├── index.html
    ├── error.html
    ├── 404.css
    ├── script.js
    └── images/
```

---

## Deployment Steps

```bash
terraform init
terraform plan
terraform apply
```

---

## Skills Demonstrated

- Terraform
- Infrastructure as Code (IaC)
- Amazon S3
- Static Website Hosting
- IAM Permissions
- AWS CLI
- Terraform Functions (`fileset`, `lookup`, `split`, `length`, `for_each`)
- Bucket Policies
- MIME Type Management
